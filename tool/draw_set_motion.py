"""Small animated cutouts for the sets. Run after rebuilding the backdrops.

The painter uses the room's coordinates, but ships only the moving rectangle.
Timing is in eighths of a second. Only the original set is needed with reduced
motion, so no evidence or puzzle answer may depend on seeing a particular cel.
"""
import json
import math
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw

ROOT = Path(__file__).resolve().parents[1] / 'assets' / 'exploration'
OUT = ROOT / 'motion'
SWAY = (0, 1, 2, 1, 0, -1, -2, -1)
INK = '#171420'
CUES = {}


def changed_pixels(before, after):
    """Keep the original pixels only where a change occurs between two sets."""
    delta = ImageChops.difference(before.convert('RGB'), after.convert('RGB'))
    r, g, b = delta.split()
    mask = ImageChops.lighter(r, ImageChops.lighter(g, b)).point(lambda v: 255 if v else 0)
    before.putalpha(mask)
    return before


def strip(room, box, count=8, **timing):
    """Render a short horizontal strip and record its footprint in the manifest."""
    def bake(paint):
        if __name__ != '__main__':
            return paint
        OUT.mkdir(parents=True, exist_ok=True)
        with Image.open(ROOT / 'rooms' / f'{room}.png') as source:
            original = source.convert('RGBA')
        left, top, right, bottom = box
        assert 0 <= left < right <= original.width and 0 <= top < bottom <= original.height
        width, height = right - left, bottom - top
        sheet = Image.new('RGBA', (width * count, height))
        backdrop = original.crop(box)
        for i in range(count):
            frame = original.copy()
            paint(frame, ImageDraw.Draw(frame), i)
            # The wall behind the drying photographs darkens with the shutters.
            # Transparent gaps also let overlapping strips move independently.
            cutout = changed_pixels(frame.crop(box), backdrop)
            sheet.paste(cutout, (width * i, 0), cutout)
        assert sheet.getbbox() is not None, f'No visible motion for {paint.__name__}'
        sheet.save(OUT / f'{paint.__name__}.png', optimize=True)
        CUES.setdefault(room, []).append(dict(name=paint.__name__, x=left, y=top, width=width, height=height, frames=count, **timing))
        return paint
    return bake


# Freddy: a stranger at a lit window for the length of one flash.
@strip('noir-alley', (287, 37, 297, 55), 4, once=True, delay=43)
def watcher(frame, d, i):
    d.rectangle((287, 37, 296, 54), fill=('#8896af', '#48536a', '#242b3c', '#777f96')[i])
    d.ellipse((289, 40, 294, 47), fill=INK)
    d.polygon([(287, 55), (288, 48), (292, 46), (295, 48), (296, 55)], fill=INK)
    d.line((291, 37, 291, 54), fill='#34394b')
    d.line((287, 46, 296, 46), fill='#34394b')


