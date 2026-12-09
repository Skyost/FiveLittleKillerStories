"""Hand-drawn furniture, fittings and scenery placed in the side-view rooms.

Every piece is drawn in grey levels and recoloured afterwards by `tiles.tint`,
which keeps only the brightness of each pixel and maps it onto the chapter
palette. A grey drawn with `tone(n)` lands exactly on step n of the twelve-step
ramp, so the pieces are drawn with the same tone numbers as the walls.

Warm light (bulbs, flames, lit glass) is drawn with `glow(n)`. Stamped with
`warm=True`, it becomes the chapter's accent colour; otherwise it reads as a
plain grey like everything else.

Rooms anchor each piece by its base. Keep doors, objects and hiding places
aligned with their hand-written positions when changing a silhouette.
"""
import math
import random

from PIL import Image, ImageDraw


def tone(level):
    """The grey that `tiles.tint` maps onto ramp step [level] (0 to 11)."""
    level = max(0, min(11, level))
    value = round(255 * (level / 11) ** (1 / .85))
    return (value, value, value, 255)


# Saturated warm colours, from embers to the hot core of a flame.
_GLOW = [(120, 50, 20), (170, 70, 24), (225, 120, 36), (255, 190, 70), (255, 238, 160)]


def glow(level):
    """A warm colour that becomes accent step [level] (0 to 4) when stamped warm."""
    return _GLOW[max(0, min(4, level))] + (255,)


class Sprite:
    """A transparent canvas with pixel-art helpers; coordinates are inclusive."""

    def __init__(self, width, height):
        self.image = Image.new('RGBA', (width, height), (0, 0, 0, 0))
        self.draw = ImageDraw.Draw(self.image)
        self.w = width
        self.h = height

    @staticmethod
    def _c(colour):
        return tone(colour) if isinstance(colour, int) else colour

    def px(self, x, y, colour):
        if 0 <= x < self.w and 0 <= y < self.h:
            self.image.putpixel((x, y), self._c(colour))

    def rect(self, x0, y0, x1, y1, colour):
        if x1 >= x0 and y1 >= y0:
            self.draw.rectangle((x0, y0, x1, y1), fill=self._c(colour))

    def frame(self, x0, y0, x1, y1, colour):
        self.draw.rectangle((x0, y0, x1, y1), outline=self._c(colour))

    def hline(self, x0, x1, y, colour):
        self.rect(min(x0, x1), y, max(x0, x1), y, colour)

    def vline(self, x, y0, y1, colour):
        self.rect(x, min(y0, y1), x, max(y0, y1), colour)

    def line(self, x0, y0, x1, y1, colour):
        self.draw.line((x0, y0, x1, y1), fill=self._c(colour))

    def poly(self, points, colour):
        self.draw.polygon(points, fill=self._c(colour))

    def oval(self, x0, y0, x1, y1, colour, outline=None):
        self.draw.ellipse((x0, y0, x1, y1), fill=self._c(colour),
                          outline=None if outline is None else self._c(outline))

    def block(self, x0, y0, x1, y1, base, outline=1, light=2, shade=1):
        """An outlined box lit from the top left."""
        self.rect(x0, y0, x1, y1, outline)
        self.rect(x0 + 1, y0 + 1, x1 - 1, y1 - 1, base)
        self.hline(x0 + 1, x1 - 1, y0 + 1, base + light)
        self.vline(x0 + 1, y0 + 1, y1 - 1, base + light - 1 if light > 1 else base + light)
        self.hline(x0 + 1, x1 - 1, y1 - 1, base - shade)
        self.vline(x1 - 1, y0 + 2, y1 - 1, base - shade)

    def panel(self, x0, y0, x1, y1, base):
        """A sunken panel: shadow on the top left, light on the bottom right."""
        self.rect(x0, y0, x1, y1, base)
        self.hline(x0, x1, y0, base - 2)
        self.vline(x0, y0, y1, base - 2)
        self.hline(x0 + 1, x1, y1, base + 1)
        self.vline(x1, y0 + 1, y1, base + 1)

    def knob(self, x, y, colour=9):
        self.px(x, y, colour)
        self.px(x, y + 1, 2)

    def mirror(self):
        self.image = self.image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        self.draw = ImageDraw.Draw(self.image)
        return self


def _grain(s, x0, y0, x1, y1, colour, step=3, seed=0):
    """Broken vertical wood grain."""
    rnd = random.Random(seed)
    for x in range(x0, x1 + 1, step):
        y = y0 + rnd.randrange(0, 3)
        while y <= y1:
            run = rnd.randrange(3, 9)
            s.vline(x, y, min(y1, y + run - 1), colour)
            y += run + rnd.randrange(2, 5)


# ---------------------------------------------------------------- doors

def _door_frame(s, base=6):
    """Jambs and lintel around a door that fills the whole sprite."""
    s.rect(0, 0, s.w - 1, s.h - 1, 1)
    s.rect(1, 1, s.w - 2, s.h - 1, base)
    s.hline(1, s.w - 2, 1, base + 2)
    s.vline(1, 1, s.h - 1, base + 1)
    s.vline(s.w - 2, 2, s.h - 1, base - 1)
    # Threshold.
    s.hline(0, s.w - 1, s.h - 1, base - 2)


def door():
    """Heavy plank door with iron straps and a ring knocker."""
    s = Sprite(32, 48)
    _door_frame(s, 6)
    s.rect(4, 4, 27, 47, 1)
    s.rect(5, 5, 26, 47, 3)
    for x in (10, 16, 21):
        s.vline(x, 5, 47, 2)
    _grain(s, 6, 6, 26, 46, 4, step=5, seed=3)
    s.hline(5, 26, 5, 4)
    for y in (13, 35):
        s.rect(5, y, 22, y + 2, 1)
        s.hline(6, 22, y, 7)
        s.hline(6, 21, y + 1, 5)
        for x in (8, 14, 20):
            s.px(x, y + 1, 9)
    # Ring knocker and keyhole.
    s.oval(20, 23, 25, 28, 0, outline=8)
    s.px(22, 23, 10)
    s.rect(22, 21, 23, 22, 7)
    s.vline(23, 30, 31, 0)
    return s.image


def door_glass():
    """Double door with leaded glass panes over carved panels."""
    s = Sprite(32, 48)
    _door_frame(s, 7)
    s.rect(4, 4, 27, 47, 1)
    for x0 in (5, 16):
        s.rect(x0, 5, x0 + 10, 47, 4)
        s.vline(x0, 5, 47, 5)
        # Glass: four tall lights with a pointed top.
        s.rect(x0 + 2, 9, x0 + 8, 27, 1)
        for gx in (x0 + 3, x0 + 6):
            s.rect(gx, 11, gx + 1, 26, 3)
            s.px(gx, 10, 2)
            s.px(gx + 1, 10, 2)
            s.px(gx, 11, 5)
            s.px(gx, 12, 4)
        s.hline(x0 + 3, x0 + 7, 18, 1)
        s.px(x0 + 2, 8, 1)
        s.px(x0 + 8, 8, 1)
        s.hline(x0 + 3, x0 + 7, 7, 1)
        # Lower panel.
        s.panel(x0 + 2, 31, x0 + 8, 44, 4)
        s.rect(x0 + 4, 34, x0 + 6, 41, 5)
    s.vline(15, 5, 47, 1)
    s.px(14, 29, 9)
    s.px(17, 29, 9)
    s.px(14, 30, 6)
    s.px(17, 30, 6)
    return s.image


def door_red():
    """Painted plank door with two straps; the darkest of the three heavy doors."""
    s = Sprite(32, 48)
    _door_frame(s, 5)
    s.rect(4, 4, 27, 47, 1)
    s.rect(5, 5, 26, 47, 2)
    for x in range(8, 27, 4):
        s.vline(x, 5, 47, 1)
        s.vline(x - 1, 6, 47, 3)
    s.hline(5, 26, 5, 3)
    for y in (12, 36):
        s.rect(5, y, 21, y + 2, 1)
        s.hline(6, 21, y, 6)
        s.hline(6, 20, y + 1, 4)
        s.px(21, y + 1, 7)
    s.oval(20, 22, 24, 26, 1, outline=7)
    s.px(22, 25, 9)
    s.vline(23, 29, 30, 0)
    return s.image


