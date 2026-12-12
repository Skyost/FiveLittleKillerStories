"""Synthesize deterministic footsteps, interaction cues and coastal radio callsigns."""
import argparse
import json
import sys
import wave
from array import array
from math import exp, pi, sin
from pathlib import Path
from random import Random

RATE = 22050
OUT = Path(__file__).resolve().parents[1] / 'assets' / 'audio'
# Base pitch and rate of decay for the heel striking each surface.
SURFACES = {'wood': (155, 34), 'stone': (235, 47), 'earth': (76, 42), 'metal': (325, 28)}


def write(name, samples):
    values = array('h', (int(max(-1, min(1, value)) * 29000) for value in samples))
    if sys.byteorder != 'little':
        values.byteswap()
    with wave.open(str(OUT / f'{name}.wav'), 'wb') as sound:
        sound.setparams((1, 2, RATE, len(values), 'NONE', 'not compressed'))
        sound.writeframes(values.tobytes())


def steps(surface, foot):
    rng = Random(134 + foot + sum(map(ord, surface)))
    frequency, decay = SURFACES[surface]
    low = 0
    for i in range(round(RATE * .145)):
        t = i / RATE
        low = .78 * low + .22 * rng.uniform(-1, 1)
        heel = min(t * 480, 1) * exp(-t * decay)
        toe = max(0, t - .039)
        body = sin(2 * pi * (frequency + foot * 10) * t) * (.07 if surface == 'earth' else .18)
        grit = (low * 1.1 + rng.uniform(-.13, .13)) * (1.5 if surface == 'earth' else .65)
        ring = .07 * sin(t * 2 * pi * 1090) * exp(-t * 16) if surface == 'metal' else 0
        yield heel * (body + grit + ring) + .11 * low * min(1, toe * 250) * exp(-toe * 43)


def detail(name):
    for i in range(int(RATE * .32)):
        t = i / RATE
        if name == 'passage':
            yield min(t * 500, 1) * (
                .18 * sin(2 * pi * (128 - 75 * t) * t) * exp(-t * 22)
                + .04 * sin(2 * pi * 695 * t) * exp(-t * 45)
            )
        else:
            second = max(0, t - .065)
            yield (min(t * 190, 1) * .14 * sin(2 * pi * 660 * t) * exp(-t * 21)
                   + min(second * 160, 1) * .12 * sin(2 * pi * 880 * second) * exp(-second * 20))


