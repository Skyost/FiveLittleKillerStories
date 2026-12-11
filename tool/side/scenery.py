"""Reusable placement, architecture and props for painted side-view rooms."""
import math
import random

from PIL import Image

from .tiles import ACCENT_RGB, FLOOR, HEIGHT, RAMP_RGB, WALL_TOP, Room, piece


def plan(room, spawn, weather=None, dark=False, lit_by=None):
    """Start the layout beside its painting. All x positions use the backdrop pixel grid."""
    room.meta = {'width': room.width, 'spawn': spawn, 'doors': {}, 'spots': {}, 'residents': {}, 'hides': [], 'lights': []}
    if room.outdoor:
        room.meta['outdoor'] = True
    if weather or room.outdoor:
        room.meta['weather'] = weather or 'clear'
    if dark:
        room.meta['dark'] = True
    if lit_by:
        room.meta['litBy'] = lit_by
    return room


def spot(room, action, x, y, bounds=()):
    """Attach an action to a room pixel. Optional bounds cover the whole prop for touch."""
    room.meta['spots'][action] = [x, y, *bounds]


def resident(room, sprite, x, facing):
    room.meta['residents'][sprite] = [x, 0, facing]


def hide(room, x, width, motion):
    """Keep the interaction and its foreground in the same order."""
    room.meta['hides'].append([x, 0, width])
    return room.foreground(motion)


def light(room, x, y, radius, tint='warm'):
    room.meta['lights'].append([x, y, radius] + ([tint] if tint != 'warm' else []))


def room_tone(room, i):
    return room.tone(max(0, min(11, i)))


def accent(i):
    return ACCENT_RGB[max(0, min(4, i))] + (255,)