def _flat_door(base):
    s = Sprite(24, 44)
    s.rect(0, 0, 23, 43, 1)
    s.rect(1, 1, 22, 43, base + 1)
    s.hline(1, 22, 1, base + 3)
    s.vline(1, 1, 43, base + 2)
    s.vline(22, 2, 43, base - 1)
    s.rect(3, 3, 20, 43, 1)
    s.rect(4, 4, 19, 43, base)
    s.vline(4, 4, 43, base + 1)
    s.hline(4, 19, 4, base + 1)
    s.vline(19, 5, 43, base - 1)
    # Two raised panels.
    for y0, y1 in ((7, 20), (25, 40)):
        s.rect(6, y0, 17, y1, base - 1)
        s.rect(7, y0 + 1, 16, y1 - 1, base)
        s.hline(7, 16, y0 + 1, base + 1)
        s.vline(7, y0 + 1, y1 - 1, base + 1)
    # Lever handle and escutcheon.
    s.rect(16, 22, 17, 23, base + 4)
    s.hline(13, 16, 22, base + 4)
    s.hline(13, 16, 23, base - 2)
    s.px(17, 25, 0)
    return s.image


def door_plain():
    """Painted panel door, as found in flats and offices."""
    return _flat_door(6)


def door_grey():
    """The same panel door painted pale."""
    return _flat_door(8)


# ---------------------------------------------------------------- bedroom and office

def wardrobe():
    """Pale double wardrobe beside a dark recess, as in a hotel room."""
    s = Sprite(48, 48)
    # Recess on the right.
    s.rect(32, 0, 47, 47, 2)
    s.hline(32, 47, 0, 3)
    s.vline(47, 0, 47, 1)
    for y in range(4, 47, 6):
        s.hline(33, 46, y, 1)
    # Body.
    s.rect(0, 0, 32, 47, 1)
    s.rect(1, 1, 31, 46, 9)
    s.hline(1, 31, 1, 10)
    s.hline(1, 31, 2, 7)
    s.rect(2, 4, 15, 38, 9)
    s.rect(17, 4, 30, 38, 9)
    s.vline(16, 3, 39, 6)
    for x0 in (2, 17):
        s.frame(x0 + 1, 6, x0 + 12, 36, 8)
        s.vline(x0 + 12, 7, 36, 10)
    s.rect(13, 20, 14, 22, 4)
    s.rect(18, 20, 19, 22, 4)
    # Drawer and plinth.
    s.hline(1, 31, 39, 6)
    s.rect(2, 40, 30, 44, 8)
    s.hline(13, 19, 42, 4)
    s.hline(1, 31, 45, 6)
    s.vline(31, 3, 46, 7)
    s.rect(2, 46, 4, 47, 2)
    s.rect(28, 46, 30, 47, 2)
    return s.image


def wardrobe_wood():
    """Tall wooden wardrobe topped with hat boxes, beside a narrow cabinet."""
    s = Sprite(48, 60)
    # Things stored on top.
    s.block(1, 3, 9, 11, 6)
    s.hline(2, 8, 6, 4)
    s.rect(11, 6, 21, 11, 1)
    s.rect(12, 7, 20, 10, 4)
    s.hline(12, 20, 7, 6)
    s.oval(13, 4, 19, 8, 1)
    s.oval(14, 5, 18, 7, 7)
    s.block(22, 2, 29, 11, 5)
    s.hline(23, 28, 5, 8)
    s.oval(36, 5, 46, 12, 1)
    s.oval(37, 6, 45, 11, 5)
    s.rect(38, 4, 44, 8, 1)
    s.rect(39, 5, 43, 8, 3)
    s.hline(39, 43, 5, 5)
    # Body.
    s.rect(0, 12, 35, 59, 1)
    s.rect(1, 13, 34, 58, 5)
    s.hline(1, 34, 13, 8)
    s.hline(1, 34, 14, 7)
    s.hline(1, 34, 15, 3)
    for x0 in (2, 18):
        s.rect(x0, 17, x0 + 15, 48, 4)
        s.vline(x0, 17, 48, 6)
        s.hline(x0, x0 + 15, 17, 6)
        s.panel(x0 + 2, 19, x0 + 13, 31, 4)
        s.panel(x0 + 2, 34, x0 + 13, 46, 4)
        _grain(s, x0 + 4, 21, x0 + 12, 30, 5, step=4, seed=x0)
    s.vline(17, 17, 48, 2)
    s.rect(15, 31, 16, 33, 9)
    s.rect(19, 31, 20, 33, 9)
    s.rect(2, 50, 33, 55, 4)
    s.hline(2, 33, 50, 6)
    s.rect(15, 52, 20, 53, 8)
    s.hline(1, 34, 56, 3)
    s.rect(1, 57, 4, 59, 2)
    s.rect(31, 57, 34, 59, 2)
    # Narrow cabinet with a small framed print.
    s.rect(36, 13, 47, 59, 1)
    s.rect(37, 14, 46, 58, 3)
    s.hline(37, 46, 14, 5)
    s.rect(39, 22, 44, 29, 1)
    s.rect(40, 23, 43, 28, 6)
    s.px(41, 25, 8)
    s.px(42, 26, 4)
    s.hline(38, 45, 40, 2)
    s.px(44, 44, 8)
    return s.image


def bookcase_tall():
    """Glazed bookcase over a closed cupboard."""
    s = Sprite(48, 96)
    s.rect(0, 0, 47, 95, 1)
    s.rect(1, 1, 46, 94, 7)
    s.hline(1, 46, 1, 9)
    s.vline(1, 1, 94, 8)
    s.vline(46, 2, 94, 5)
    rnd = random.Random(7)
    shelves = (4, 18, 32, 46)
    s.rect(4, 4, 43, 46, 1)
    for i, top in enumerate(shelves[:-1]):
        bottom = shelves[i + 1] - 1
        s.rect(4, top, 43, bottom, 2)
        x = 5
        gap = rnd.randrange(10, 30)
        while x < 43:
            if gap <= x < gap + 7 and x < 36:
                # A short stack lying flat, an ornament on it.
                for k in range(3):
                    shade = (6, 4, 5)[k]
                    s.rect(x, bottom - 1 - k * 2, x + 5, bottom - k * 2, shade)
                    s.hline(x, x + 5, bottom - 1 - k * 2, shade + 1)
                s.rect(x + 2, bottom - 8, x + 3, bottom - 6, 8)
                x += 7
                continue
            w = rnd.choice((2, 2, 2, 3))
            if x + w > 43:
                break
            h = rnd.randrange(8, 12)
            shade = rnd.choice((3, 4, 4, 5, 5, 6, 7))
            s.rect(x, bottom - h + 1, x + w - 1, bottom, shade)
            s.vline(x, bottom - h + 1, bottom, shade + 1)
            s.hline(x, x + w - 1, bottom - h + 3, shade - 2)
            if h > 9:
                s.hline(x, x + w - 1, bottom - 2, shade - 2)
            x += w
        s.hline(4, 43, bottom + 1, 8)
        s.hline(4, 43, bottom, 1)
    # Glazing bars and one soft glint on the glass.
    s.frame(3, 3, 44, 46, 6)
    s.vline(23, 3, 46, 6)
    s.vline(24, 3, 46, 4)
    s.px(6, 7, 9)
    s.px(7, 6, 9)
    s.px(27, 7, 8)
    s.rect(21, 23, 21, 25, 10)
    s.rect(26, 23, 26, 25, 10)
    # Cornice between the halves.
    s.rect(1, 47, 46, 50, 8)
    s.hline(1, 46, 47, 10)
    s.hline(1, 46, 50, 4)
    # Cupboard.
    for x0 in (3, 24):
        s.panel(x0, 53, x0 + 20, 89, 6)
        s.frame(x0 + 3, 56, x0 + 17, 86, 5)
        s.hline(x0 + 4, x0 + 17, 87, 7)
    s.rect(21, 70, 22, 72, 10)
    s.rect(25, 70, 26, 72, 10)
    s.rect(1, 91, 46, 94, 5)
    s.hline(1, 46, 91, 7)
    s.rect(0, 95, 47, 95, 1)
    return s.image


def shelf_low():
    """Low open bookcase; its top stays clear for whatever a room places there."""
    s = Sprite(32, 44)
    s.rect(0, 12, 31, 43, 1)
    s.rect(1, 13, 30, 42, 4)
    s.hline(0, 31, 12, 1)
    s.rect(0, 12, 31, 14, 6)
    s.hline(0, 31, 12, 8)
    s.hline(0, 31, 14, 3)
    s.rect(3, 16, 28, 40, 1)
    rnd = random.Random(11)
    for top, bottom in ((16, 23), (25, 32), (34, 40)):
        x = 4
        while x < 27:
            if rnd.random() < .2:
                x += 2
                continue
            w = rnd.choice((2, 2, 3))
            h = rnd.randrange(4, bottom - top + 1)
            shade = rnd.choice((3, 4, 5, 6, 7))
            s.rect(x, bottom - h + 1, min(27, x + w - 1), bottom, shade)
            s.vline(x, bottom - h + 1, bottom, shade + 2)
            x += w
        s.hline(3, 28, bottom + 1, 5)
    s.vline(1, 13, 42, 6)
    s.vline(30, 13, 42, 3)
    s.rect(1, 42, 30, 43, 2)
    return s.image


