"""Tiles, palettes and room surfaces shared by the six side-view chapters."""
import colorsys
from contextlib import contextmanager
from pathlib import Path

from PIL import Image, ImageDraw
from PIL.ImageColor import getrgb as rgb

from .props import prop

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'assets' / 'exploration' / 'rooms'
HEIGHT = 144
FLOOR = 112
WALL_TOP = 32

NOIR_RAMP = ['#07080d', '#0f121b', '#181c29', '#222839', '#2e3549', '#3d455b', '#525b71', '#6c7589', '#8a92a4', '#aab1bf', '#cdd2db', '#eceef2']
NOIR_ACCENT = ['#3a220f', '#7a4518', '#c27a2a', '#eeb04a', '#ffe08a']

RAMP_RGB = [rgb(c) for c in NOIR_RAMP]
ACCENT_RGB = [rgb(c) for c in NOIR_ACCENT]


def use_palette(ramp, accent):
    """Switches the ramp every later piece is mapped onto, in place."""
    RAMP_RGB[:] = [rgb(c) for c in ramp]
    ACCENT_RGB[:] = [rgb(c) for c in accent]


def piece(name):
    """A copy of a hand-drawn piece from props.py, in grey levels ready for `tint`."""
    return prop(name)


def tint(image, warm=False):
    """Maps a piece onto the active chapter palette, preserving accent lights."""
    out = image.copy()
    px = out.load()
    for y in range(out.height):
        for x in range(out.width):
            r, g, b, a = px[x, y]
            if not a:
                continue
            h, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
            lum = (0.299 * r + 0.587 * g + 0.114 * b) / 255
            if warm and s > .35 and v > .55 and (h < .17 or h > .96):
                color = ACCENT_RGB[min(len(ACCENT_RGB) - 1, round(lum * (len(ACCENT_RGB) - 1) * 1.15))]
            else:
                color = RAMP_RGB[min(len(RAMP_RGB) - 1, round(lum ** .85 * (len(RAMP_RGB) - 1)))]
            px[x, y] = color + (a,)
    return out


class Room:
    def __init__(self, width, outdoor=False, *, transparent=False):
        self.width = width
        self.image = Image.new('RGBA', (width, HEIGHT), (0, 0, 0, 0) if transparent else RAMP_RGB[0] + (255,))
        self.draw = ImageDraw.Draw(self.image)
        self.outdoor = outdoor
        self.foregrounds = []

    @contextmanager
    def foreground(self, motion):
        """Paint the prop once and keep its silhouette for the hiding frames."""
        front = Room(self.width, transparent=True)
        yield front
        self.image.alpha_composite(front.image)
        self.foregrounds.append((motion, front.image))

    def stamp(self, name, x, bottom=FLOOR, flip=False, warm=False, center=False):
        """Places a piece with its base on row [bottom]; x is its left edge or centre."""
        image = tint(piece(name), warm=warm)
        if flip:
            image = image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        left = x - image.width // 2 if center else x
        self.image.alpha_composite(image, (left, bottom - image.height))

    def tone(self, i):
        return RAMP_RGB[i] + (255,)


def interior(width, paper='stripes', tone=4):
    """Upper floor, papered wall, wainscot, boards and the cut foundation."""
    room = Room(width)
    d = room.draw
    # Floor above: joists seen in section.
    d.rectangle((0, 0, width, WALL_TOP - 1), fill=room.tone(1))
    for x in range(8, width, 24):
        d.rectangle((x, 14, x + 9, WALL_TOP - 7), fill=room.tone(2))
    d.rectangle((0, WALL_TOP - 6, width, WALL_TOP - 4), fill=room.tone(3))
    d.rectangle((0, WALL_TOP - 3, width, WALL_TOP - 1), fill=room.tone(6))
    # Wallpaper.
    d.rectangle((0, WALL_TOP, width, FLOOR - 1), fill=room.tone(tone))
    if paper == 'stripes':
        for x in range(0, width, 12):
            d.rectangle((x, WALL_TOP, x + 3, 83), fill=room.tone(tone + 1))
    elif paper == 'damask':
        for y in range(WALL_TOP + 6, 82, 12):
            for x in range((y // 12 % 2) * 8, width, 16):
                d.polygon([(x, y - 3), (x + 3, y), (x, y + 3), (x - 3, y)], fill=room.tone(tone + 1))
    elif paper == 'tiles':
        for y in range(WALL_TOP, FLOOR, 8):
            d.line((0, y, width, y), fill=room.tone(tone + 1))
        for y in range(WALL_TOP, FLOOR, 8):
            for x in range((y // 8 % 2) * 4, width, 8):
                d.line((x, y, x, y + 7), fill=room.tone(tone + 1))
    elif paper == 'planks':
        for x in range(0, width, 10):
            d.line((x, WALL_TOP, x, FLOOR), fill=room.tone(tone - 1))
    elif paper == 'brick':
        for y in range(WALL_TOP, FLOOR, 6):
            d.line((0, y, width, y), fill=room.tone(tone - 1))
            for x in range((y // 6 % 2) * 8, width, 16):
                d.line((x, y, x, y + 5), fill=room.tone(tone - 1))
    # Shadow under the cornice.
    d.rectangle((0, WALL_TOP, width, WALL_TOP + 2), fill=room.tone(max(0, tone - 2)))
    if paper not in ('tiles', 'brick'):
        # Wainscot and rail.
        d.rectangle((0, 84, width, FLOOR - 1), fill=room.tone(tone - 1))
        d.rectangle((0, 84, width, 85), fill=room.tone(tone + 2))
        for x in range(6, width, 28):
            d.rectangle((x, 90, x + 19, FLOOR - 6), outline=room.tone(tone - 2))
    d.rectangle((0, FLOOR - 3, width, FLOOR - 1), fill=room.tone(tone - 2))
    # Boards and the cut floor.
    d.rectangle((0, FLOOR, width, FLOOR + 7), fill=room.tone(5))
    for x in range(0, width, 21):
        d.line((x, FLOOR + 1, x, FLOOR + 6), fill=room.tone(4))
    d.line((0, FLOOR, width, FLOOR), fill=room.tone(7))
    d.rectangle((0, FLOOR + 8, width, FLOOR + 10), fill=room.tone(2))
    d.rectangle((0, FLOOR + 11, width, HEIGHT), fill=room.tone(1))
    for x in range(-4, width, 16):
        for y in range(FLOOR + 14, HEIGHT, 8):
            d.rectangle((x + (y // 8 % 2) * 8, y, x + (y // 8 % 2) * 8 + 13, y + 5), fill=room.tone(2))
    # The cut side walls.
    for x0 in (0, width - 6):
        d.rectangle((x0, 0, x0 + 5, HEIGHT), fill=room.tone(2))
        d.line((x0 + (5 if x0 == 0 else 0), WALL_TOP, x0 + (5 if x0 == 0 else 0), FLOOR + 10), fill=room.tone(0))
    return room