def outdoors(width, ground='earth', horizon=84):
    """Night sky, far hills and the ground figures walk on, cut like the rooms."""
    room = Room(width, outdoor=True)
    d = room.draw
    rng = random.Random(width * 7 + horizon)
    for y in range(0, FLOOR):
        band = 0 if y < 30 else 1 if y < 62 else 2
        d.line((0, y, width, y), fill=room_tone(room, band))
        if y in (29, 61):
            for x in range(y % 2, width, 2):
                d.point((x, y + 1), fill=room_tone(room, band))
    for _ in range(width // 9):
        x, y = rng.randrange(width), rng.randrange(4, 56)
        d.point((x, y), fill=room_tone(room, rng.choice((6, 7, 9))))
    ground_strip(room, ground)
    return room


def ground_strip(room, ground):
    d = room.draw
    width = room.width
    if ground == 'earth':
        d.rectangle((0, FLOOR, width, FLOOR + 6), fill=room_tone(room, 4))
        d.line((0, FLOOR, width, FLOOR), fill=room_tone(room, 6))
        d.rectangle((0, FLOOR + 7, width, HEIGHT), fill=room_tone(room, 2))
        rng = random.Random(width)
        for x in range(0, width, 3):
            h = rng.choice((0, 1, 2, 2, 3, 4))
            if h:
                d.line((x, FLOOR - h, x, FLOOR - 1), fill=room_tone(room, 5 if h < 3 else 6))
        for _ in range(width // 4):
            x, y = rng.randrange(width), rng.randrange(FLOOR + 9, HEIGHT)
            d.rectangle((x, y, x + rng.choice((1, 2, 3)), y + 1), fill=room_tone(room, 3))
        for x in range(-10, width, 46):
            d.arc((x, FLOOR + 14, x + 40, FLOOR + 40), 200, 340, fill=room_tone(room, 1))
    elif ground == 'boards':
        d.rectangle((0, FLOOR, width, FLOOR + 5), fill=room_tone(room, 6))
        d.line((0, FLOOR, width, FLOOR), fill=room_tone(room, 8))
        for x in range(0, width, 14):
            d.line((x, FLOOR + 1, x, FLOOR + 5), fill=room_tone(room, 4))
        d.rectangle((0, FLOOR + 6, width, HEIGHT), fill=room_tone(room, 2))
        for y in range(FLOOR + 10, HEIGHT, 4):
            for x in range((y * 7) % 23, width, 23):
                d.line((x, y, x + 9, y), fill=room_tone(room, 4 if y % 8 else 3))
        for x in range(10, width, 64):
            d.rectangle((x, FLOOR + 6, x + 5, HEIGHT), fill=room_tone(room, 3))
            d.line((x + 1, FLOOR + 6, x + 1, HEIGHT), fill=room_tone(room, 5))
    elif ground == 'road':
        d.rectangle((0, FLOOR, width, FLOOR + 4), fill=room_tone(room, 6))
        d.line((0, FLOOR, width, FLOOR), fill=room_tone(room, 8))
        d.rectangle((0, FLOOR + 5, width, HEIGHT), fill=room_tone(room, 3))
        for x in range(0, width, 30):
            d.rectangle((x, FLOOR + 18, x + 14, FLOOR + 19), fill=room_tone(room, 8))


def tent(width, a=4, b=5):
    """Striped canvas: the slopes of the roof above, the walls, sawdust on earth."""
    room = Room(width)
    d = room.draw
    d.rectangle((0, 0, width, FLOOR), fill=room_tone(room, a))
    for x in range(0, width, 16):
        d.rectangle((x, WALL_TOP, x + 7, FLOOR - 1), fill=room_tone(room, b))
    for x in range(0, width, 16):
        d.polygon([(x, WALL_TOP), (x + 8, WALL_TOP), (x + 8 + (x - width / 2) * .25, 0), (x + (x - width / 2) * .25, 0)], fill=room_tone(room, b - 2))
    d.rectangle((0, WALL_TOP - 2, width, WALL_TOP + 1), fill=room_tone(room, a + 3))
    for x in range(0, width, 16):
        d.pieslice((x, WALL_TOP - 6, x + 16, WALL_TOP + 8), 0, 180, fill=room_tone(room, b + 2))
        d.pieslice((x + 4, WALL_TOP - 2, x + 12, WALL_TOP + 6), 0, 180, fill=accent(2))
    d.rectangle((0, 0, width, 3), fill=room_tone(room, 1))
    d.rectangle((0, FLOOR - 8, width, FLOOR - 1), fill=room_tone(room, a - 2))
    for x in range(4, width, 16):
        d.line((x, FLOOR - 8, x + 4, FLOOR - 1), fill=room_tone(room, a - 1))
    ground_strip(room, 'earth')
    d.rectangle((0, FLOOR, width, FLOOR + 3), fill=room_tone(room, 7))
    for x in range(0, width, 5):
        d.point((x + (x * 3) % 4, FLOOR + 1), fill=room_tone(room, 9))
    for x0 in (0, width - 4):
        d.rectangle((x0, 0, x0 + 3, FLOOR), fill=room_tone(room, 1))
    return room


def door(room, to, x, style='panel', kind='back'):
    d = room.draw
    top = FLOOR - 46
    if kind == 'back':
        if style == 'panel':
            d.rectangle((x - 14, top - 3, x + 14, FLOOR - 1), fill=room_tone(room, 2))
            d.rectangle((x - 11, top, x + 11, FLOOR - 1), fill=room_tone(room, 5))
            d.rectangle((x - 8, top + 4, x + 8, top + 18), outline=room_tone(room, 4))
            d.rectangle((x - 8, top + 24, x + 8, FLOOR - 6), outline=room_tone(room, 4))
            d.line((x - 11, top, x + 11, top), fill=room_tone(room, 7))
            d.rectangle((x + 6, top + 22, x + 8, top + 24), fill=accent(3))
        elif style == 'velvet':
            d.rectangle((x - 16, top - 6, x + 16, FLOOR - 1), fill=room_tone(room, 0))
            for side in (-1, 1):
                pts = [(x + side * 16, top - 6), (x + side * 4, top - 6), (x + side * 13, top + 22), (x + side * 9, FLOOR - 1), (x + side * 16, FLOOR - 1)]
                d.polygon(pts, fill=room_tone(room, 6))
                for f in (6, 10, 13):
                    d.line((x + side * f, top - 4, x + side * (f + 2), FLOOR - 2), fill=room_tone(room, 4))
                d.rectangle((x + side * 13 - 1, top + 20, x + side * 13 + 1, top + 23), fill=accent(3))
            d.rectangle((x - 18, top - 9, x + 18, top - 5), fill=accent(2))
        elif style == 'flap':
            d.polygon([(x - 17, FLOOR - 1), (x, top - 6), (x + 17, FLOOR - 1)], fill=room_tone(room, 0))
            d.polygon([(x - 17, FLOOR - 1), (x, top - 6), (x - 9, FLOOR - 1)], fill=room_tone(room, 7))
            d.polygon([(x + 17, FLOOR - 1), (x, top - 6), (x + 9, FLOOR - 1)], fill=room_tone(room, 6))
            d.line((x, top - 6, x, top - 12), fill=room_tone(room, 8))
        elif style == 'hatch':
            d.rounded_rectangle((x - 13, top - 2, x + 13, FLOOR - 1), 5, fill=room_tone(room, 2))
            d.rounded_rectangle((x - 11, top, x + 11, FLOOR - 1), 4, fill=room_tone(room, 6))
            d.ellipse((x - 6, top + 6, x + 6, top + 18), fill=room_tone(room, 3))
            d.ellipse((x - 4, top + 8, x + 4, top + 16), fill=room_tone(room, 1))
            d.point((x - 2, top + 10), fill=room_tone(room, 8))
            for ry in (top + 3, FLOOR - 4):
                for rx in (x - 9, x + 9):
                    d.point((rx, ry), fill=room_tone(room, 9))
            d.rectangle((x + 6, top + 26, x + 9, top + 28), fill=room_tone(room, 9))
        elif style == 'arch':
            d.rectangle((x - 13, top + 6, x + 13, FLOOR - 1), fill=room_tone(room, 0))
            d.ellipse((x - 13, top - 4, x + 13, top + 18), fill=room_tone(room, 0))
            d.arc((x - 15, top - 6, x + 15, top + 20), 180, 360, fill=room_tone(room, 6))
        elif style == 'glass':
            d.rectangle((x - 13, top - 3, x + 13, FLOOR - 1), fill=room_tone(room, 2))
            d.rectangle((x - 11, top, x + 11, FLOOR - 1), fill=room_tone(room, 6))
            for gy in range(top + 3, top + 26, 8):
                for gx in (x - 8, x + 1):
                    d.rectangle((gx, gy, gx + 6, gy + 6), fill=room_tone(room, 3))
                    d.point((gx + 1, gy + 1), fill=room_tone(room, 8))
            d.rectangle((x + 6, top + 28, x + 8, top + 30), fill=accent(3))
        room.meta['doors'][str(to)] = {'x': x}
        if style != 'panel':
            room.meta['doors'][str(to)]['style'] = style
    elif kind == 'up':
        hole = 0 if not room.outdoor else 20
        d.rectangle((x - 13, 0, x + 13, WALL_TOP - 1), fill=room_tone(room, 0))
        for rail in (x - 8, x + 8):
            d.rectangle((rail - 1, hole, rail, FLOOR - 1), fill=room_tone(room, 7))
        for y in range(FLOOR - 6, hole, -8):
            d.line((x - 8, y, x + 8, y), fill=room_tone(room, 6))
        room.meta['doors'][str(to)] = {'x': x, 'kind': 'up'}
    elif kind == 'down':
        d.rectangle((x - 13, FLOOR, x + 13, HEIGHT), fill=room_tone(room, 0))
        d.line((x - 13, FLOOR, x + 13, FLOOR), fill=room_tone(room, 7))
        for rail in (x - 8, x + 8):
            d.rectangle((rail - 1, FLOOR - 16, rail, HEIGHT), fill=room_tone(room, 7))
            d.ellipse((rail - 2, FLOOR - 18, rail + 1, FLOOR - 15), fill=room_tone(room, 8))
        for y in range(FLOOR + 6, HEIGHT, 8):
            d.line((x - 8, y, x + 8, y), fill=room_tone(room, 5))
        room.meta['doors'][str(to)] = {'x': x, 'kind': 'down'}
    elif kind == 'edge':
        room.meta['doors'][str(to)] = {'x': x, 'kind': 'edge'}


def table(room, x0, x1, top, tone=5, cloth=None):
    d = room.draw
    d.rectangle((x0, top, x1, top + 3), fill=room_tone(room, tone))
    d.line((x0, top, x1, top), fill=room_tone(room, tone + 2))
    for lx in (x0 + 2, x1 - 4):
        d.rectangle((lx, top + 4, lx + 2, FLOOR - 1), fill=room_tone(room, tone - 2))
    if cloth is not None:
        d.polygon([(x0 - 1, top), (x1 + 1, top), (x1 + 2, top + 10), (x0 - 2, top + 10)], fill=cloth)


def shelf(room, x0, x1, y, items=(), tone=5):
    d = room.draw
    d.rectangle((x0, y, x1, y + 2), fill=room_tone(room, tone))
    d.line((x0 + 2, y + 3, x0 + 5, y + 7), fill=room_tone(room, tone - 2))
    d.line((x1 - 2, y + 3, x1 - 5, y + 7), fill=room_tone(room, tone - 2))
    x = x0 + 3
    for w, h, t in items:
        d.rectangle((x, y - h, x + w - 1, y - 1), fill=room_tone(room, t) if isinstance(t, int) else t)
        d.line((x, y - h, x + w - 1, y - h), fill=room_tone(room, (t if isinstance(t, int) else 6) + 2))
        x += w + 1


def cabinet(room, x0, x1, top, rows=3, cols=1, tone=4):
    d = room.draw
    d.rectangle((x0, top, x1, FLOOR - 1), fill=room_tone(room, tone))
    d.line((x0, top, x1, top), fill=room_tone(room, tone + 3))
    h = (FLOOR - 4 - top - 3) / rows
    w = (x1 - x0 - 4) / cols
    for r in range(rows):
        for c in range(cols):
            bx, by = x0 + 2 + c * w, top + 3 + r * h
            d.rectangle((bx, by, bx + w - 2, by + h - 2), outline=room_tone(room, tone - 2))
            d.rectangle((bx + w / 2 - 2, by + h / 2 - 1, bx + w / 2 + 1, by + h / 2), fill=room_tone(room, tone + 4))


def window(room, x0, y0, x1, y1, moon=True, mullions=2):
    d = room.draw
    d.rectangle((x0 - 2, y0 - 2, x1 + 2, y1 + 2), fill=room_tone(room, 6))
    d.rectangle((x0, y0, x1, y1), fill=room_tone(room, 1))
    for y in range(y0, y1, 3):
        d.line((x0, y, x1, y), fill=room_tone(room, 2 if y < (y0 + y1) / 2 else 1))
    if moon:
        cx, cy = x0 + (x1 - x0) * .7, y0 + (y1 - y0) * .3
        d.ellipse((cx - 3, cy - 3, cx + 3, cy + 3), fill=room_tone(room, 10))
    for i in range(1, mullions):
        mx = x0 + (x1 - x0) * i / mullions
        d.line((mx, y0, mx, y1), fill=room_tone(room, 6))
    d.line((x0, (y0 + y1) // 2, x1, (y0 + y1) // 2), fill=room_tone(room, 6))
    d.rectangle((x0 - 3, y1 + 2, x1 + 3, y1 + 4), fill=room_tone(room, 7))


def poster(room, x0, y0, x1, y1, tone=9, ink=None):
    d = room.draw
    d.rectangle((x0, y0, x1, y1), fill=room_tone(room, tone))
    d.rectangle((x0 + 2, y0 + 2, x1 - 2, y0 + 5), fill=ink or accent(2))
    for y in range(y0 + 8, y1 - 2, 3):
        d.line((x0 + 3, y, x1 - 3 - (y * 5) % 7, y), fill=room_tone(room, tone - 4))
    d.polygon([(x1 - 4, y1), (x1, y1 - 4), (x1, y1)], fill=room_tone(room, tone - 3))


def frame(room, x0, y0, x1, y1, inner=3):
    d = room.draw
    d.rectangle((x0, y0, x1, y1), fill=room_tone(room, 7))
    d.rectangle((x0 + 2, y0 + 2, x1 - 2, y1 - 2), fill=room_tone(room, inner))
    d.line((x0 + 3, y1 - 4, (x0 + x1) // 2, y0 + 5), fill=room_tone(room, inner + 2))
    d.line(((x0 + x1) // 2, y0 + 5, x1 - 3, y1 - 6), fill=room_tone(room, inner + 2))


def hanging_lamp(room, x, y, shade=3, cord_from=WALL_TOP):
    d = room.draw
    d.line((x, cord_from, x, y - 5), fill=room_tone(room, 2))
    d.polygon([(x - 7, y), (x + 7, y), (x + 3, y - 5), (x - 3, y - 5)], fill=room_tone(room, shade))
    d.line((x - 7, y, x + 7, y), fill=room_tone(room, shade + 3))
    d.ellipse((x - 2, y - 1, x + 2, y + 3), fill=accent(4))


def bulbs(room, x0, x1, y, sag=8, step=10):
    d = room.draw
    n = max(1, (x1 - x0) // step)
    pts = [(x0 + i * (x1 - x0) / n, y + sag * math.sin(math.pi * i / n)) for i in range(n + 1)]
    d.line(pts, fill=room_tone(room, 2))
    for i, (px, py) in enumerate(pts):
        d.ellipse((px - 1, py + 1, px + 1, py + 3), fill=accent(4 if i % 2 else 3))


def crate(room, x, w=24, h=20, bottom=FLOOR, tone=5):
    d = room.draw
    d.rectangle((x, bottom - h, x + w, bottom - 1), fill=room_tone(room, tone))
    d.rectangle((x, bottom - h, x + w, bottom - 1), outline=room_tone(room, tone - 2))
    d.line((x + 2, bottom - h + 2, x + w - 2, bottom - 3), fill=room_tone(room, tone - 1))
    d.line((x, bottom - h, x + w, bottom - h), fill=room_tone(room, tone + 2))
    return bottom - h


def chair(room, x, flip=False, tone=4):
    d = room.draw
    s = -1 if flip else 1
    # Seat at a sitter's knee, back to the middle of the chest.
    d.rectangle((min(x, x + s * 10), FLOOR - 10, max(x, x + s * 10), FLOOR - 9), fill=room_tone(room, tone + 1))
    d.line((x, FLOOR - 8, x, FLOOR - 1), fill=room_tone(room, tone))
    d.line((x + s * 10, FLOOR - 8, x + s * 10, FLOOR - 1), fill=room_tone(room, tone))
    d.rectangle((min(x, x + s * 2), FLOOR - 22, max(x, x + s * 2), FLOOR - 10), fill=room_tone(room, tone))
    d.line((x, FLOOR - 22, x + s * 2, FLOOR - 22), fill=room_tone(room, tone + 3))


def stool(room, x, h=18, tone=6, top=None):
    d = room.draw
    d.rectangle((x - 7, FLOOR - h, x + 7, FLOOR - h + 2), fill=top or room_tone(room, tone + 1))
    d.line((x - 5, FLOOR - h + 3, x - 7, FLOOR - 1), fill=room_tone(room, tone - 1))
    d.line((x + 5, FLOOR - h + 3, x + 7, FLOOR - 1), fill=room_tone(room, tone - 1))
    d.line((x, FLOOR - h + 3, x, FLOOR - 1), fill=room_tone(room, tone - 2))


def mannequin(room, x, coat=None):
    """Dress form with its shoulders level with the characters' shoulders."""
    d = room.draw
    d.rectangle((x - 1, FLOOR - 16, x, FLOOR - 4), fill=room_tone(room, 7))
    d.polygon([(x - 6, FLOOR - 1), (x + 6, FLOOR - 1), (x + 2, FLOOR - 4), (x - 2, FLOOR - 4)], fill=room_tone(room, 7))
    d.line((x - 6, FLOOR - 1, x + 6, FLOOR - 1), fill=room_tone(room, 9))
    d.ellipse((x - 6, FLOOR - 32, x + 6, FLOOR - 14), fill=room_tone(room, 8))
    d.rectangle((x - 1, FLOOR - 35, x + 1, FLOOR - 32), fill=room_tone(room, 7))
    d.ellipse((x - 2, FLOOR - 38, x + 2, FLOOR - 35), fill=room_tone(room, 7))
    if coat is not None:
        d.polygon([(x - 7, FLOOR - 31), (x + 7, FLOOR - 31), (x + 9, FLOOR - 12), (x - 9, FLOOR - 12)], fill=coat)
        d.line((x, FLOOR - 31, x, FLOOR - 13), fill=room_tone(room, 1))


def rack(room, x0, x1, y, garments):
    d = room.draw
    d.line((x0, y, x1, y), fill=room_tone(room, 7))
    for px in (x0, x1):
        d.line((px, y, px, FLOOR - 1), fill=room_tone(room, 5))
        d.line((px - 5, FLOOR - 1, px + 5, FLOOR - 1), fill=room_tone(room, 5))
    gx = x0 + 4
    for w, length, tone in garments:
        d.line((gx + w // 2, y, gx + w // 2, y + 3), fill=room_tone(room, 8))
        fill = room_tone(room, tone) if isinstance(tone, int) else tone
        d.polygon([(gx, y + 3), (gx + w, y + 3), (gx + w + 2, y + length), (gx - 2, y + length)], fill=fill)
        d.line((gx + w // 2, y + 5, gx + w // 2, y + length - 2), fill=room_tone(room, 1))
        gx += w + 3


def mirror(room, x0, y0, x1, y1, lights=False, tone=3):
    d = room.draw
    d.rectangle((x0 - 2, y0 - 2, x1 + 2, y1 + 2), fill=room_tone(room, 7))
    d.rectangle((x0, y0, x1, y1), fill=room_tone(room, tone))
    for k in range(0, x1 - x0, 9):
        d.line((x0 + k, y1, min(x1, x0 + k + (y1 - y0) // 2), y1 - (y1 - y0) // 2), fill=room_tone(room, tone + 2))
    if lights:
        for x in range(x0, x1 + 1, 7):
            d.ellipse((x - 1, y0 - 5, x + 1, y0 - 3), fill=accent(4))
        for y in range(y0 + 3, y1, 7):
            for x in (x0 - 5, x1 + 3):
                d.ellipse((x, y, x + 2, y + 2), fill=accent(4))


def dials(room, x0, y0, x1, y1, n=3, tone=3, glow=False):
    d = room.draw
    d.rectangle((x0, y0, x1, y1), fill=room_tone(room, tone))
    d.rectangle((x0, y0, x1, y1), outline=room_tone(room, tone + 3))
    step = (x1 - x0) / n
    for i in range(n):
        cx, cy = x0 + step * (i + .5), (y0 + y1) / 2
        r = min(step, y1 - y0) / 2 - 2
        d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=room_tone(room, 9) if not glow else accent(3))
        d.ellipse((cx - r + 1, cy - r + 1, cx + r - 1, cy + r - 1), outline=room_tone(room, 5))
        ang = -2.2 + i * 1.3
        d.line((cx, cy, cx + math.cos(ang) * (r - 1), cy + math.sin(ang) * (r - 1)), fill=room_tone(room, 1))


def tubes(room, x0, y, n=4):
    d = room.draw
    for i in range(n):
        x = x0 + i * 7
        d.rectangle((x, y - 12, x + 4, y), fill=room_tone(room, 5))
        d.ellipse((x, y - 15, x + 4, y - 9), fill=accent(3 if i % 2 else 2))
        d.point((x + 1, y - 13), fill=accent(4))


def drape(room, x0, x1, top=0, tone=6, gather=None):
    """A heavy curtain with folds; gathered towards one side when [gather] is given."""
    d = room.draw
    d.rectangle((x0, top, x1, FLOOR - 1), fill=room_tone(room, tone))
    for x in range(x0, x1, 6):
        d.line((x + 1, top, x + 1, FLOOR - 1), fill=room_tone(room, tone - 2))
        d.line((x + 3, top, x + 3, FLOOR - 1), fill=room_tone(room, tone + 1))
    if gather is not None:
        d.rectangle((gather - 3, top + 52, gather + 3, top + 56), fill=accent(2))


def footlights(room, x0, x1):
    d = room.draw
    d.rectangle((x0, FLOOR - 5, x1, FLOOR - 1), fill=room_tone(room, 2))
    for x in range(x0 + 6, x1 - 4, 18):
        d.pieslice((x - 4, FLOOR - 9, x + 4, FLOOR - 1), 180, 360, fill=accent(3))


def pine(room, x, base_y, h, tone):
    d = room.draw
    d.rectangle((x - 1, base_y - h // 4, x + 1, base_y), fill=room_tone(room, tone - 1))
    for i in range(4):
        w = h * (.42 - i * .08)
        y = base_y - h // 5 - i * h // 5
        d.polygon([(x - w, y), (x + w, y), (x, y - h // 3)], fill=room_tone(room, tone))


def treeline(room, base_y, tone, seed, step=14, height=(26, 44)):
    rng = random.Random(seed)
    for x in range(-6, room.width + 10, step):
        pine(room, x + rng.randrange(-4, 5), base_y, rng.randrange(*height), tone)


def birch(room, x, top=0, width=7, tone=9):
    d = room.draw
    d.rectangle((x, top, x + width, FLOOR - 1), fill=room_tone(room, tone))
    d.line((x, top, x, FLOOR - 1), fill=room_tone(room, tone + 2))
    rng = random.Random(x)
    for y in range(top + 6, FLOOR - 4, 7):
        dx = rng.randrange(0, width - 2)
        d.line((x + dx, y, x + dx + 3, y), fill=room_tone(room, 2))
    d.polygon([(x - 3, FLOOR - 1), (x, FLOOR - 8), (x + width, FLOOR - 8), (x + width + 3, FLOOR - 1)], fill=room_tone(room, tone - 1))


def trunk(room, x, w, tone=3, top=0):
    d = room.draw
    d.rectangle((x, top, x + w, FLOOR - 1), fill=room_tone(room, tone))
    for k in range(2, w - 1, 4):
        d.line((x + k, top, x + k + 1, FLOOR - 1), fill=room_tone(room, tone - 1))
    d.line((x + w, top, x + w, FLOOR - 1), fill=room_tone(room, tone + 1))
    d.polygon([(x - 5, FLOOR - 1), (x, FLOOR - 10), (x + w, FLOOR - 10), (x + w + 5, FLOOR - 1)], fill=room_tone(room, tone))


def water(room, y0, y1, tone=2, glint=True):
    d = room.draw
    d.rectangle((0, y0, room.width, y1), fill=room_tone(room, tone))
    rng = random.Random(y0)
    for y in range(y0 + 2, y1, 3):
        for x in range(rng.randrange(14), room.width, rng.randrange(18, 30)):
            d.line((x, y, x + rng.randrange(3, 9), y), fill=room_tone(room, tone + (2 if glint else 1)))


def railing(room, x0, x1, y, tone=7):
    d = room.draw
    d.line((x0, y, x1, y), fill=room_tone(room, tone))
    d.line((x0, y + 1, x1, y + 1), fill=room_tone(room, tone - 3))
    for x in range(x0, x1 + 1, 8):
        d.line((x, y, x, FLOOR - 1), fill=room_tone(room, tone - 2))


def bush(room, x, w=44, h=26, tone=4):
    """A clump of wet leaves, wide enough to crouch behind."""
    d = room.draw
    rng = random.Random(x * 31 + w)
    for i in range(9):
        cx = x - w / 2 + rng.random() * w
        r = rng.randrange(7, 12)
        cy = FLOOR - h + r + rng.random() * (h - 2 * r)
        d.ellipse((cx - r, cy - r, cx + r, FLOOR - 1 if cy + r > FLOOR - 4 else cy + r), fill=room_tone(room, tone))
    for i in range(14):
        cx, cy = x - w / 2 + rng.random() * w, FLOOR - h + 3 + rng.random() * (h - 8)
        d.ellipse((cx - 2, cy - 1, cx + 2, cy + 1), fill=room_tone(room, tone + 2))
    for i in range(8):
        cx = x - w / 2 + rng.random() * w
        d.line((cx, FLOOR - 1, cx + rng.randrange(-3, 4), FLOOR - 6), fill=room_tone(room, tone - 1))


def cut_sides(room):
    d = room.draw
    for x0 in (0, room.width - 6):
        d.rectangle((x0, 0, x0 + 5, HEIGHT), fill=room_tone(room, 2))


def fade(room, image, level):
    """Darkens a graded piece toward the night so it reads as far away."""
    px = image.load()
    for y in range(image.height):
        for x in range(image.width):
            r, g, b, a = px[x, y]
            if a:
                px[x, y] = RAMP_RGB[level] + (a,)
    return image


def silhouette(room, name, x, bottom, level, flip=False):
    image = fade(room, piece(name).copy(), level)
    if flip:
        image = image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    room.image.alpha_composite(image, (x, bottom - image.height))