def desk():
    """Steel filing cabinet beside a writing desk with a blotter and an inkwell."""
    s = Sprite(64, 32)
    # Filing cabinet.
    s.rect(0, 0, 13, 31, 1)
    s.rect(1, 1, 12, 30, 8)
    s.hline(1, 12, 1, 10)
    s.vline(12, 2, 30, 6)
    for y0 in (3, 17):
        s.panel(2, y0, 11, y0 + 11, 8)
        s.rect(4, y0 + 3, 9, y0 + 4, 6)
        s.hline(4, 9, y0 + 3, 10)
        s.rect(5, y0 + 7, 8, y0 + 8, 3)
        s.hline(5, 8, y0 + 7, 9)
    # Desk top and pedestals.
    s.rect(14, 15, 63, 18, 1)
    s.hline(15, 62, 15, 9)
    s.rect(15, 16, 62, 17, 7)
    for x0 in (15, 49):
        s.rect(x0, 19, x0 + 14, 31, 1)
        s.rect(x0 + 1, 19, x0 + 13, 30, 6)
        s.vline(x0 + 1, 19, 30, 7)
        for y0 in (20, 25):
            s.panel(x0 + 2, y0, x0 + 12, y0 + 3, 6)
            s.hline(x0 + 6, x0 + 8, y0 + 2, 9)
    s.rect(30, 19, 48, 20, 3)
    s.hline(30, 48, 21, 2)
    # The top stays clear for the clues each room lays on it: a blotter and an inkwell.
    s.rect(24, 13, 44, 14, 1)
    s.hline(25, 43, 13, 4)
    s.hline(26, 42, 14, 3)
    s.rect(54, 11, 58, 14, 1)
    s.rect(55, 12, 57, 13, 3)
    s.px(55, 12, 6)
    s.line(57, 11, 60, 7, 8)
    return s.image


def chair():
    """Bentwood chair in three-quarter view, its back on the left."""
    s = Sprite(21, 29)
    # Back: two posts, a curved top rail and a slatted splat.
    s.rect(0, 0, 9, 16, 1)
    s.rect(1, 1, 8, 15, 2)
    s.hline(1, 8, 1, 7)
    s.hline(1, 8, 2, 5)
    s.vline(1, 1, 15, 6)
    s.vline(8, 2, 15, 4)
    for x in (3, 5):
        s.vline(x, 4, 14, 5)
        s.vline(x + 1, 4, 14, 3)
    s.hline(2, 7, 9, 4)
    # Seat with a cushion.
    s.rect(1, 14, 20, 19, 1)
    s.rect(2, 15, 19, 18, 5)
    s.hline(2, 19, 15, 8)
    s.hline(3, 18, 16, 6)
    s.hline(2, 19, 18, 3)
    # Legs and stretcher.
    for x in (2, 17):
        s.rect(x, 19, x + 2, 28, 1)
        s.vline(x + 1, 19, 27, 5)
    s.rect(7, 20, 9, 26, 1)
    s.vline(8, 20, 26, 3)
    s.rect(3, 24, 17, 25, 1)
    s.hline(4, 16, 24, 4)
    return s.image


def chair_r():
    """The chair facing the other way."""
    s = Sprite(21, 29)
    s.image = chair()
    return s.mirror().image


def armchair():
    """Wing armchair seen from the front."""
    s = Sprite(32, 32)
    # Wings and back.
    s.oval(3, 0, 28, 14, 1)
    s.rect(3, 6, 28, 26, 1)
    s.oval(4, 1, 27, 13, 5)
    s.rect(4, 6, 27, 25, 5)
    s.hline(9, 22, 1, 7)
    for x in (10, 16, 21):
        s.vline(x, 4, 16, 4)
        s.px(x, 4, 7)
    # Arms rolled outwards.
    for x0 in (0, 24):
        s.rect(x0, 13, x0 + 7, 27, 1)
        s.rect(x0 + 1, 14, x0 + 6, 26, 5)
        s.oval(x0, 12, x0 + 7, 18, 1)
        s.oval(x0 + 1, 13, x0 + 6, 17, 6)
        s.px(x0 + 3, 15, 8)
        s.vline(x0 + 6 if x0 == 0 else x0 + 1, 18, 26, 3)
    # Seat cushion.
    s.rect(7, 18, 24, 22, 1)
    s.rect(8, 18, 23, 21, 6)
    s.hline(8, 23, 18, 8)
    s.rect(7, 23, 24, 27, 4)
    s.hline(7, 24, 23, 3)
    # Skirt with fringe, then feet.
    s.rect(1, 27, 30, 28, 1)
    s.hline(2, 29, 27, 3)
    for x in range(2, 30, 2):
        s.px(x, 29, 3)
    s.rect(3, 29, 5, 31, 1)
    s.rect(26, 29, 28, 31, 1)
    s.px(4, 30, 4)
    s.px(27, 30, 4)
    return s.image