def telephone():
    """Two short bursts of a clapper alternating between two small bells."""
    for i in range(RATE):
        t = i / RATE
        sample = 0
        for strike in range(8):
            elapsed = t - (strike // 4 * .5 + strike % 4 * .074)
            if elapsed >= 0:
                phase = 2 * pi * (912 if strike % 2 else 1080) * elapsed
                sample += min(1, elapsed * 600) * exp(-elapsed * 21) * (
                    .105 * sin(phase) + .038 * sin(phase * 2.67) + .02 * sin(phase * 4.12))
        yield sample


def callsign(marks):
    """Key the coastal receiver's carrier with a quiet gap between marks."""
    for mark in marks:
        duration = .14 if mark == '.' else .42
        for i in range(round(RATE * duration)):
            t = i / RATE
            edge = max(0, min(1, t / .008, (duration - t) / .012))
            yield edge * (.29 * sin(2 * pi * 620 * t) + .035 * sin(2 * pi * 1240 * t))
        yield from (0 for _ in range(round(RATE * .12)))


def scene_cue(name):
    """Short synchronised effects. No dialogue or puzzle answers in the mix."""
    rng = Random(551)
    low = 0
    for i in range(RATE * 2):
        t = i / RATE
        noise = rng.uniform(-1, 1)
        low = low * .91 + noise * .09
        if name == 'clap':
            # Palm impact followed by the early reflections from the hall.
            a = t % .5
            sample = 0 if t >= 1 else sum(
                (.37 * noise + low) * exp(-(a - delay) * 62) * weight
                for delay, weight in [(0, 1), (.029, .4), (.064, .24), (.118, .12)] if a >= delay)
        elif name == 'drop':
            sample = .24 * sin(2 * pi * t * (520 + 2000 * t)) * exp(-16 * t)
            sample += (low * .34 + noise * .02) * min(1, t * 5)
        elif name == 'coin':
            sample = 0
            for hit in [0, .28, .47, .6, .69]:
                a = t - hit
                if a >= 0:
                    sample += (sin(2 * pi * 1840 * a) + .5 * sin(2 * pi * 3235 * a)) * .14 * exp(-29 * a - 2 * hit)
        elif name == 'brakes':
            # A tram wheel slowing under a sustained squeal.
            speed = max(0, 1 - t * .58)
            sample = .19 * low + .07 * sin(2 * pi * (910 - 60 * t) * t) * speed
            sample += (low + .15 * noise) * (.5 + .5 * sin(2 * pi * (7 - t * 1.65) * t)) ** 7 * speed
        elif name == 'replay-step':
            sample = (.5 * low + .075 * noise + .23 * sin(2 * pi * 156 * t)) * exp(-16 * t)
            if t > .09:
                sample += .13 * sin(2 * pi * 93 * t) * exp(-20 * (t - .09))
        elif name == 'shutter':
            # Spring latch, second curtain and the dying resonance of the body.
            sample = 0
            for hit, strength in [(0, .45), (.048, .32), (.168, .18)]:
                age = t - hit
                if age >= 0:
                    sample += strength * (noise + .32 * sin(2 * pi * 483 * age)) * exp(-68 * age)
        elif name == 'receiver':
            # The line opens and the other operator keys a reply.
            sample = (.16 * noise + low * .24) * (exp(-19 * t) + exp(-30 * abs(t - .86)))
            if .11 < t < .76:
                sample += (.06 * sin(2 * pi * 692 * t) + .09 * low) * sin(2 * pi * 2.3 * (t - .11)) ** 4
        elif name == 'applause':
            # A wave of applause cut dead by the mute.
            sample = 0
            if t < .48:
                for j in range(13):
                    age = t - j * .036 - .011 * sin(j * 3.8)
                    if age >= 0:
                        sample += (.24 * noise + .39 * low) * exp(-41 * age)
        elif name == 'wind':
            sample = low * (.3 + .24 * sin(t * 3.14 - .8)) + .019 * sin(2 * pi * (205 + 4 * t) * t)
        else:
            sample = (.07 * noise + low * .25) * (.7 + .25 * sin(40 * t) + .2 * sin(17 * t))
        yield sample * min(1, t * 850, (2 - t) * 3)


def comparison(section):
    """Two needle drops, copy then wax. The pattern is also drawn in _Tracks."""
    rng = Random(340 + section)
    for take in range(2):
        hiss = 0
        for n in range(RATE):
            t = n / RATE
            hiss = .71 * hiss + .29 * rng.uniform(-1, 1)
            needle = .18 * hiss * exp(-80 * t)
            if section == 0:
                # The lead-in has the same periodic surface noise on both.
                sample = .06 * hiss + .12 * hiss * exp(-35 * (t % .2))
            elif section == 1:
                # Four pitched breaths, laid over one another on the copy.
                sample = .022 * hiss
                for i, pitch in enumerate((154, 185, 218, 243)):
                    age = t - (.39 if take == 0 else .06 + .23 * i)
                    if 0 < age < .17:
                        envelope = sin(pi * age / .17) ** 2
                        sample += envelope * (.11 * sin(2 * pi * pitch * age) + .27 * hiss)
            else:
                sample = .02 * hiss
                if take == 1:
                    for i in range(4):
                        age = t - .08 - .23 * i
                        if age > 0:
                            sample += (.33 * sin(2 * pi * 143 * age) + .35 * hiss) * exp(-35 * age)
                            if i == 3:
                                sample += .16 * sin(2 * pi * 1810 * age) * exp(-20 * age)
            yield needle + sample * min(1, (1 - t) * 40)



def motif(name):
    """Character sounds. Leave headroom for the score and short footfalls."""
    rng = Random(922)
    length = {'board': 1.0, 'bell': 1.7, 'knocks': 1.32,
              'embers-radio': 2.8, 'far-clap': 1.7, 'spin': 1.8}[name]
    low = hiss = 0
    impulse = 0
    for i in range(round(RATE * length)):
        t = i / RATE
        noise = rng.uniform(-1, 1)
        low = low * .94 + .06 * noise
        hiss = .46 * hiss + .54 * noise
        if name == 'board':
            # Flex, slip on the fastening, and settle again.
            bend = 169 * t + 38 * t*t + 1.25 * sin(21*t)
            tone = sin(2*pi*bend) + .43*sin(4*pi*bend) + .28*sin(6*pi*bend)
            sample = .55 * hiss * exp(-46*t) + .20 * sin(pi*t)**2 * (tone + 1.7*low)
            if t > .63:
                sample += .34 * (hiss + sin(2*pi*106*t)) * exp(-41*(t-.63))
        elif name == 'bell':
            sample = sum(amp * sin(2*pi*hz*t) * exp(-fade*t)
                         for hz, amp, fade in ((823, .25, 2.7), (829, .12, 3.2),
                                              (1467, .14, 4), (2141, .10, 7), (3276, .08, 12)))
            sample += .36 * hiss * exp(-69*t)
        elif name == 'knocks':
            sample = 0
            for k in range(4):
                age = t - .08 - k * .23
                if age >= 0:
                    sample += (.40*sin(2*pi*143*age) + .39*hiss) * exp(-32*age)
                    if k == 3:
                        sample += .21*sin(2*pi*1810*age)*exp(-9*age)
        elif name == 'embers-radio':
            u = min(1, max(0, (t-.26)/2.15))
            impulse *= .991
            if rng.random() < .00087:
                impulse = rng.uniform(.26,.86)
            sample = (1-u) * (.4 * low + impulse * hiss) + u * (.43*hiss + .048*sin(2*pi*462*t))
        elif name == 'far-clap':
            sample = sum(weight * (low + .52*hiss) * exp(-29*(t-delay))
                         for delay, weight in ((.08, .83),(.095, .46),(.34, .27),(.63, .14),(.88,.07)) if t>=delay)
        else:
            # The coin precesses faster as it lies down.
            phase = 4*t + 3.6*t*t + 2.2*t**4
            sample = (hiss*.22 + .18*sin(2*pi*1789*t)) * exp(-7*(phase%1)) * (1-t/length)**.5
        yield sample * min(1, t*900, (length-t)*10)


def signatures():
    for name in ('board','bell','knocks','embers-radio','far-clap','spin'):
        write(name, motif(name))


if __name__ == '__main__':
    argparse.ArgumentParser(description=__doc__).parse_args()
    radio = json.loads((OUT.parent / 'stories' / 'radio.json').read_text(encoding='utf-8'))
    receiver = next(action['puzzle'] for room in radio['rooms'] for action in room['actions']
                    if action.get('puzzle', {}).get('kind') == 'receiver')

    OUT.mkdir(parents=True, exist_ok=True)
    signatures()
    for material in SURFACES:
        for foot in range(2):
            write(f'step-{material}-{foot}', steps(material, foot))
    for sound in ['finding', 'passage']:
        write(sound, detail(sound))
    write('telephone', telephone())
    for station, marks in enumerate(receiver['grid']):
        write(f'callsign-{station}', callsign(marks))
    for section in range(3):
        write(f'comparison-{section}', comparison(section))
    for effect in ('drop', 'clap', 'wind', 'coin', 'static', 'brakes', 'replay-step', 'shutter', 'receiver', 'applause'):
        write(effect, scene_cue(effect))
