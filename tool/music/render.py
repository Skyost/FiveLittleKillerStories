"""Render the editable General MIDI tale scores as looping game tracks."""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile
import wave

import fluidsynth
import mido
import numpy as np


SCORES = Path(__file__).resolve().parent
AUDIO = SCORES.parents[1] / 'assets' / 'audio'
RATE = 44100
TALES = ('noir', 'stage', 'forest', 'circus', 'radio', 'dawn')


def sequence(score):
    """mido resolves the tempo map. Round absolute times so notes never drift."""
    elapsed = 0.0
    events = []
    for message in mido.MidiFile(score):
        elapsed += message.time
        if not message.is_meta:
            events.append((round(elapsed * RATE), message))
    return events, round(elapsed * RATE)


def perform(synth, bank, events, frames, output=None):
    """Advance the sampler through one pass (or a prefix), optionally keeping the stereo mix."""
    offset = 0
    for frame, msg in events:
        if frame > frames:
            break
        if frame > offset:
            block = synth.get_samples(frame - offset)
            if output is not None:
                output[offset:frame] = block.reshape(-1, 2)
            offset = frame
        if msg.type == 'program_change':
            synth.program_select(msg.channel, bank, 128 if msg.channel == 9 else 0, msg.program)
        elif msg.type == 'control_change':
            synth.cc(msg.channel, msg.control, msg.value)
        elif msg.type == 'pitchwheel':
            synth.pitch_bend(msg.channel, msg.pitch)
        elif msg.type == 'note_on' and msg.velocity:
            synth.noteon(msg.channel, msg.note, msg.velocity)
        elif msg.type in ('note_off', 'note_on'):
            synth.noteoff(msg.channel, msg.note)
        else:
            raise ValueError(f'Unsupported score event: {msg}')
    if offset < frames:
        tail = synth.get_samples(frames - offset)
        if output is not None:
            output[offset:] = tail.reshape(-1, 2)


def recording(score, soundfont):
    events, frames = sequence(score)
    synth = fluidsynth.Synth(gain=.55, samplerate=RATE, channels=16)
    try:
        bank = synth.sfload(str(soundfont))
        if bank < 0:
            raise ValueError(f'Could not load {soundfont}')
        perform(synth, bank, events, frames)  # Carry the last phrase's room sound into the downbeat.
        take = np.empty((frames, 2), dtype=np.int16)
        perform(synth, bank, events, frames, take)
        # Continue across the join and slip back into the take under the first attack.
        join = np.empty((RATE // 50, 2), dtype=np.int16)
        perform(synth, bank, events, len(join), join)
        weight = np.linspace(0, 1, len(join))[:, None]
        take[:len(join)] = join * (1 - weight) + take[:len(join)] * weight
        return take
    finally:
        synth.delete()


def render(name, soundfont, work):
    take = recording(SCORES / f'{name}.mid', soundfont)
    wav = work / f'{name}.wav'
    with wave.open(str(wav), 'wb') as sound:
        sound.setparams((2, 2, RATE, 0, 'NONE', ''))
        sound.writeframes(take.astype('<i2', copy=False).tobytes())

    # One constant gain preserves rests, accents and crescendos. Match the camp
    # recording at -24 LUFS, leaving headroom for footsteps and receiver calls.
    ffmpeg = ['ffmpeg', '-nostdin', '-hide_banner', '-nostats', '-i', str(wav)]
    stats = subprocess.run([*ffmpeg, '-af', 'loudnorm=print_format=json', '-f', 'null', '-'],
                           check=True, capture_output=True, text=True).stderr
    report = json.loads(stats[stats.rindex('{'):stats.rindex('}') + 1])
    gain = min(-24 - float(report['input_i']), -3 - float(report['input_tp']))
    temp_mp3 = work / f'{name}.mp3'
    subprocess.run([*ffmpeg, '-loglevel', 'error', '-af', f'volume={gain:.2f}dB',
                    '-c:a', 'libmp3lame', '-b:a', '112k', '-y', str(temp_mp3)], check=True)
    temp_mp3.replace(AUDIO / temp_mp3.name)
    print(f'{name}: {len(take) / RATE:.1f} s', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--soundfont', type=Path, required=True, help='path to FluidR3_GM.sf2')
    parser.add_argument('tales', metavar='TALE', nargs='*', help=', '.join(TALES))
    args = parser.parse_args()
    if set(args.tales) - set(TALES):
        parser.error('unknown tale')
    with tempfile.TemporaryDirectory(dir=SCORES, prefix='.render-') as work:
        for tale in args.tales or TALES:
            render(tale, args.soundfont, Path(work))