def bed_single():
    """Iron single bed with a quilt, the head on the right."""
    s = Sprite(67, 38)
    # Head rail with brass knobs.
    s.rect(62, 3, 64, s.h - 1, 1)
    s.vline(63, 4, s.h - 1, 7)
    s.oval(61, 0, 65, 4, 1)
    s.oval(62, 1, 64, 3, 9)
    for y in (8, 13, 18):
        s.hline(57, 62, y, 1)
    s.rect(57, 6, 58, 21, 1)
    s.vline(57, 7, 21, 6)
    # Foot rail.
    s.rect(0, 13, 2, s.h - 1, 1)
    s.vline(1, 14, s.h - 1, 7)
    s.oval(-1, 10, 3, 14, 1)
    s.px(1, 11, 9)
    s.px(1, 12, 8)
    # Mattress and quilt.
    s.rect(3, 18, 61, 25, 1)
    s.rect(3, 19, 61, 24, 8)
    s.rect(3, 15, 52, 23, 1)
    s.rect(4, 16, 51, 22, 7)
    s.hline(4, 51, 16, 9)
    rnd = random.Random(5)
    for x in range(6, 50, 6):
        for y in (18, 21):
            s.px(x + (y // 3) % 3, y, rnd.choice((5, 10)))
    for x in range(4, 52, 3):
        s.px(x, 23, 5)
    s.rect(4, 23, 51, 24, 6)
    for x in range(5, 51, 4):
        s.px(x, 25, 6)
    # Pillow, folded sheet.
    s.oval(48, 9, 60, 18, 1)
    s.oval(49, 10, 59, 17, 10)
    s.hline(51, 57, 11, 11)
    s.hline(51, 57, 16, 8)
    s.rect(46, 15, 52, 22, 10)
    s.vline(46, 15, 22, 11)
    # Frame rail and legs.
    s.rect(1, 25, 63, 27, 1)
    s.hline(2, 62, 26, 5)
    s.rect(3, 28, 4, s.h - 1, 1)
    s.rect(58, 28, 59, s.h - 1, 1)
    return s.image


# ---------------------------------------------------------------- bathroom and kitchen

def tub():
    """Claw-foot bath under a ringed shower curtain."""
    s = Sprite(48, 64)
    # Rail and rings.
    s.rect(2, 0, 45, 2, 1)
    s.hline(3, 44, 1, 8)
    for x in range(5, 44, 5):
        s.px(x, 3, 9)
    # Curtain, pleated, its hem lifted unevenly.
    rnd = random.Random(21)
    hem = []
    for x in range(3, 45):
        hem.append(33 + round(2.5 * math.sin(x * .55)) + rnd.randrange(0, 2))
    for i, x in enumerate(range(3, 45)):
        bottom = hem[i]
        fold = (x - 3) % 5
        shade = (6, 7, 7, 6, 4)[fold]
        s.vline(x, 3, bottom, shade)
        s.px(x, bottom + 1, 1)
    s.vline(3, 3, hem[0], 1)
    s.vline(44, 3, hem[-1], 1)
    s.hline(3, 44, 3, 1)
    s.hline(3, 44, 4, 8)
    # Bath.
    s.rect(1, 38, 46, 40, 1)
    s.hline(2, 45, 38, 10)
    s.hline(2, 45, 39, 11)
    s.poly([(2, 41), (45, 41), (43, 53), (40, 56), (7, 56), (4, 53)], 1)
    s.poly([(3, 41), (44, 41), (42, 52), (39, 55), (8, 55), (5, 52)], 9)
    s.hline(4, 43, 41, 7)
    s.poly([(30, 43), (43, 43), (41, 52), (38, 55), (30, 55)], 8)
    s.line(6, 44, 9, 52, 10)
    s.line(7, 44, 10, 52, 11)
    # Claw feet.
    for x in (7, 37):
        s.rect(x, 56, x + 3, 60, 1)
        s.rect(x + 1, 56, x + 2, 59, 6)
        s.rect(x - 1, 61, x + 4, 63, 1)
        s.hline(x, x + 3, 61, 6)
        s.px(x - 1, 62, 4)
        s.px(x + 4, 62, 4)
    # Taps.
    s.rect(41, 35, 44, 37, 1)
    s.px(42, 36, 9)
    return s.image


def mirror():
    """Arched mirror in a moulded frame."""
    s = Sprite(26, 28)
    s.oval(0, 0, 25, 20, 1)
    s.rect(0, 10, 25, 27, 1)
    s.oval(1, 1, 24, 19, 7)
    s.rect(1, 10, 24, 26, 7)
    s.hline(1, 24, 26, 5)
    s.vline(24, 10, 26, 5)
    s.oval(3, 3, 22, 17, 2)
    s.rect(3, 10, 22, 24, 2)
    s.oval(4, 4, 21, 16, 8)
    s.rect(4, 10, 21, 23, 8)
    # Reflections: two diagonal streaks.
    for i in range(16):
        s.px(6 + i, 21 - i, 11)
        s.px(7 + i, 21 - i, 10)
    for i in range(9):
        s.px(13 + i, 22 - i, 10)
    s.rect(4, 20, 21, 23, 6)
    s.hline(4, 21, 20, 7)
    s.px(12, 0, 9)
    s.px(12, 1, 10)
    return s.image


def sink():
    """Wall basin with two taps and a trap underneath."""
    s = Sprite(22, 20)
    # Taps.
    for x in (5, 15):
        s.rect(x, 0, x + 1, 3, 1)
        s.px(x, 1, 9)
        s.rect(x - 1, 0, x + 2, 0, 1)
        s.hline(x - 1, x + 2, 0, 8)
    s.rect(9, 1, 12, 3, 1)
    s.hline(10, 12, 2, 8)
    # Basin.
    s.rect(0, 4, 21, 8, 1)
    s.hline(1, 20, 5, 11)
    s.rect(1, 6, 20, 7, 9)
    s.poly([(2, 9), (19, 9), (16, 12), (5, 12)], 1)
    s.poly([(3, 9), (18, 9), (16, 11), (5, 11)], 8)
    # Trap and pipe to the wall.
    s.rect(9, 12, 12, 15, 1)
    s.vline(10, 12, 15, 6)
    s.rect(9, 16, 16, 18, 1)
    s.hline(10, 16, 17, 5)
    s.rect(16, 15, 19, 19, 1)
    s.px(17, 17, 6)
    return s.image


def toilet():
    """High-tank toilet seen from the front, with its chain and flush pipe."""
    s = Sprite(19, 48)
    # Cistern on its brackets.
    s.rect(3, 0, 17, 10, 1)
    s.rect(4, 1, 16, 9, 7)
    s.hline(4, 16, 1, 9)
    s.hline(4, 16, 2, 8)
    s.hline(4, 16, 9, 5)
    s.hline(3, 17, 4, 1)
    s.px(16, 6, 4)
    s.rect(4, 11, 5, 13, 1)
    s.rect(15, 11, 16, 13, 1)
    # Pull chain and handle on the left.
    s.hline(1, 3, 6, 1)
    for y in range(7, 26, 2):
        s.px(1, y, 7)
    s.rect(0, 26, 2, 29, 1)
    s.vline(1, 27, 28, 9)
    # Flush pipe down the middle.
    s.rect(9, 11, 11, 30, 1)
    s.vline(10, 11, 30, 8)
    # Raised lid against the pipe, then the seat ring and bowl.
    s.oval(4, 22, 16, 33, 1)
    s.oval(5, 23, 15, 32, 6)
    s.oval(7, 25, 13, 30, 5)
    s.vline(9, 23, 30, 1)
    s.vline(10, 23, 30, 8)
    s.vline(11, 23, 30, 1)
    s.rect(3, 32, 17, 35, 1)
    s.hline(4, 16, 33, 10)
    s.hline(4, 16, 34, 7)
    s.poly([(4, 36), (16, 36), (14, 41), (12, 43), (12, 47), (7, 47), (7, 43), (5, 41)], 1)
    s.poly([(5, 36), (15, 36), (13, 40), (11, 42), (11, 46), (8, 46), (8, 42), (6, 40)], 9)
    s.vline(6, 36, 39, 11)
    s.vline(13, 36, 39, 7)
    s.vline(10, 42, 46, 7)
    s.hline(6, 13, 47, 1)
    return s.image


def stove():
    """Small enamelled range with an oven door and two rings."""
    s = Sprite(32, 23)
    s.rect(0, 2, 31, 22, 1)
    s.rect(1, 3, 30, 21, 6)
    s.hline(1, 30, 3, 9)
    s.rect(0, 2, 31, 5, 1)
    s.rect(1, 3, 30, 4, 4)
    s.hline(1, 30, 3, 7)
    # Rings and a kettle.
    s.hline(4, 11, 2, 2)
    s.hline(20, 27, 2, 2)
    s.rect(6, 0, 10, 1, 1)
    s.hline(7, 9, 0, 8)
    s.px(11, 0, 6)
    # Knobs.
    for x in range(4, 28, 6):
        s.rect(x, 7, x + 1, 8, 1)
        s.px(x, 7, 9)
    # Oven door with a window.
    s.rect(3, 10, 28, 19, 1)
    s.rect(4, 11, 27, 18, 7)
    s.hline(4, 27, 11, 9)
    s.rect(8, 13, 23, 16, 1)
    s.rect(9, 14, 22, 15, 3)
    s.hline(9, 22, 14, glow(1))
    s.rect(6, 12, 25, 12, 4)
    s.hline(7, 24, 12, 10)
    s.rect(1, 21, 30, 22, 2)
    return s.image


def sideboard():
    """Long low sideboard: two banks of drawers and a cupboard."""
    s = Sprite(96, 20)
    s.rect(0, 0, 95, 17, 1)
    s.rect(0, 0, 95, 2, 1)
    s.hline(1, 94, 0, 9)
    s.hline(1, 94, 1, 7)
    s.rect(1, 3, 94, 16, 5)
    for x0, x1 in ((2, 36), (38, 72)):
        for y0 in (4, 10):
            s.panel(x0, y0, x1, y0 + 4, 5)
            mid = (x0 + x1) // 2
            s.rect(mid - 3, y0 + 2, mid + 3, y0 + 2, 9)
            s.hline(mid - 3, mid + 3, y0 + 3, 2)
    s.panel(74, 4, 93, 15, 5)
    s.frame(76, 6, 91, 13, 4)
    s.rect(82, 9, 83, 10, 9)
    s.vline(37, 3, 16, 2)
    s.vline(73, 3, 16, 2)
    s.hline(1, 94, 16, 3)
    for x in (1, 36, 73, 93):
        s.rect(x, 17, x + 2, 19, 1)
    return s.image


def dining():
    """Dining table under a cloth, two chairs drawn up beside it."""
    s = Sprite(79, 26)

    def side_chair(post, facing):
        """A chair seen side on: back post at [post], seat reaching [facing] pixels."""
        seat_end = post + facing
        lo, hi = min(post, seat_end), max(post, seat_end)
        s.rect(post - 1, 0, post + 1, 25, 1)
        s.vline(post, 1, 24, 6)
        s.px(post, 0, 8)
        for y in (3, 7):
            s.hline(post, post + (2 if facing > 0 else -2), y, 1)
        s.rect(lo, 13, hi, 15, 1)
        s.hline(lo + 1, hi - 1, 13, 8)
        s.hline(lo + 1, hi - 1, 14, 5)
        s.rect(seat_end - 1, 16, seat_end + 1, 25, 1)
        s.vline(seat_end, 16, 24, 4)
        s.hline(lo + 1, hi - 1, 20, 1)

    side_chair(54, 11)
    side_chair(77, -11)
    # Table and cloth.
    s.rect(0, 8, 50, 10, 1)
    s.hline(1, 49, 8, 10)
    s.hline(1, 49, 9, 8)
    s.rect(1, 11, 49, 16, 1)
    s.rect(2, 11, 48, 15, 8)
    for x in range(4, 48, 5):
        s.vline(x, 11, 15, 7)
        s.px(x + 1, 15, 9)
    for x in range(2, 49, 2):
        s.px(x, 16, 7)
    for x in (4, 44):
        s.rect(x, 16, x + 2, 25, 1)
        s.vline(x + 1, 17, 24, 4)
    s.rect(6, 21, 44, 22, 1)
    s.hline(7, 43, 21, 3)
    # A runner down the middle of the cloth.
    s.hline(10, 40, 8, 9)
    return s.image


# ---------------------------------------------------------------- walls

def window_curtains():
    """Sash window with heavy curtains tied back on a pole."""
    s = Sprite(64, 42)
    # Window.
    s.rect(14, 6, 49, 37, 1)
    s.rect(15, 7, 48, 36, 7)
    s.hline(15, 48, 7, 9)
    s.rect(17, 9, 46, 34, 1)
    for x0, y0 in ((18, 10), (32, 10), (18, 22), (32, 22)):
        s.rect(x0, y0, x0 + 13, y0 + 11, 2)
        s.line(x0 + 1, y0 + 6, x0 + 6, y0 + 1, 4)
        s.line(x0 + 3, y0 + 8, x0 + 10, y0 + 1, 3)
    s.vline(31, 10, 33, 6)
    s.hline(18, 45, 21, 6)
    s.rect(13, 36, 50, 38, 1)
    s.hline(14, 49, 36, 9)
    s.hline(14, 49, 37, 6)
    # Curtains: full at the pole, gathered at the tie, flaring to the floor-length hem.
    for side in (0, 1):
        for y in range(3, 42):
            if y < 26:
                width = 13 - round(6 * (y - 3) / 23)
            else:
                width = 7 + round(6 * (y - 26) / 15)
            if side == 0:
                x0, x1 = 1, 1 + width
            else:
                x0, x1 = 62 - width, 62
            s.hline(x0 - 1, x1 + 1, y, 1)
            for x in range(x0, x1 + 1):
                k = (x - x0) * 5 // max(1, x1 - x0 + 1)
                shade = (8, 7, 6, 7, 5)[k] if side == 0 else (5, 7, 6, 7, 8)[k]
                s.px(x, y, shade)
        tie_x0, tie_x1 = (1, 9) if side == 0 else (54, 62)
        s.rect(tie_x0, 25, tie_x1, 27, 1)
        s.hline(tie_x0 + 1, tie_x1 - 1, 26, 9)
    # Pole and finials, over the curtain heads.
    s.rect(0, 1, 63, 3, 1)
    s.hline(1, 62, 2, 8)
    s.oval(0, 0, 3, 4, 1)
    s.oval(60, 0, 63, 4, 1)
    s.px(1, 2, 10)
    s.px(62, 2, 10)
    for x in range(3, 61, 4):
        s.px(x, 4, 9)
    return s.image


def window_small():
    """Small four-pane window with a sill."""
    s = Sprite(32, 32)
    s.rect(1, 0, 30, 28, 1)
    s.rect(2, 1, 29, 27, 7)
    s.hline(2, 29, 1, 9)
    s.rect(4, 3, 27, 25, 1)
    for x0, y0 in ((5, 4), (17, 4), (5, 15), (17, 15)):
        s.rect(x0, y0, x0 + 9, y0 + 9, 2)
        s.line(x0 + 1, y0 + 5, x0 + 5, y0 + 1, 4)
        s.line(x0 + 2, y0 + 8, x0 + 8, y0 + 2, 3)
    s.vline(15, 4, 24, 6)
    s.vline(16, 4, 24, 5)
    s.hline(5, 26, 14, 6)
    s.rect(0, 27, 31, 30, 1)
    s.hline(1, 30, 28, 10)
    s.hline(1, 30, 29, 7)
    s.rect(3, 31, 28, 31, 1)
    return s.image


def shutters():
    """Closed louvred shutters filling a window recess."""
    s = Sprite(48, 48)
    s.rect(0, 0, 47, 47, 1)
    s.rect(1, 1, 46, 46, 3)
    s.hline(1, 46, 1, 5)
    for x0 in (3, 24):
        s.rect(x0, 3, x0 + 20, 44, 1)
        s.rect(x0 + 1, 4, x0 + 19, 43, 4)
        for y in range(6, 42, 3):
            s.hline(x0 + 2, x0 + 18, y, 6)
            s.hline(x0 + 2, x0 + 18, y + 1, 2)
        s.vline(x0 + 1, 4, 43, 5)
        s.vline(x0 + 19, 4, 43, 3)
        s.rect(x0 + 2, 23, x0 + 18, 24, 4)
        s.hline(x0 + 2, x0 + 18, 23, 6)
    s.rect(22, 21, 25, 26, 1)
    s.rect(23, 22, 24, 25, 8)
    return s.image


def corkboard():
    """Cork notice board in a thin frame."""
    s = Sprite(48, 32)
    s.rect(0, 0, 47, 31, 1)
    s.rect(1, 1, 46, 30, 7)
    s.hline(1, 46, 1, 9)
    s.vline(46, 2, 30, 5)
    s.hline(2, 46, 30, 5)
    s.rect(3, 3, 44, 28, 6)
    rnd = random.Random(4)
    for _ in range(120):
        s.px(rnd.randrange(3, 45), rnd.randrange(3, 29), rnd.choice((5, 7, 7, 8)))
    return s.image


def photo_mount(width, height):
    """Bevelled frame with a dark card backing for a photographic print."""
    s = Sprite(width, height)
    s.block(0, 0, width - 1, height - 1, 5)
    s.rect(2, 2, width - 3, height - 3, 2)
    s.frame(2, 2, width - 3, height - 3, 3)
    return s


def school_photo(complete=False):
    """The same two rows of children in Freddy’s print and Rose’s retouch."""
    s = photo_mount(32, 24)
    s.rect(3, 3, 28, 20, 9)
    s.rect(4, 4, 27, 18, 5)
    for i, (x, y) in enumerate(((9, 5), (16, 5), (23, 5), (8, 12), (15, 12), (22, 12))):
        if i == 5 and not complete:
            # The cut follows the head and the sailor collar, exposing the backing.
            s.rect(x - 1, y, x + 1, y + 3, 2)
            s.hline(x - 2, x + 2, y + 4, 2)
            s.px(x, y + 5, 2)
            s.vline(x + 2, y + 1, y + 3, 8)
            continue
        hair, face, coat = ((3, 8, 3), (6, 9, 2), (2, 8, 4),
                            (4, 9, 4), (2, 7, 3), (3, 9, 2))[i]
        s.hline(x - 1, x + 1, y, hair)
        s.rect(x - 2, y + 1, x + 1, y + 2, face)
        s.px(x - 2 if i % 2 else x + 1, y + 1, hair)
        s.px(x, y + 1, 5)
        s.hline(x - 1, x, y + 3, face)
        if i in (0, 3):
            s.px(x - 3, y + 2, hair)
            s.px(x + 2, y + 2, hair)
        s.poly([(x - 3, y + 6), (x - 2, y + 4), (x + 1, y + 4),
                (x + 2, y + 5), (x + 2, y + 6)], coat)
        s.px(x - 1, y + 4, 8)
        if i == 5:
            s.line(x - 2, y + 4, x, y + 6, 9)
            s.line(x, y + 6, x + 2, y + 4, 9)
    return s.image


def pinned_face(width, height, hairstyle, labelled=True):
    """Blanc's cut-out portraits. The smallest has a sailor collar and no label."""
    s = photo_mount(width, height)
    x, y = width // 2, 4
    s.rect(3, 3, width - 4, height - 4, 4)
    s.poly([(x - 5, y + 2), (x, y), (x + 5, y + 2), (x + 4, y + 8),
            (x + 2, y + 10), (x + 6, y + 12), (x + 6, y + 14),
            (x - 6, y + 14), (x - 5, y + 11), (x - 2, y + 10), (x - 4, y + 7)], 9)
    s.oval(x - 4, y + 1, x + 4, y + 10, 7)
    s.oval(x - 4, y, x + 4, y + 4, 2)
    if hairstyle == 'bob':
        s.vline(x - 4, y + 3, y + 8, 2)
        s.vline(x + 4, y + 3, y + 8, 2)
    else:
        s.line(x + 2, y + 1, x - 1, y + 4, 6)
    s.px(x - 2, y + 5, 2)
    s.px(x + 2, y + 5, 2)
    s.hline(x, x + 1, y + 8, 5)
    s.poly([(x - 5, y + 14), (x - 5, y + 12), (x - 2, y + 10),
            (x + 2, y + 10), (x + 5, y + 12), (x + 5, y + 14)], 2)
    if labelled:
        s.rect(4, height - 8, width - 5, height - 5, 8)
        s.hline(6, width // 2, height - 7, 4)
        s.hline(width // 2 + 2, width - 7, height - 6, 5)
    else:
        s.line(x - 3, y + 11, x, y + 14, 10)
        s.line(x, y + 14, x + 3, y + 11, 10)
    s.px(x, 3, 10)
    return s.image


def portrait():
    """An ancestor's portrait in a heavy carved frame."""
    s = Sprite(32, 48)
    s.rect(2, 2, 29, 45, 1)
    s.rect(3, 3, 28, 44, 8)
    s.hline(3, 28, 3, 10)
    s.vline(3, 3, 44, 9)
    s.vline(28, 4, 44, 6)
    s.hline(4, 28, 44, 6)
    # Carved crest and pendant.
    s.oval(11, 0, 20, 6, 1)
    s.oval(12, 1, 19, 5, 8)
    s.px(15, 2, 10)
    s.px(16, 3, 6)
    s.oval(12, 42, 19, 47, 1)
    s.oval(13, 43, 18, 46, 8)
    s.px(15, 44, 10)
    for x, y in ((0, 20), (29, 20)):
        s.oval(x, y, x + 2, y + 6, 1)
        s.vline(x + 1, y + 1, y + 5, 8)
    # Canvas.
    s.rect(5, 5, 26, 42, 1)
    s.rect(6, 6, 25, 41, 2)
    # The sitter: dark coat, pale face, a hand on a cane.
    s.poly([(8, 41), (9, 27), (13, 23), (19, 23), (23, 27), (24, 41)], 1)
    s.poly([(13, 24), (16, 29), (19, 24)], 7)
    s.vline(16, 26, 32, 1)
    s.oval(12, 11, 20, 21, 5)
    s.oval(12, 9, 20, 14, 1)
    s.rect(12, 12, 13, 17, 1)
    s.rect(19, 12, 20, 17, 1)
    s.px(14, 15, 1)
    s.px(18, 15, 1)
    s.hline(15, 17, 18, 3)
    s.vline(16, 15, 17, 6)
    s.px(14, 12, 6)
    s.rect(19, 33, 21, 35, 5)
    s.vline(20, 36, 41, 6)
    # Varnish catching the light.
    s.line(7, 10, 10, 7, 4)
    return s.image


def wall_clock():
    """Round wall clock with a heavy bezel."""
    s = Sprite(20, 20)
    s.oval(0, 0, 19, 19, 1)
    s.oval(1, 1, 18, 18, 7)
    s.oval(2, 2, 17, 17, 4)
    s.oval(3, 3, 16, 16, 10)
    for angle in range(0, 360, 30):
        r = math.radians(angle)
        x = round(9.5 + 5.6 * math.cos(r))
        y = round(9.5 + 5.6 * math.sin(r))
        s.px(x, y, 5 if angle % 90 else 2)
    s.line(9, 9, 9, 5, 1)
    s.line(10, 10, 13, 11, 1)
    s.px(9, 10, 1)
    s.px(10, 9, 1)
    s.px(4, 6, 11)
    s.px(5, 5, 11)
    return s.image


def clock():
    """Small round clock face."""
    s = Sprite(16, 16)
    s.oval(0, 0, 15, 15, 1)
    s.oval(1, 1, 14, 14, 6)
    s.oval(2, 2, 13, 13, 10)
    for x, y in ((7, 3), (12, 7), (7, 12), (3, 7)):
        s.px(x, y, 3)
    s.line(7, 7, 7, 4, 1)
    s.line(8, 8, 10, 9, 1)
    s.px(7, 8, 1)
    s.px(4, 4, 11)
    return s.image


# ---------------------------------------------------------------- lights

def floor_lamp():
    """Standard lamp: pleated shade, brass column, round foot."""
    s = Sprite(16, 44)
    s.poly([(4, 0), (11, 0), (14, 11), (1, 11)], 1)
    s.poly([(5, 1), (10, 1), (13, 10), (2, 10)], 7)
    for x in (5, 8, 11):
        s.line(x, 2, x + (x - 8) // 2, 10, 6)
    s.line(5, 1, 3, 9, 9)
    s.hline(2, 13, 11, glow(4))
    s.hline(4, 11, 12, glow(3))
    s.hline(6, 9, 13, glow(2))
    s.rect(7, 13, 8, 40, 1)
    s.vline(7, 14, 40, 7)
    s.rect(6, 25, 9, 26, 1)
    s.hline(6, 9, 25, 8)
    s.oval(3, 39, 12, 43, 1)
    s.oval(4, 40, 11, 42, 5)
    s.hline(5, 10, 40, 7)
    return s.image


def wall_lamp():
    """Street wall lantern on a curled bracket."""
    s = Sprite(12, 16)
    s.rect(0, 1, 1, 6, 1)
    s.hline(1, 6, 2, 1)
    s.px(6, 3, 1)
    s.rect(4, 4, 9, 5, 1)
    s.poly([(3, 6), (10, 6), (9, 13), (4, 13)], 1)
    s.poly([(4, 7), (9, 7), (8, 12), (5, 12)], glow(3))
    s.vline(6, 8, 11, glow(4))
    s.vline(5, 8, 11, glow(4))
    s.rect(3, 13, 10, 14, 1)
    s.px(6, 15, 1)
    s.px(7, 15, 1)
    s.px(4, 6, 6)
    return s.image


def lantern():
    """Hanging lantern head of a street lamp."""
    s = Sprite(16, 29)
    s.rect(0, 0, 15, 1, 1)
    s.hline(1, 14, 0, 7)
    s.vline(7, 2, 5, 1)
    s.poly([(3, 9), (7, 5), (8, 5), (12, 9)], 1)
    s.hline(5, 10, 8, 6)
    s.rect(3, 9, 12, 10, 1)
    s.poly([(3, 11), (12, 11), (11, 22), (4, 22)], 1)
    s.poly([(4, 11), (11, 11), (10, 21), (5, 21)], glow(3))
    s.rect(6, 12, 9, 20, glow(4))
    s.vline(7, 11, 21, 1)
    s.vline(8, 11, 21, 1)
    s.rect(4, 22, 11, 23, 1)
    s.poly([(5, 24), (10, 24), (8, 27), (7, 27)], 1)
    s.px(7, 28, 1)
    s.px(4, 12, 6)
    return s.image


def chandelier():
    """Wrought-iron chandelier with five candles."""
    s = Sprite(22, 28)
    s.vline(10, 0, 8, 1)
    s.vline(11, 0, 8, 1)
    s.oval(8, 8, 13, 13, 1)
    s.px(10, 9, 6)
    # Curved arms.
    s.line(10, 13, 3, 18, 1)
    s.line(11, 13, 18, 18, 1)
    s.line(10, 15, 6, 20, 1)
    s.line(11, 15, 15, 20, 1)
    s.hline(1, 20, 20, 1)
    s.hline(2, 19, 21, 5)
    s.hline(3, 18, 22, 1)
    # Candles and flames.
    for x in (2, 6, 10, 14, 18):
        s.rect(x, 16, x + 1, 19, 10)
        s.px(x, 15, glow(3))
        s.px(x, 14, glow(4))
        s.px(x + 1, 15, glow(2))
    # Pendant.
    s.vline(10, 22, 25, 1)
    s.vline(11, 22, 25, 1)
    s.oval(9, 24, 12, 27, 1)
    s.px(10, 25, 7)
    return s.image


# ---------------------------------------------------------------- storage and street

def crates():
    """Stacked crates and boxes in a cellar corner, cobwebs at each end."""
    s = Sprite(104, 55)

    def crate(x0, y0, x1, y1, base=5, cross=True):
        s.rect(x0, y0, x1, y1, 1)
        s.rect(x0 + 1, y0 + 1, x1 - 1, y1 - 1, base)
        s.frame(x0 + 1, y0 + 1, x1 - 1, y1 - 1, base + 1)
        s.hline(x0 + 1, x1 - 1, y0 + 1, base + 2)
        if cross:
            s.line(x0 + 3, y0 + 3, x1 - 3, y1 - 3, base + 1)
            s.line(x0 + 3, y1 - 3, x1 - 3, y0 + 3, base + 1)
            s.line(x0 + 3, y0 + 4, x1 - 4, y1 - 3, base - 2)
        else:
            for y in range(y0 + 4, y1 - 1, 4):
                s.hline(x0 + 2, x1 - 2, y, base - 1)
        for x, y in ((x0 + 2, y0 + 2), (x1 - 2, y0 + 2), (x0 + 2, y1 - 2), (x1 - 2, y1 - 2)):
            s.px(x, y, base + 3)

    # A tall crate on the left, a long one, then a big one with a box on it.
    crate(16, 14, 31, 33, 4, cross=False)
    crate(16, 33, 31, 54, 4)
    crate(32, 38, 61, 54, 5, cross=False)
    s.poly([(36, 38), (39, 30), (56, 30), (58, 38)], 1)
    s.poly([(37, 37), (40, 31), (55, 31), (57, 37)], 6)
    for x in range(41, 56, 3):
        s.vline(x, 32, 37, 4)
    crate(62, 27, 92, 54, 5)
    s.block(66, 18, 75, 27, 6)
    s.hline(67, 74, 22, 4)
    s.block(78, 22, 84, 27, 4)
    s.rect(18, 8, 29, 14, 1)
    s.rect(19, 9, 28, 13, 6)
    s.hline(19, 28, 9, 8)
    s.rect(22, 3, 25, 8, 1)
    s.rect(23, 4, 24, 7, 7)
    # Cobwebs in the corners of the floor.
    for cx, sign in ((15, -1), (93, 1)):
        for i in range(0, 12):
            s.px(cx + sign * i, 54 - i, 8)
        for r in (4, 8, 11):
            for t in range(0, r + 1):
                s.px(cx + sign * t, 54 - (r - t), 7)
        s.hline(min(cx, cx + sign * 11), max(cx, cx + sign * 11), 54, 6)
    return s.image


def bench_street():
    """Slatted park bench on cast-iron legs."""
    s = Sprite(47, 24)
    for y in (0, 5):
        s.rect(2, y, 44, y + 3, 1)
        s.hline(3, 43, y + 1, 7)
        s.hline(3, 43, y + 2, 5)
    s.rect(0, 12, 46, 15, 1)
    s.hline(1, 45, 13, 8)
    s.hline(1, 45, 14, 5)
    s.rect(2, 16, 44, 17, 1)
    s.hline(3, 43, 16, 4)
    # Iron ends with a scroll.
    for x in (5, 38):
        s.rect(x, 0, x + 3, 23, 1)
        s.vline(x + 1, 1, 22, 4)
        s.rect(x - 1, 21, x + 4, 23, 1)
        s.px(x + 2, 18, 4)
        s.px(x + 3, 19, 1)
    return s.image


def bin():
    """Ribbed metal dustbin with its lid on."""
    s = Sprite(16, 20)
    s.rect(1, 0, 14, 3, 1)
    s.hline(2, 13, 1, 9)
    s.hline(2, 13, 2, 6)
    s.rect(6, 0, 9, 0, 1)
    s.rect(2, 4, 13, 19, 1)
    s.rect(3, 4, 12, 18, 6)
    for x in (5, 8, 11):
        s.vline(x, 5, 18, 4)
        s.vline(x - 1, 5, 18, 8)
    s.hline(3, 12, 10, 3)
    s.rect(0, 7, 2, 8, 1)
    s.rect(13, 7, 15, 8, 1)
    return s.image


def bin_full():
    """The same dustbin overflowing, its lid propped on the rubbish."""
    s = Sprite(15, 26)
    # Rubbish and the tilted lid.
    s.oval(1, 4, 13, 11, 1)
    s.oval(2, 5, 12, 10, 4)
    s.rect(4, 6, 6, 7, 8)
    s.px(9, 6, 9)
    s.px(10, 7, 6)
    s.rect(3, 3, 5, 5, 1)
    s.px(4, 4, 7)
    s.line(2, 2, 12, 0, 1)
    s.line(2, 3, 12, 1, 8)
    s.line(2, 4, 12, 2, 1)
    s.px(7, 0, 1)
    # Bin.
    s.rect(1, 10, 13, 25, 1)
    s.rect(2, 10, 12, 24, 6)
    for x in (4, 7, 10):
        s.vline(x, 11, 24, 4)
        s.vline(x - 1, 11, 24, 8)
    s.hline(2, 12, 16, 3)
    s.rect(0, 13, 1, 14, 1)
    s.rect(13, 13, 14, 14, 1)
    s.px(12, 23, 2)
    return s.image


# ---------------------------------------------------------------- forest and camp

def signboard():
    """Weathered wooden signpost with two boards."""
    s = Sprite(28, 45)
    s.rect(12, 6, 15, 44, 1)
    s.rect(13, 6, 14, 44, 4)
    s.vline(13, 6, 44, 5)
    for y0, y1, x0, x1 in ((2, 11, 0, 27), (14, 24, 2, 25)):
        s.rect(x0, y0, x1, y1, 1)
        s.rect(x0 + 1, y0 + 1, x1 - 1, y1 - 1, 5)
        s.hline(x0 + 1, x1 - 1, y0 + 1, 7)
        s.hline(x0 + 1, x1 - 1, y1 - 1, 3)
        _grain(s, x0 + 2, y0 + 2, x1 - 2, y1 - 2, 4, step=1, seed=y0)
        mid = (y0 + y1) // 2
        s.hline(x0 + 4, x1 - 4, mid, 3)
        s.px(x0 + 2, y0 + 2, 8)
        s.px(x1 - 2, y0 + 2, 8)
    # The upper board points left: a notched end.
    s.px(0, 2, 0)
    s.px(0, 11, 0)
    # Grass at the foot.
    for x, h in ((9, 3), (10, 2), (11, 4), (16, 3), (17, 2), (18, 4), (20, 2)):
        s.vline(x, 44 - h, 44, 4)
    s.hline(8, 19, 44, 2)
    return s.image


def barrel():
    """Oak barrel with iron hoops."""
    s = Sprite(22, 21)
    s.oval(0, 0, 21, 5, 1)
    s.rect(0, 2, 21, 19, 1)
    s.oval(0, 16, 21, 20, 1)
    s.rect(1, 3, 20, 18, 5)
    s.oval(1, 1, 20, 4, 4)
    s.oval(3, 1, 18, 3, 3)
    for x in (4, 8, 13, 17):
        s.vline(x, 4, 18, 4)
    s.vline(2, 4, 17, 6)
    s.vline(6, 4, 17, 7)
    s.vline(19, 4, 17, 3)
    for y in (6, 14):
        s.rect(1, y, 20, y + 1, 1)
        s.hline(2, 19, y, 8)
    s.oval(1, 16, 20, 19, 1)
    s.hline(3, 18, 18, 4)
    s.px(10, 10, 2)
    s.px(11, 10, 2)
    return s.image


def barrel_open():
    """A half barrel used as a tub, its staves uneven at the top."""
    s = Sprite(22, 16)
    s.rect(0, 3, 21, 14, 1)
    s.oval(0, 11, 21, 15, 1)
    s.rect(1, 4, 20, 13, 5)
    tops = (2, 1, 2, 0, 1, 2, 1, 0, 2, 1, 2)
    for i, top in enumerate(tops):
        x = 1 + i * 2
        s.rect(x, top, x + 1, 4, 1)
        s.px(x, top + 1, 6)
    s.rect(2, 3, 19, 5, 2)
    s.hline(3, 18, 4, 1)
    for x in (4, 8, 13, 17):
        s.vline(x, 6, 13, 4)
    s.vline(2, 6, 13, 7)
    s.vline(19, 6, 13, 3)
    for y in (6, 11):
        s.rect(1, y, 20, y + 1, 1)
        s.hline(2, 19, y, 8)
    s.hline(3, 18, 14, 4)
    return s.image


def flowers():
    """A clump of grass with five small flowers."""
    s = Sprite(34, 13)
    rnd = random.Random(9)
    for x in range(0, 34):
        h = rnd.randrange(2, 7) if 1 < x < 32 else rnd.randrange(1, 3)
        s.vline(x, 12 - h, 12, rnd.choice((3, 4, 4, 5)))
        if h > 4 and rnd.random() < .4:
            s.px(x + rnd.choice((-1, 1)), 12 - h, 5)
    s.hline(0, 33, 12, 2)
    for x, y in ((2, 4), (9, 1), (15, 5), (22, 0), (28, 3)):
        s.vline(x + 2, y + 4, 11, 5)
        s.rect(x + 1, y, x + 3, y + 4, 1)
        s.rect(x, y + 1, x + 4, y + 3, 1)
        s.rect(x + 1, y + 1, x + 3, y + 3, 11)
        s.px(x + 2, y + 2, glow(3))
        s.px(x + 3, y + 3, 8)
    return s.image


def hollow_trunk():
    """A broken, hollow oak stump; its bare branches hold cushions of moss."""
    w, h = 148, 89
    s = Sprite(w, h)
    rnd = random.Random(13)

    def edges(y):
        """Left and right edge of the trunk on row y: straight, then flaring into roots."""
        flare = max(0, y - 52) ** 2 / 95
        wobble = 1.2 * math.sin(y * .23)
        return round(56 - flare + wobble), round(92 + flare * 1.05 + wobble * .6)

    def top(x):
        """The broken top edge: jagged splinters, higher on the left."""
        return round(5 + 2.6 * math.sin(x * .61) + 1.6 * math.sin(x * 1.7 + 1) + (x - 56) * .08)

    # Branches behind the trunk: tapering, angled slightly up, bark lines along them.
    def branch(root, tip, y_root, y_tip, thick):
        step = 1 if tip > root else -1
        for x in range(root, tip + step, step):
            k = (x - root) / (tip - root)
            y = round(y_root + (y_tip - y_root) * k)
            t = max(2, round(thick * (1 - .55 * k)))
            s.vline(x, y - 1, y + t, 1)
            s.vline(x, y, y + t - 1, 4)
            s.px(x, y, 6)
            if t > 2:
                s.px(x, y + t - 1, 3)
        # A short twig near the tip.
        tx = tip - step * 6
        ty = round(y_tip)
        s.line(tx, ty, tx - step * 2, ty - 6, 1)
        s.line(tx + step, ty, tx - step, ty - 5, 4)

    branch(60, 4, 21, 19, 6)
    branch(60, 14, 36, 33, 4)
    branch(88, 145, 54, 51, 6)
    branch(88, 122, 30, 27, 4)

    def moss(x0, x1, base):
        """A rounded cushion of moss on a branch, with a few strands hanging below."""
        for x in range(x0, x1 + 1):
            bump = 2.4 + 1.6 * math.sin((x - x0) * .55) + .9 * math.sin((x - x0) * 1.37)
            if x - x0 < 3 or x1 - x < 3:
                bump = min(bump, 1.5 + min(x - x0, x1 - x) * .6)
            top_y = base - round(bump)
            s.vline(x, top_y - 1, base + 1, 1)
            s.vline(x, top_y, base, 6)
            s.px(x, top_y, 8)
            if rnd.random() < .5:
                s.px(x, top_y + 1, 7)
            s.px(x, base, 5)
            if rnd.random() < .18:
                drop = rnd.randrange(2, 6)
                s.vline(x, base + 1, base + drop, 5)
                s.px(x, base + drop + 1, 1)

    moss(4, 46, 19)
    moss(96, 144, 51)
    moss(98, 117, 27)

    # Trunk body.
    for y in range(h):
        left, right = edges(y)
        for x in range(left, right + 1):
            if y < top(x):
                continue
            s.px(x, y, 4)
        if y >= 3:
            s.px(left, y, 1)
            s.px(right, y, 1)
    # Bark: wavy furrows, each plate lit on its left side.
    for column in range(-6, 12):
        phase = rnd.random() * 6
        gap_at = rnd.randrange(10, 80)
        for y in range(2, h):
            left, right = edges(y)
            centre = (left + right) / 2
            spread = (right - left) / 36
            x = round(centre + (column * 4 - 22) * spread + 1.2 * math.sin(y * .19 + phase))
            if not left + 2 <= x <= right - 2 or y < top(x) + 2 or abs(y - gap_at) < 3:
                continue
            s.px(x, y, 2)
            s.px(x + 1, y, 5)
    for y in range(2, h):
        left, right = edges(y)
        if y < top(left + 1):
            continue
        s.px(left + 1, y, 7)
        s.px(left + 2, y, 6)
        s.px(right - 1, y, 2)
        s.px(right - 2, y, 3)
    # The broken top: a pale splintered rim around the dark hollow core.
    for x in range(57, 92):
        y = top(x)
        s.px(x, y - 1, 1)
        s.px(x, y, 8)
        if 61 <= x <= 87:
            s.px(x, y + 1, 0)
            s.px(x, y + 2, 1)
        else:
            s.px(x, y + 1, 6)
    # Three hollows with a lit lower lip. The forest warden's bell hangs in the
    # large one (see forest_yew), so it keeps to rows 27 to 50.
    for (x0, y0, x1, y1) in ((60, 12, 69, 22), (63, 27, 85, 50), (78, 62, 87, 73)):
        s.oval(x0 - 2, y0 - 2, x1 + 2, y1 + 2, 2)
        s.oval(x0 - 1, y0 - 1, x1 + 1, y1 + 2, 6)
        s.oval(x0, y0, x1, y1, 1)
        s.oval(x0 + 1, y0 + 2, x1 - 1, y1, 0)
        s.hline(x0 + 2, x1 - 2, y1 + 1, 8)
        s.px(x0, y0 + 2, 3)
    # Bracket fungus and a knot.
    for x, y, size in ((54, 60, 3), (56, 64, 2), (93, 40, 3)):
        s.rect(x - size, y, x + size, y + 1, 1)
        s.hline(x - size + 1, x + size - 1, y, 10)
        s.hline(x - size + 1, x + size - 1, y + 1, 6)
    s.oval(84, 14, 88, 18, 2)
    s.px(85, 15, 6)
    # Ferns and grass at the foot.
    for x0, size in ((28, 9), (104, 10), (58, 5), (86, 5)):
        for i in range(size):
            tall = rnd.randrange(3, 9)
            s.line(x0 + i, h - 1, x0 + i + rnd.choice((-2, -1, 1, 2)), h - 1 - tall, rnd.choice((4, 5, 6)))
    return s.image


def full_moon():
    """A full moon; drawn as a solid disc because it is only ever faded to one tone."""
    s = Sprite(32, 32)
    s.oval(0, 0, 31, 31, 11)
    return s.image


def crescent():
    """A waning crescent, lit on its right."""
    s = Sprite(24, 34)
    s.oval(-8, 0, 23, 33, 10)
    cut = Image.new('L', (24, 34), 0)
    ImageDraw.Draw(cut).ellipse((-18, -4, 15, 37), fill=255)
    s.image.paste((0, 0, 0, 0), (0, 0), cut)
    return s.image


def hills():
    """Rounded hill line used as a far silhouette."""
    s = Sprite(118, 43)
    for x in range(118):
        top = 42 - (40 * math.exp(-((x - 46) / 26) ** 2) + 8 * math.exp(-((x - 104) / 9) ** 2)
                    + 1.5 * math.sin(x * .7))
        top = max(0, min(42, round(top)))
        if x < 4 or x > 113:
            top = max(top, 40)
        s.vline(x, top, 42, 3)
    return s.image


def thicket():
    """Undergrowth outline: bushes, ferns and grass, faded to a single dark tone."""
    s = Sprite(160, 57)
    rnd = random.Random(17)
    for cx, cy, rx, ry in ((14, 46, 16, 12), (40, 40, 18, 17), (66, 48, 14, 9), (92, 30, 22, 27),
                           (120, 38, 16, 19), (146, 44, 16, 13), (78, 40, 10, 11)):
        s.oval(cx - rx, cy - ry, cx + rx, cy + ry + 20, 1)
    s.rect(0, 50, 159, 56, 1)
    # Fronds and grass breaking the outline.
    for _ in range(70):
        x = rnd.randrange(0, 160)
        top = 56
        while top > 0 and s.image.getpixel((x, top - 1))[3]:
            top -= 1
        h = rnd.randrange(3, 9)
        lean = rnd.choice((-2, -1, 1, 2))
        s.line(x, top + 2, x + lean, max(0, top - h), 1)
    for _ in range(14):
        x = rnd.randrange(8, 150)
        top = 56
        while top > 0 and s.image.getpixel((x, top - 1))[3]:
            top -= 1
        for k in range(5):
            s.line(x, top + 3, x - 6 + k * 3, max(0, top - 5 + abs(k - 2)), 1)
    return s.image


PROPS = {
    'door': door,
    'door_glass': door_glass,
    'door_red': door_red,
    'door_plain': door_plain,
    'door_grey': door_grey,
    'tub': tub,
    'mirror': mirror,
    'sink': sink,
    'toilet': toilet,
    'lantern': lantern,
    'chandelier': chandelier,
    'clock': clock,
    'class_print': school_photo,
    'rose_print': lambda: school_photo(complete=True),
    'empty_photo_mount': lambda: photo_mount(32, 24).image,
    'bob_portrait': lambda: pinned_face(23, 28, 'bob'),
    'parted_portrait': lambda: pinned_face(21, 26, 'parted'),
    'sailor_portrait': lambda: pinned_face(19, 22, 'parted', labelled=False),
    'portrait': portrait,
    'chair': chair,
    'chair_r': chair_r,
    'shelf_low': shelf_low,
    'armchair': armchair,
    'crates': crates,
    'sideboard': sideboard,
    'dining': dining,
    'stove': stove,
    'wardrobe': wardrobe,
    'window_curtains': window_curtains,
    'desk': desk,
    'wardrobe_wood': wardrobe_wood,
    'bed_single': bed_single,
    'window_small': window_small,
    'corkboard': corkboard,
    'wall_clock': wall_clock,
    'floor_lamp': floor_lamp,
    'bookcase_tall': bookcase_tall,
    'bench_street': bench_street,
    'bin': bin,
    'bin_full': bin_full,
    'wall_lamp': wall_lamp,
    'shutters': shutters,
    'thicket': thicket,
    'hills': hills,
    'full_moon': full_moon,
    'crescent': crescent,
    'hollow_trunk': hollow_trunk,
    'flowers': flowers,
    'barrel': barrel,
    'barrel_open': barrel_open,
    'signboard': signboard,
}

_cache = {}


def prop(name):
    """A copy of the named piece."""
    if name not in _cache:
        _cache[name] = PROPS[name]()
    return _cache[name].copy()