@strip('noir-alley', (78, 123, 374, 140))
def puddles(frame, d, i):
    for x, y, offset in ((96, 130, 1), (156, 135, 4), (237, 127, 0), (304, 133, 6), (360, 127, 3)):
        r = (i + offset) % 8
        if r < 6:
            d.ellipse((x - r * 2, y - r // 2, x + r * 2, y + r // 2), outline=('#778099' if r < 2 else '#4c5467' if r < 4 else '#383e52'))


@strip('noir-office', (185, 78, 203, 87), delay=26, gap=115, after='map', until='phone')
def receiver(frame, d, i):
    receiver = frame.crop((186, 80, 202, 86))
    d.rectangle((185, 79, 202, 85), fill=frame.getpixel((185, 80)))
    frame.paste(receiver, (186 + (0, -1, 1, 0, 0, -1, 1, 0)[i], 80 - i % 2))


@strip('noir-bedroom', (193, 47, 212, 70), 20, delay=23, gap=89, until='shutters')
def tram(frame, d, i):
    # The car rolls past behind both mullions.
    x = 212 - 3 * i
    d.rectangle((x, 51, x + 37, 70), fill='#43485a')
    d.line((x - 1, 51, x + 38, 51), fill=INK)
    d.line((x, 64, x + 37, 64), fill='#c17653')
    for j in range(5):
        d.rectangle((x + 2 + j * 7, 54, x + 6 + j * 7, 61), fill='#e7c894')
    d.line((193, 58, 211, 58), fill='#3d455b')
    d.rectangle((201, 47, 203, 69), fill='#3d455b')


@strip('noir-bedroom', (80, 40, 174, 64), hold=3)
def drying(frame, d, i):
    d.line((78, 41, 118, 45, 174, 41), fill='#20232f')
    for j, x in enumerate((89, 113, 141, 160)):
        y = 44 - abs(118 - x) // 14
        offset = SWAY[(i + j) % 8]
        d.polygon([(x, y), (x + 10, y), (x + 10 + offset, y + 14), (x + offset, y + 14)], fill='#aab1bf')
        for row in range(2, 12):
            dx = x + round(offset * row / 14)
            d.line((dx + 1, y + row, dx + 9, y + row), fill='#343747')
            if row > 7:
                d.line((dx + 4, y + row, dx + 7, y + row), fill='#596071')
        d.rectangle((x + 4, y - 2, x + 5, y + 1), fill='#d4ad7e')


@strip('noir-landing', (145, 57, 162, 74), 4, revisit=True, once=True, delay=7, hold=2, stay=True)
def portrait(frame, d, i):
    for x in (151, 155):
        d.line((x - 1, 64, x + 1, 64), fill='#c9ccda' if i != 1 else '#4c5569')
        d.point((x + (-1, 0, 1, 1)[i], 64), fill=INK)


# Billy: the counterweights of a theatre that still runs without a crew.
@strip('stage-stage', (395, 24, 417, 105), hold=3)
def velvet(frame, d, i):
    for y in range(24, 105):
        dx = round((SWAY[i] - 2) * (y - 24) / 81)
        frame.paste(frame.crop((395 - dx, y, 417 - dx, y + 1)), (395, y))


@strip('stage-flyLoft', (207, 43, 258, 72), hold=3)
def spots(frame, d, i):
    for j, x in enumerate((214, 232, 250)):
        lamp = frame.crop((x - 4, 62, x + 5, 71))
        d.line((x, 43, x, 62), fill=frame.getpixel((x - 1, 47)))
        d.rectangle((x - 4, 62, x + 4, 70), fill=frame.getpixel((x + 5, 66)))
        dx = SWAY[(i + j) % 8]
        d.line((x, 43, x + dx, 62), fill='#936445')
        frame.paste(lamp, (x + dx, 62))


@strip('stage-pit', (113, 95, 128, 103), gap=39, delay=12)
def piano(frame, d, i):
    if i in (0, 1, 4, 6):
        x = (119, 119, 0, 0, 115, 0, 123, 0)[i]
        d.line((x, 96, x, 98), fill=INK)
        d.line((x, 99, x, 101), fill='#fff0cc')


@strip('stage-seamstress', (235, 98, 251, 108), hold=2)
def thimble(frame, d, i):
    color = frame.getpixel((243, 103))
    d.rectangle((239, 99, 247, 105), fill=frame.getpixel((238, 103)))
    x = 243 + SWAY[i]
    d.polygon([(x - 3, 104), (x + 3, 104), (x + 2 + SWAY[i], 99), (x - 2 + SWAY[i], 99)], fill=color)
    d.line((x - 3, 105, x + 3, 105), fill='#e8bb84')


@strip('stage-modelShop', (182, 78, 189, 89), 7, trigger='model', once=True, delay=5, stay=True)
def seat(frame, d, i):
    # The last seat in the little theatre folds up on its own.
    cushion = frame.crop((182, 86, 189, 89))
    d.rectangle((182, 86, 188, 88), fill=INK)
    frame.paste(cushion, (182, 86 - (0, 0, 2, 3, 5, 4, 5)[i]))


# Jason: water moves at a different speed to the trees and the boat.
@strip('forest-trailhead', (66, 15, 126, 54), hold=3)
def birch(frame, d, i):
    dy = SWAY[i]
    d.line((66, 45, 80, 36, 100, 34 + dy, 118, 27 + dy), fill='#4a624d', width=2)
    for j, (x, y) in enumerate(((81, 36), (93, 35), (105, 32), (116, 28))):
        bend = SWAY[(i + j) % 8]
        y += round(dy * (x - 66) / 50)
        tip = (x + 4 + bend, y - 9)
        d.line((x, y, *tip), fill='#53674d')
        d.line((x, y, tip[0] + 3, y + 8), fill='#425841')
        for dx, dy_leaf in ((0, 0), (-4, 2), (3, 3), (2, 14), (3, 17)):
            u, v = tip[0] + dx, tip[1] + dy_leaf
            d.polygon([(u - 3, v), (u, v - 3), (u + 3, v), (u + bend, v + 3)], fill='#254939')
            d.line((u - 2, v, u, v - 2), fill='#476045')


@strip('forest-trailhead', (215, 44, 268, 69), hold=2, until='ribbon')
def ribbon(frame, d, i):
    color = frame.getpixel((249, 57))
    for y in range(51, 65):
        dx = round(SWAY[(i + (y - 51) // 6) % 8] * (y - 51) / 6)
        for x in range(246, 254):
            if frame.getpixel((x, y)) == color:
                d.point((x, y), fill=frame.getpixel((244, y)))
        d.line((247 + dx, y, 250 + dx, y), fill=color)


@strip('forest-ford', (160, 83, 370, 111))
def ford(frame, d, i):
    for j in range(28):
        x = 160 + (j * 33 + i * 3) % 192
        y = 84 + j * 7 % 23
        d.line((x, y, x + 3 + j % 8, y), fill='#345447')
    for x in (211, 237, 263, 289, 315):
        d.arc((x - 9, 106 - i % 2, x + 9, 111), 190, 335, fill='#94aa88')


@strip('forest-quay', (164, 54, 305, 110), hold=3)
def ferry(frame, d, i):
    # Heave and a slight roll about the middle of the hull.
    boat = frame.crop((167, 56, 303, 108))
    for x in range(167, 303):
        dy = round(SWAY[i] * .7 + (x - 235) / 110 * SWAY[(i + 2) % 8])
        frame.paste(boat.crop((x - 167, 0, x - 166, 52)), (x, 56 + dy))
    for x in range(178, 290, 22):
        d.line((x, 108 + i % 2, x + 9, 108 + i % 2), fill='#4e7361')


@strip('forest-windStation', (161, 41, 190, 60), 12)
def anemometer(frame, d, i):
    d.rectangle((161, 41, 189, 57), fill='#102d25')
    d.line((175, 48, 175, 59), fill='#071816', width=2)
    for k in range(3):
        angle = math.tau * (k / 3 + i / 12)
        x = 175 + round(10 * math.cos(angle))
        y = 49 + round(5 * math.sin(angle))
        d.line((175, 49, x, y), fill='#527760')
        d.pieslice((x - 2, y - 2, x + 2, y + 2), 0, 180, fill='#759677')
        d.line((x - 2, y, x + 2, y), fill='#aec5a2')


# Michael: the puppet stops speaking a moment after the dialogue closes.
@strip('circus-boxOffice', (148, 42, 251, 48), delay=15, gap=30)
def bulbs(frame, d, i):
    for j in (0, 2, 5, 7):
        x = 150 + 12 * j
        if (i + j) % 5 in (1, 2):
            d.ellipse((x - 1, 43, x + 2, 46), fill='#385474')


@strip('circus-boxOffice', (219, 55, 236, 84), 16, trigger='puppet', once=True)
def murmur(frame, d, i):
    jaw = (1, 2, 0, 1, 2, 1, 0, 0, 2, 0, 2, 1, 1, 0, 1, 0)[i]
    d.rectangle((225, 69, 229, 69 + jaw), fill=INK)
    if jaw > 1:
        d.line((226, 70, 228, 70), fill='#b94540')
    if 6 < i < 13:
        d.line((225, 64, 230, 65), fill='#ddbf9b', width=2)
        for x in (226, 230):
            d.line((x, 64, x, 65), fill=INK)


@strip('circus-workshop', (216, 79, 229, 100), after='box')
def crank(frame, d, i):
    d.rectangle((217, 82, 226, 92), fill=frame.getpixel((224, 89)))
    angle = math.tau * i / 8
    x, y = 221 + round(3 * math.cos(angle)), 88 + round(5 * math.sin(angle))
    d.line((216, 89, x, y), fill='#d7a268')
    d.rectangle((x, y, x + 3, y + 1), fill='#f1d699')


@strip('circus-workshop', (299, 71, 314, 86), hold=2, gap=50)
def automaton(frame, d, i):
    for x in (303, 309):
        d.point((x + SWAY[i] // 2, 76), fill=INK)
    if i in (2, 3, 4):
        d.rectangle((304, 81, 308, 82), fill='#5a2122')


@strip('circus-organ', (267, 70, 305, 112), hold=2)
def bellows(frame, d, i):
    d.rectangle((270, 72, 300, 111), fill=frame.getpixel((268, 106)))
    top = 78 + SWAY[i] * 3
    for fold in range(6):
        y = top + round((112 - top) * fold / 6)
        bottom = top + round((112 - top) * (fold + 1) / 6)
        d.polygon([(270, y), (300, y), (296, bottom), (274, bottom)], fill='#61392b')
        d.line((270, y, 300, y), fill='#a67549')
    d.rectangle((268, top - 2, 302, top), fill='#966340')


# Adrian: rippling reflections, a moving meter and the cutting stylus.
@strip('radio-pier', (340, 119, 417, 144))
def windows(frame, d, i):
    for y in range(120, 144):
        dx = SWAY[(i + y // 3) % 8]
        frame.paste(frame.crop((342, y, 414, y + 1)), (342 + dx, y))


@strip('radio-pier', (393, 119, 416, 144), 10, trigger='window', once=True, delay=3, hold=2)
def boy(frame, d, i):
    # Upside-down silhouette. A single eye appears as the boy faces the pier.
    x = 404 + (0, 0, -1, -1, -1, -1, -1, -1, 0, 0)[i]
    d.ellipse((x - 3, 126, x + 3, 134), fill='#0b1a25')
    if 1 < i < 8:
        d.point((x - 2, 129), fill='#ffe3aa')
        if i not in (2, 6):
            d.point((x + 1, 129), fill='#ee9a3a')


@strip('radio-booth', (155, 45, 200, 56), hold=2, after='switch')
def indicators(frame, d, i):
    for j, x in enumerate((160, 177, 194)):
        if (i + 2 * j) % 8 < 3:
            d.ellipse((x - 3, 47, x + 3, 53), fill='#f99435')
            d.ellipse((x - 2, 48, x, 50), fill='#ffe6a1')


@strip('radio-booth', (224, 67, 249, 81), after='switch')
def meter(frame, d, i):
    d.rectangle((224, 67, 248, 80), fill='#08141f', outline='#53798a')
    d.rectangle((226, 69, 246, 78), fill='#ccad76')
    for x in range(228, 246, 3):
        d.line((x, 70, x, 71), fill='#b43324' if x > 239 else INK)
    d.line((236, 78, 236 + (1, 4, 7, 2, -3, 0, -5, -4)[i], 71), fill=INK)


@strip('radio-booth', (214, 82, 262, 94), after='deck')
def reels(frame, d, i):
    for x in (222, 250):
        for k in range(3):
            angle = math.tau * (i / 8 + k / 3)
            dx, dy = round(4 * math.cos(angle)), round(3 * math.sin(angle))
            d.line((x + dx, 88 + dy, x + dx + 1, 88 + dy), fill='#a8cadd')


@strip('radio-cuttingRoom', (158, 87, 211, 95), 12, until='wax')
def record(frame, d, i):
    angle = math.tau * i / 12
    x, y = 185 + round(15 * math.cos(angle)), 91 + round(2 * math.sin(angle))
    d.ellipse((179, 90, 191, 92), fill='#bd7530')
    d.line((x, y, x + 3, y), fill='#a0bccb')


@strip('radio-hydrophone', (121, 67, 162, 94))
def trace(frame, d, i):
    d.rectangle((121, 67, 161, 93), fill='#a4c0c6')
    d.line((122, 82, 160, 82), fill='#a95024')
    for x in range(124 - 2 * i, 164, 16):
        d.line((x - 2, 82, x, 72, x + 2, 82), fill='#a95024')
    d.line((159, 67, 156, 82 - (10 if i == 0 else 0)), fill=INK)


# Dawn recalls the fire, the trail and the coin from earlier in the night.
@strip('dawn-ashes', (207, 104, 247, 115), hold=3)
def coals(frame, d, i):
    for j in range(9):
        x = 211 + j * 3
        d.line((x, 108 + j % 3, x + 2, 108 + j % 3), fill=('#813831', '#bf5237', '#ffe6ad')[(i + j * 5) % 3])


@strip('dawn-trail', (201, 65, 221, 80), hold=2)
def pennant(frame, d, i):
    y = 72 + SWAY[i]
    d.polygon([(210, 73), (216, y), (220, y + 2), (216, y + 4), (210, 76)], fill='#bd6758')


@strip('dawn-mirrors', (147, 103, 159, 115))
def coin(frame, d, i):
    d.rectangle((150, 109, 156, 111), fill=frame.getpixel((148, 110)))
    d.rectangle((150, 112, 156, 113), fill=frame.getpixel((148, 113)))
    radius = abs(round(3 * math.cos(math.pi * i / 8)))
    d.ellipse((153 - radius, 105, 153 + radius, 112), fill='#e98647', outline='#ffcf80')
    if radius >= 2:
        d.point((153, 108), fill=INK)


def pickups():
    """Lift exactly the loose pixels that disappear from the three sets."""
    sheet = Image.new('RGBA', (20 * 3, 20))
    for column, (room, prop) in enumerate((
        ('noir-alley', 'ticket'), ('circus-boxOffice', 'coin'), ('radio-pier', 'spool'),
    )):
        before, after = [Image.open(ROOT / 'rooms' / f'{name}.png').convert('RGB')
                         for name in (room, f'{room}-without-{prop}')]
        changed_pixels(before, after)
        cutout = before.crop(before.getbbox())
        assert cutout.width <= 20 and cutout.height <= 20
        sheet.paste(cutout, (20 * column + 10 - cutout.width // 2, 10 - cutout.height // 2))
    sheet.save(OUT / 'pickups.png', optimize=True)


if __name__ == '__main__':
    pickups()
    (OUT / 'sets.json').write_text(json.dumps(CUES, indent=2) + '\n', encoding='utf-8')
