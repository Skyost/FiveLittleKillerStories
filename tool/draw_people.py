"""Draw the camp, forest board and dialogue sprites with Python and Pillow.

World sprites hold four facings (south, east, north, west) of eight 48 × 56
frames: 0 rest, 1 blink, 2 breath, 3 speech, 4 and 5 working with a prop, 6 and 7
walking. A dialogue portrait uses the first six poses facing south.
World poses share the head and clothing drawings of the side-view figures.
Dialogue portraits are drawn separately for close-ups.
"""
import argparse
import json
from pathlib import Path

from PIL import Image, ImageDraw
from PIL.ImageColor import getrgb as rgb

from people_art import (BAND, BUN, CAMPERS, CLOAK, COAT, DARK, HAIR, HAND, HAT, INK, LEGS, METAL, PEOPLE, PROP, PROP2, SHIRT, SHOES,
                        SKIN, SLEEVE, TRIM, WARM, Figure, mix, palette)
from draw_side_people import body as world_body, head as world_head

OUT = Path(__file__).resolve().parents[1] / 'assets' / 'figures'
W, H = 48, 56


def finish(image, seated, side, *, world=False):
    outline = image.copy()
    alpha = image.getchannel('A').load()
    for y in range(H):
        for x in range(W):
            if alpha[x, y]:
                continue
            if any(0 <= x + dx < W and 0 <= y + dy < H and alpha[x + dx, y + dy] == 255 for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                outline.putpixel((x, y), INK + (255,))
    shadow = Image.new('RGBA', (W, H))
    shade = ImageDraw.Draw(shadow)
    if world:
        box = (18, 42, 31 if side == 1 else 29, 45) if seated else (17, 49, 31, 51)
        shade.ellipse(box, fill=(20, 17, 26, 110))
    elif seated:
        # A short contact shadow under the thighs, on the crown of the log.
        shade.ellipse((14, 40, 34 if side == 1 else 33, 45), fill=(31, 19, 25, 122))
    else:
        shade.ellipse((13, 44, 34, 50), fill=(14, 18, 30, 92))
    shadow.alpha_composite(outline)
    return shadow


def head(f, look, side, y, blink, talk):
    """Head, hair, face and headwear. side: 0 front, 1 right profile, 2 back."""
    style = look['hairstyle']
    face = look.get('face', 'plain')
    hat = look.get('hat_style')
    hood = hat == 'hood'
    # Hair that falls behind the shoulders is drawn first.
    if style == 'long' and side != 1:
        f.rect((12, y + 14, 35, y + 30), HAIR)
    if style == 'tied' and not hood and hat != 'souwester':
        if side == 1:
            f.oval((8, y + 13, 15, y + 22), HAIR)
        elif side == 2:
            f.oval((20, y + 20, 27, y + 30), HAIR)
    if style == 'bun' and side == 1:
        f.oval((9, y + 4, 17, y + 12), BUN)
    if hood:
        f.oval((10, y + 1, 37, y + 28), HAT)
        f.rect((12, y + 18, 35, y + 28), HAT)
    f.oval((13, y + 3, 34, y + 24), HAT if hood and side == 2 else HAIR)
    if style == 'curly':
        for cx, cy in ((13, 10), (34, 10), (16, 4), (31, 4), (23, 2), (12, 17), (35, 17)):
            if side == 1 and cx > 30 and cy > 5:
                continue
            f.oval((cx - 3, y + cy - 3, cx + 3, y + cy + 3), HAIR)
    if style == 'bob' and side != 1:
        f.rect((12, y + 10, 35, y + 24), HAIR)
    if style == 'bob' and side == 1:
        f.rect((12, y + 10, 21, y + 24), HAIR)
    if style == 'bun' and side != 1:
        f.oval((19, y - 2, 28, y + 5), BUN)
    skin = SKIN
    if side == 0:
        f.oval((15, y + 9, 32, y + 25), skin)
        f.rect((16, y + 13, 31, y + 22), skin)
        # Ears, unless hair or a hood hides them.
        if style in ('short', 'swept', 'bald', 'tied', 'curly') and not hood and hat != 'phones':
            f.rect((13, y + 15, 15, y + 19), skin)
            f.rect((32, y + 15, 34, y + 19), skin)
        if style == 'bald':
            f.oval((15, y + 4, 32, y + 20), skin)
        elif style == 'swept':
            f.poly([(14, y + 8), (34, y + 6), (33, y + 14), (29, y + 11), (24, y + 13), (20, y + 11), (16, y + 15), (14, y + 15)], HAIR)
        elif style == 'curly':
            f.poly([(14, y + 8), (33, y + 8), (33, y + 13), (30, y + 11), (27, y + 13), (24, y + 11), (21, y + 13), (18, y + 11), (15, y + 14)], HAIR)
        elif style in ('bob', 'long'):
            f.rect((15, y + 7, 32, y + 12), HAIR)
            f.rect((15, y + 12, 17, y + 18), HAIR)
            f.rect((30, y + 12, 32, y + 18), HAIR)
        else:
            f.poly([(14, y + 8), (33, y + 8), (33, y + 13), (31, y + 12), (27, y + 13), (23, y + 12), (19, y + 13), (16, y + 12), (14, y + 14)], HAIR)
    elif side == 1:
        f.oval((19, y + 9, 35, y + 25), skin)
        f.rect((24, y + 12, 34, y + 22), skin)
        f.rect((34, y + 17, 35, y + 19), skin)
        if style == 'bald':
            f.oval((17, y + 4, 33, y + 20), skin)
        else:
            f.poly([(14, y + 5), (33, y + 6), (35, y + 11), (31, y + 11), (28, y + 13), (25, y + 11), (22, y + 12), (21, y + 21), (15, y + 22)], HAIR)
        if style in ('bob', 'long'):
            f.rect((13, y + 10, 23, y + 24 if style == 'bob' else y + 28), HAIR)
        if not hood and hat != 'phones' and style not in ('bob', 'long'):
            f.rect((21, y + 15, 24, y + 19), skin)
    if style == 'bald' and side == 2:
        f.oval((15, y + 3, 32, y + 17), skin)
    if face == 'clown' and side != 2:
        f.only((10, y, 38, y + 30), (SKIN,), SHIRT)
    if face == 'mask' and side != 2:
        f.only((10, y, 38, y + 30), (SKIN,), SHIRT)
    if face == 'void' and side != 2:
        f.only((10, y, 38, y + 30), (SKIN, HAIR), CLOAK)
    if hood and side != 2:
        # The opening of the hood frames the face.
        if side == 0:
            f.poly([(13, y + 26), (14, y + 9), (18, y + 5), (29, y + 5), (33, y + 9), (34, y + 26), (31, y + 26), (31, y + 12), (16, y + 12), (16, y + 26)], HAT)
        else:
            f.poly([(10, y + 4), (18, y + 1), (30, y + 3), (35, y + 9), (28, y + 9), (24, y + 12), (22, y + 26), (12, y + 26)], HAT)
    headwear(f, look, side, y)
    eyes(f, look, side, y, blink, talk)


def headwear(f, look, side, y):
    hat = look.get('hat_style')
    if hat == 'fedora':
        f.oval((8, y + 7, 39, y + 13), HAT)
        f.poly([(14, y + 9), (15, y + 1), (20, y), (27, y), (32, y + 1), (33, y + 9)], HAT)
        f.rect((14, y + 6, 33, y + 8), BAND)
        if side == 1:
            f.clear((0, y + 13, 47, y + 13))
            f.oval((11, y + 8, 41, y + 12), HAT)
            f.poly([(14, y + 9), (16, y + 1), (31, y), (33, y + 9)], HAT)
            f.rect((14, y + 6, 33, y + 8), BAND)
    elif hat == 'kepi':
        f.poly([(15, y + 10), (16, y - 1), (31, y - 1), (32, y + 10)], HAT)
        f.rect((15, y + 6, 32, y + 8), BAND)
        if side == 0:
            f.rect((16, y + 10, 31, y + 12), PROP2)
            f.rect((22, y + 1, 25, y + 4), BAND)
        elif side == 1:
            f.rect((27, y + 9, 37, y + 11), PROP2)
    elif hat == 'peaked':
        f.oval((11, y + 1, 36, y + 8), HAT)
        f.rect((15, y + 5, 32, y + 10), HAT)
        f.rect((15, y + 8, 32, y + 9), BAND)
        if side == 0:
            f.rect((16, y + 10, 31, y + 12), PROP2)
            f.rect((22, y + 3, 25, y + 5), BAND)
        elif side == 1:
            f.rect((26, y + 9, 37, y + 11), PROP2)
    elif hat == 'beret':
        f.oval((11, y + 1, 31, y + 9) if side != 1 else (13, y + 1, 33, y + 9), HAT)
        f.rect((21, y - 1, 22, y + 1), HAT)
    elif hat == 'bandana':
        f.rect((14, y + 8, 33, y + 10), HAT)
        if side == 1:
            f.poly([(14, y + 9), (9, y + 13), (11, y + 15), (15, y + 11)], HAT)
        elif side == 2:
            f.poly([(22, y + 9), (19, y + 16), (22, y + 16), (24, y + 11), (26, y + 16), (29, y + 16), (25, y + 9)], HAT)
    elif hat == 'phones':
        if side == 1:
            f.line([(22, y + 2), (24, y + 1), (24, y + 13)], HAT, 2)
            f.rect((20, y + 12, 26, y + 20), BAND)
        else:
            f.line([(13, y + 13), (13, y + 6), (17, y + 2), (30, y + 2), (34, y + 6), (34, y + 13)], HAT, 2)
            f.rect((10, y + 12, 15, y + 20), BAND)
            f.rect((32, y + 12, 37, y + 20), BAND)
            if look['hairstyle'] == 'swept' and side == 0:
                f.line([(15, y + 18), (19, y + 23)], METAL)
    elif hat == 'tophat':
        f.rect((16, y - 4, 31, y + 8), HAT)
        f.rect((16, y + 4, 31, y + 6), BAND)
        f.oval((10, y + 6, 37, y + 11) if side != 1 else (12, y + 6, 39, y + 11), HAT)
    elif hat == 'bowler':
        f.oval((15, y - 2, 32, y + 10), HAT)
        f.rect((15, y + 5, 32, y + 6), BAND)
        f.oval((11, y + 7, 36, y + 11) if side != 1 else (13, y + 7, 38, y + 11), HAT)
    elif hat == 'cone':
        f.poly([(18, y + 7), (24, y - 7), (29, y + 7)], HAT)
        f.line([(20, y + 3), (27, y + 3)], BAND)
        f.oval((22, y - 9, 26, y - 5), BAND)
    elif hat == 'souwester':
        if side == 0:
            f.rect((12, y + 10, 35, y + 19), HAT)
            f.oval((15, y + 9, 32, y + 25), SKIN)
            f.rect((16, y + 13, 31, y + 22), SKIN)
        elif side == 1:
            f.poly([(10, y + 8), (21, y + 8), (22, y + 20), (13, y + 22), (9, y + 18)], HAT)
        else:
            f.poly([(10, y + 8), (37, y + 8), (36, y + 22), (11, y + 22)], HAT)
        f.oval((14, y, 33, y + 12), HAT)
        f.oval((9, y + 7, 38, y + 12) if side != 1 else (10, y + 7, 39, y + 12), BAND)
        if side == 0:
            f.rect((14, y + 9, 33, y + 11), BAND)
    elif hat == 'pillbox':
        f.rect((18, y, 29, y + 5), HAT)
        f.rect((18, y + 4, 29, y + 5), BAND)
    elif hat == 'flatcap':
        f.oval((12, y + 1, 35, y + 10), HAT)
        if side == 0:
            f.rect((15, y + 8, 32, y + 10), BAND)
        elif side == 1:
            f.poly([(28, y + 7), (37, y + 8), (36, y + 10), (28, y + 10)], BAND)
    elif hat == 'beanie':
        f.oval((13, y + 1, 34, y + 14), HAT)
        f.rect((13, y + 8, 34, y + 11), BAND)
        f.oval((21, y - 2, 26, y + 2), BAND)
    if look.get('pins') and side != 0:
        f.dot(14 if side == 1 else 26, y + 2, rgb('#dfe6ea'))
        f.dot(16 if side == 1 else 21, y + 4, rgb('#dfe6ea'))


def eyes(f, look, side, y, blink, talk):
    face = look.get('face', 'plain')
    if side == 2:
        return
    ink = rgb('#22203a')
    if face == 'void':
        for x in ((19, 27) if side == 0 else (29,)):
            f.dot(x, y + 16, rgb('#f2c45a'))
            f.dot(x + 1, y + 16, rgb('#f2c45a') if not blink else rgb('#7a5a2a'))
        return
    spots = (19, 27) if side == 0 else (29,)
    for x in spots:
        if blink:
            f.dot(x, y + 17, ink)
            f.dot(x + 1, y + 17, ink)
        else:
            for dy in (15, 16, 17):
                f.dot(x, y + dy, ink)
                f.dot(x + 1, y + dy, ink)
            f.dot(x + 1, y + 15, rgb('#f4f0e8'))
    if face == 'mask':
        f.dot(spots[0] - 1, y + 14, ink)
        f.dot(spots[-1] + 2, y + 14, ink)
        if side == 0:
            f.dot(20, y + 21, rgb('#b03a4a'))
            f.dot(27, y + 21, rgb('#b03a4a'))
        return
    skin = f.colors[SKIN]
    if side == 0:
        if face == 'clown':
            f.dot(23, y + 19, rgb('#d8403a'))
            f.dot(24, y + 19, rgb('#d8403a'))
            f.dot(23, y + 18, rgb('#f08a7a'))
            for x in range(20, 28):
                f.dot(x, y + 22 if 21 < x < 26 else y + 21, rgb('#c8303a'))
            return
        blush = mix(skin, rgb('#e0606a'), .3)
        f.dot(17, y + 19, blush)
        f.dot(30, y + 19, blush)
        if look.get('glasses'):
            for x in (18, 26):
                for dx in range(4):
                    f.dot(x + dx, y + 14, rgb('#3a3444'))
                    f.dot(x + dx, y + 18, rgb('#3a3444'))
                f.dot(x - 1 if x == 18 else x + 4, y + 15, rgb('#3a3444'))
            f.dot(23, y + 15, rgb('#3a3444'))
            f.dot(24, y + 15, rgb('#3a3444'))
        if look.get('moustache'):
            hair = mix(f.colors[HAIR], DARK, .2)
            for x in range(20, 28):
                f.dot(x, y + 20, hair)
            f.dot(21, y + 21, hair)
            f.dot(26, y + 21, hair)
        mouth = mix(skin, rgb('#6a2a34'), .65)
        if talk:
            f.dot(23, y + 22, mouth)
            f.dot(24, y + 22, mouth)
            f.dot(23, y + 23, mouth)
            f.dot(24, y + 23, mouth)
        elif not look.get('moustache'):
            f.dot(23, y + 22, mouth)
            f.dot(24, y + 22, mouth)
    else:
        if face == 'clown':
            f.dot(35, y + 18, rgb('#d8403a'))
            f.dot(36, y + 18, rgb('#d8403a'))
            f.dot(36, y + 19, rgb('#d8403a'))
            f.dot(32, y + 22, rgb('#c8303a'))
            f.dot(33, y + 21, rgb('#c8303a'))
            return
        if look.get('glasses'):
            for x in range(28, 33):
                f.dot(x, y + 14, rgb('#3a3444'))
                f.dot(x, y + 18, rgb('#3a3444'))
            f.dot(27, y + 15, rgb('#3a3444'))
            f.dot(22, y + 15, rgb('#3a3444'))
            for x in range(23, 27):
                f.dot(x, y + 15, rgb('#3a3444'))
        f.dot(32, y + 19, mix(skin, rgb('#e0606a'), .3))
        if look.get('moustache'):
            for x in range(31, 35):
                f.dot(x, y + 20, mix(f.colors[HAIR], DARK, .2))
        mouth = mix(skin, rgb('#6a2a34'), .65)
        f.dot(33, y + 22, mouth)
        if talk:
            f.dot(33, y + 23, mouth)
            f.dot(32, y + 22, mouth)


def body(f, look, side, y, step, seated):
    """Clothes, legs and the free arm. The working arm shares its layer with the prop."""
    kind = look['body']
    long_coat = kind in ('trench', 'dress', 'cloak', 'clown')
    # Legs and shoes.
    if seated:
        if side == 0:
            for x in (16, 25):
                f.oval((x, 39, x + 6, 45), LEGS)
                f.rect((x + 1, 44, x + 5, 48), LEGS)
                f.rect((x, 48, x + 6, 50), SHOES)
        elif side == 1:
            # Two bent knees at different depths; the near thigh lies across the wood.
            f.rect((24, 39, 36, 42), LEGS)
            f.rect((33, 42, 36, 46), LEGS)
            f.rect((33, 46, 39, 48), SHOES)
            f.poly([(18, 39), (27, 39), (33, 43), (32, 46), (26, 44), (19, 43)], LEGS)
            f.rect((28, 44, 32, 49), LEGS)
            f.rect((28, 49, 35, 51), SHOES)
        else:
            # Facing away, the shins disappear behind the log.
            f.oval((15, 38, 32, 43), LEGS)
    else:
        lift = [(0, 0), (-2, 0), (0, -2)][step]
        if side == 1:
            reach = [(0, 0), (4, -4), (-4, 4)][step]
            for dx in (reach[1], reach[0]):
                x = 22 + dx
                f.rect((x, y + 36, x + 4, y + 43), LEGS)
                f.rect((x, y + 43, x + 6, y + 45), SHOES)
        else:
            for x, dy in ((18, lift[0]), (25, lift[1])):
                f.rect((x, y + 36, x + 4, y + 43 + dy), LEGS)
                f.rect((x - (1 if x == 18 else 0), y + 42 + dy, x + 4 + (1 if x == 25 else 0), y + 45 + dy), SHOES)
    top = y + 23
    bottom = y + (41 if long_coat else 37)
    if seated:
        bottom = min(bottom, 41)
    swing = [0, 2, -2][step] if not seated else 0
    cloak = kind == 'cloak'
    # Back arm in profile.
    if side == 1 and not cloak:
        f.rect((24 - swing, top + 2, 27 - swing, top + 11), SLEEVE)
    if look.get('pack') and side != 0:
        f.rect((13, top + 1, 21, top + 13) if side == 1 else (16, top + 1, 31, top + 13), PROP2)
    # Torso.
    if side == 1:
        f.rect((19, top, 29, bottom - 2), COAT)
        if long_coat:
            f.poly([(19, bottom - 3), (29, bottom - 3), (31, bottom), (17, bottom)], COAT)
        else:
            f.rect((19, bottom - 2, 29, bottom), COAT)
    else:
        f.rect((16, top + 1, 31, bottom - 2), COAT)
        f.rect((17, top, 30, top + 1), COAT)
        if long_coat:
            f.poly([(16, bottom - 3), (31, bottom - 3), (33, bottom), (14, bottom)], COAT)
        else:
            f.rect((16, bottom - 2, 31, bottom), COAT)
    if cloak:
        if side == 1:
            f.poly([(16, top), (30, top), (33, bottom + 1), (13, bottom + 1)], COAT)
        else:
            f.poly([(15, top), (32, top), (35, bottom + 1), (12, bottom + 1)], COAT)
            if side == 0:
                f.poly([(22, top + 2), (25, top + 2), (27, bottom + 1), (20, bottom + 1)], CLOAK)
    clothes(f, look, side, top, bottom)
    if not cloak and side != 1:
        x = 31 if side == 0 else 13
        f.rect((x, top + 1, x + 3, top + 10 - swing), SLEEVE)
        f.rect((x, top + 10 - swing, x + 3, top + 12 - swing), HAND)


def clothes(f, look, side, top, bottom):
    kind = look['body']
    mid = 23
    if side == 0:
        if kind in ('trench', 'jacket', 'uniform', 'vest', 'dress', 'clown'):
            f.poly([(20, top), (27, top), (mid + 1, top + 5), (mid, top + 5)], SHIRT)
        if kind == 'trench':
            f.line([(19, top), (mid, top + 7)], TRIM if look.get('face') else SLEEVE)
            f.only((16, top + 10, 31, top + 11), (COAT,), BAND)
            f.line([(mid, top + 6), (mid, bottom - 1)], CLOAK)
            f.colors[CLOAK] = mix(f.colors[COAT], DARK, .3)
        if kind == 'jacket':
            f.line([(mid, top + 5), (mid, bottom - 1)], TRIM)
            f.only((mid, top + 5, mid + 1, bottom), (COAT,), TRIM)
            f.colors[TRIM] = mix(f.colors[COAT], DARK, .35) if not look.get('scarf') else f.colors[TRIM]
        if kind == 'uniform':
            f.dot(22, top + 7, rgb('#f2d77a'))
            f.dot(22, top + 10, rgb('#f2d77a'))
            f.dot(25, top + 7, rgb('#f2d77a'))
            f.dot(25, top + 10, rgb('#f2d77a'))
            f.rect((16, top + 12, 31, top + 13), BAND)
            f.only((16, top + 12, 31, top + 13), (COAT,), BAND)
            f.rect((28, top + 3, 30, top + 4), TRIM)
        if kind == 'vest':
            f.rect((20, top, 27, bottom), SHIRT)
            f.poly([(19, top + 3), (mid, top + 10), (mid, bottom)], COAT)
            f.poly([(28, top + 3), (mid + 1, top + 10), (mid + 1, bottom)], COAT)
            f.dot(mid, top + 12, rgb('#e2c47a'))
            f.colors[SLEEVE] = f.colors[SHIRT]
            f.rect((mid - 1, top + 1, mid + 2, top + 2), TRIM)
        if kind == 'dress':
            f.rect((16, top + 10, 31, top + 11), TRIM)
            for x in range(18, 31, 4):
                f.dot(x, bottom - 2, mix(f.colors[COAT], WARM, .3))
        if kind == 'stripes':
            for row in range(top + 2, bottom - 1, 3):
                f.only((16, row, 31, row), (COAT,), SHIRT)
            f.line([(19, top), (19, bottom)], TRIM)
            f.line([(28, top), (28, bottom)], TRIM)
        if kind == 'overalls':
            f.colors[SLEEVE] = f.colors[SHIRT]
            f.rect((16, top, 31, top + 4), SHIRT)
            f.rect((19, top, 20, top + 5), COAT)
            f.rect((27, top, 28, top + 5), COAT)
            f.rect((20, top + 8, 27, top + 12), TRIM)
            f.colors[TRIM] = mix(f.colors[COAT], DARK, .25)
        if kind == 'apron':
            f.poly([(19, top + 4), (28, top + 4), (29, bottom + 2), (18, bottom + 2)], SHIRT)
            f.colors[SHIRT] = rgb(look['apron'])
            f.line([(20, top + 10), (27, top + 10)], TRIM)
            f.colors[TRIM] = rgb('#c9a24a')
            f.line([(17, top), (19, top + 4)], TRIM)
            f.line([(30, top), (28, top + 4)], TRIM)
            f.oval((24, top + 11, 27, top + 13), PROP2)
            f.colors[PROP2] = rgb('#c94f3c')
            f.dot(25, top + 11, rgb('#dfe6ea'))
            f.dot(26, top + 12, rgb('#dfe6ea'))
        if kind == 'clown':
            for x in range(14, 34, 3):
                f.oval((x, top - 2, x + 4, top + 2), SHIRT)
            for yy in (top + 6, top + 11):
                f.oval((22, yy, 25, yy + 2), TRIM)
            f.only((14, top + 3, 23, bottom), (COAT,), LEGS)
            f.colors[LEGS] = rgb('#3c7ab0')
        if look.get('cape'):
            f.poly([(14, top), (33, top), (33, top + 6), (14, top + 6)], CLOAK)
            f.colors[CLOAK] = rgb(look['cape'])
            f.poly([(20, top), (27, top), (mid + 1, top + 5), (mid, top + 5)], SHIRT)
        if look.get('scarf'):
            f.rect((17, top - 1, 30, top + 2), TRIM)
            f.colors[TRIM] = rgb(look['scarf'])
            f.rect((26, top + 2, 28, top + 9), TRIM)
        if look.get('tape'):
            f.line([(18, top), (19, bottom - 3)], TRIM)
            f.line([(29, top), (28, bottom - 3)], TRIM)
            f.colors[TRIM] = rgb(look['tape'])
    elif side == 1:
        if kind == 'trench':
            f.rect((19, top + 10, 29, top + 11), BAND)
            f.line([(28, top), (28, bottom - 2)], CLOAK)
            f.colors[CLOAK] = mix(f.colors[COAT], DARK, .3)
        if kind in ('trench', 'jacket', 'uniform', 'vest', 'dress'):
            f.rect((27, top, 29, top + 3), SHIRT)
        if kind == 'uniform':
            f.rect((19, top + 12, 29, top + 13), BAND)
            f.dot(28, top + 7, rgb('#f2d77a'))
        if kind == 'stripes':
            for row in range(top + 2, bottom - 1, 3):
                f.only((19, row, 29, row), (COAT,), SHIRT)
        if kind == 'apron':
            f.rect((27, top + 4, 30, bottom + 2), SHIRT)
            f.colors[SHIRT] = rgb(look['apron'])
        if kind == 'overalls':
            f.colors[SLEEVE] = f.colors[SHIRT]
            f.rect((19, top, 29, top + 3), SHIRT)
        if kind == 'vest':
            f.colors[SLEEVE] = f.colors[SHIRT]
        if kind == 'dress':
            f.rect((19, top + 10, 29, top + 11), TRIM)
        if kind == 'clown':
            for x in range(17, 31, 3):
                f.oval((x, top - 2, x + 4, top + 2), SHIRT)
        if look.get('cape'):
            f.rect((17, top, 30, top + 6), CLOAK)
            f.colors[CLOAK] = rgb(look['cape'])
        if look.get('scarf'):
            f.rect((19, top - 1, 30, top + 2), TRIM)
            f.poly([(19, top), (14, top + 4), (15, top + 6), (20, top + 2)], TRIM)
            f.colors[TRIM] = rgb(look['scarf'])
    else:
        if kind == 'trench':
            f.rect((16, top + 10, 31, top + 11), BAND)
            f.line([(mid, top + 12), (mid, bottom - 1)], CLOAK)
            f.colors[CLOAK] = mix(f.colors[COAT], DARK, .3)
        if kind == 'uniform':
            f.rect((16, top + 12, 31, top + 13), BAND)
        if kind == 'apron':
            f.rect((21, top + 10, 26, top + 12), SHIRT)
            f.colors[SHIRT] = rgb(look['apron'])
        if kind in ('overalls',):
            f.colors[SLEEVE] = f.colors[SHIRT]
            f.line([(19, top), (mid, top + 8), (28, top)], SHIRT)
        if kind == 'vest':
            f.colors[SLEEVE] = f.colors[SHIRT]
        if kind == 'stripes':
            for row in range(top + 2, bottom - 1, 3):
                f.only((16, row, 31, row), (COAT,), SHIRT)
            f.line([(19, top), (28, top + 13)], TRIM)
            f.line([(28, top), (19, top + 13)], TRIM)
        if kind == 'clown':
            for x in range(14, 34, 3):
                f.oval((x, top - 2, x + 4, top + 2), SHIRT)
        if look.get('cape'):
            f.rect((14, top, 33, top + 7), CLOAK)
            f.colors[CLOAK] = rgb(look['cape'])
        if look.get('scarf'):
            f.rect((17, top - 1, 30, top + 2), TRIM)
            f.colors[TRIM] = rgb(look['scarf'])


# Wrist coordinates for carry, preparation and action. The second coordinate
# is relative to the shoulders. West mirrors east; rear uses the far wrist.
#                            Front                      Profile
GRIPS = {
    'notebook': (((16, 10), (18, 8), (20, 7)), ((28, 10), (32, 8), (33, 7))),
    'script':   (((17, 10), (19, 8), (20, 6)), ((29, 10), (33, 8), (34, 6))),
    'camera':   (((18, 9), (19, 4), (20, -3)), ((29, 9), (32, 4), (34, -3))),
    'lantern':  (((11, 7), (10, 4), (9, 1)), ((31, 7), (34, 4), (36, 1))),
    'balls':    (((13, 9), (13, 7), (16, 6)), ((29, 9), (32, 7), (34, 6))),
    'mic':      (((16, 8), (18, 4), (20, 1)), ((29, 8), (33, 4), (35, 1))),
    'torch':    (((12, 9), (11, 7), (10, 5)), ((30, 9), (33, 7), (35, 5))),
    'ticket':   (((15, 10), (17, 8), (14, 6)), ((28, 10), (31, 8), (35, 6))),
    'scissors': (((14, 9), (15, 7), (15, 6)), ((30, 9), (32, 7), (33, 6))),
    'hatbrim':  (((14, 10), (12, 1), (12, -12)), ((24, 10), (31, 0), (35, -12))),
    'whistle':  (((16, 10), (19, 5), (22, 1)), ((27, 10), (32, 5), (35, 1))),
    'pole':     (((11, 8), (11, 5), (11, 2)), ((33, 8), (33, 5), (33, 2))),
    'tape':     (((16, 9), (18, 8), (17, 7)), ((28, 9), (31, 8), (33, 7))),
    'wrench':   (((13, 10), (14, 7), (16, 6)), ((29, 10), (32, 7), (34, 6))),
    'keys':     (((13, 9), (14, 7), (15, 6)), ((28, 9), (32, 7), (33, 6))),
}


def working_arm(look, colors, side, top, stage, step):
    """Paint the sleeve, bent elbow, wrist, held object and overlapping thumb together."""
    f = Figure(colors.copy())
    item = look['prop']
    profile = side == 1
    hx, dy = GRIPS[item][profile][stage]
    hx += (0, 2, -2)[step] if profile else 0
    hy = top + dy + ((0, 1, -1)[step] if not profile else 0)
    shoulder = (24 if profile else 15, top + 2)
    elbow = (min(hx - 3, 26) if profile else min(hx - 2, 14), min(top + 10, hy + 4))
    f.line([shoulder, elbow, (hx, hy)], SLEEVE, 5)
    f.oval((elbow[0] - 2, elbow[1] - 2, elbow[0] + 2, elbow[1] + 2), SLEEVE)
    f.oval((hx - 2, hy - 1, hx + 2, hy + 2), HAND)
    draw_prop(f, item, hx, hy, stage, profile, top, look)
    if item != 'hatbrim':
        # The thumb crosses the near edge of the handle, even while walking.
        f.rect((hx - 1, hy, hx + 1, hy + 1), HAND)
    arm = f.pixels()
    return arm.transpose(Image.Transpose.FLIP_LEFT_RIGHT) if side == 2 else arm


def draw_prop(f, item, x, y, stage, profile, top, look):
    def color(part, code):
        f.colors[part] = rgb(code)

    if item in ('notebook', 'script'):
        # The spine stays in the grip; the changing outer edge is a turning page.
        script = item == 'script'
        edge = x + (6 if script else 4)
        color(PROP, '#fff0cc' if script else '#e4cf9d')
        color(PROP2, '#984737' if script else '#704634')
        f.rect((x - 2, y - 6, edge, y + 1), PROP2)
        f.rect((x, y - 5, edge - 1, y - 1), PROP)
        if stage:
            margin = x - (6 if stage == 2 else 4)
            f.poly([(margin, y - 6), (x, y - 5), (x, y + 1), (margin, y - 1)], PROP)
            f.line([(x, y - 5), (x, y)], PROP2)
        f.line([(x + 1, y - 3), (edge - 2, y - 3)], PROP2)
        if script:
            f.line([(x + 1, y - 1), (edge - 3, y - 1)], PROP2)
    elif item == 'camera':
        color(PROP2, '#374458')
        f.rect((x - 4, y - 5, x + 5, y + 1), PROP2)
        f.rect((x - 3, y - 6, x - 1, y - 5), METAL)
        lens = x + (4 if profile else 1)
        f.oval((lens - 2, y - 5, lens + 2, y - 1), METAL)
        f.rect((lens, y - 4, lens + 1, y - 3), BAND)
    elif item == 'lantern':
        color(PROP, '#9fe0c8' if look.get('face') == 'void' else '#ffd46a')
        color(PROP2, '#594735')
        f.line([(x - 3, y + 4), (x - 1, y), (x + 1, y), (x + 3, y + 4)], METAL)
        f.rect((x - 3, y + 4, x + 3, y + 10), PROP2)
        f.rect((x - 2, y + 5, x + 2, y + 9), PROP)
        f.rect((x, y + 6, x, y + 8), SHIRT)
        f.flat.add(PROP)
    elif item == 'balls':
        # A two-colour ball rolls along the fingers without losing contact.
        color(PROP, '#f4c85d')
        color(PROP2, '#c94742')
        ball = x + (-2, 0, 2)[stage]
        f.oval((ball - 3, y - 6, ball + 3, y), PROP)
        f.line([(ball - 2, y - (5 - stage)), (ball, y - 3), (ball + 2, y - (1 + stage))], PROP2, 2)
    elif item == 'mic':
        color(PROP2, '#484157')
        f.line([(x, y + 1), (x + 1, y - 4)], PROP2, 3)
        f.oval((x - 2, y - 8, x + 3, y - 3), METAL)
        f.line([(x - 1, y - 5), (x + 2, y - 5)], PROP2)
    elif item == 'torch':
        color(PROP2, '#526b80')
        color(PROP, '#ffe494')
        dx = 1 if profile else -1
        tip = x + dx * (2 + 2 * stage)
        f.line([(x - dx, y + 1), (tip, y - 3)], PROP2, 4)
        f.line([(tip - dx, y - 5), (tip + dx, y - 2)], METAL, 3)
        f.line([(tip, y - 6), (tip + dx * 2, y - 3)], PROP, 2)
    elif item == 'ticket':
        color(PROP, '#efcd79')
        f.rect((x - 2, y - 4, x + 6, y), PROP)
        f.line([(x + 3, y - 4), (x + 3, y)], BAND)
    elif item == 'scissors':
        color(PROP2, '#c9504f')
        spread = (1, 3, 1)[stage]
        for dx in (-1, 1):
            f.line([(x - dx, y), (x + spread * dx, y - 7)], METAL, 2)
            f.oval((x + dx * 2 - 1, y - 1, x + dx * 2 + 1, y + 2), PROP2)
    elif item == 'hatbrim':
        if stage == 2:
            f.rect((x - 1, y - 2, x + 2, y), HAND)
    elif item == 'whistle':
        color(PROP2, '#a4814d')
        f.line([(x, y), (x + 1, y + 4), (x + 4, y + 2)], PROP2)
        f.rect((x, y - 3, x + 4, y - 1), METAL)
        f.rect((x + 3, y - 4, x + 5, y - 3), METAL)
    elif item == 'pole':
        color(PROP2, '#936b43')
        # The ferryman slides his palm along the planted pole.
        f.line([(x, top - 13), (x, top + 22)], PROP2, 3)
        f.rect((x, top + 19, x + 1, top + 22), METAL)
    elif item == 'tape':
        color(PROP, '#e8b556')
        length = 4 + stage * 2
        f.oval((x - 3, y - 4, x + 2, y + 1), PROP)
        f.line([(x, y - 1), (x + length, y + 2)], PROP, 2)
        for dx in range(3, length + 1, 3):
            f.line([(x + dx, y), (x + dx, y + 1)], BAND)
    elif item == 'wrench':
        dx = (0, 1, 3)[stage]
        f.line([(x, y + 1), (x + dx, y - 6)], METAL, 3)
        f.line([(x + dx - 2, y - 8), (x + dx - 1, y - 5), (x + dx + 1, y - 5), (x + dx + 2, y - 8)], METAL, 2)
    elif item == 'keys':
        color(PROP, '#e9c45a')
        f.oval((x - 2, y - 2, x + 2, y + 2), PROP)
        for dx in (-2, 2):
            end = x + dx + stage - 1
            f.line([(x + dx, y + 1), (end, y + 6)], METAL)
            f.rect((end, y + 5, end + 1, y + 6), METAL)


def frame(name, facing, pose, seated=False, *, look=None):
    look = PEOPLE[name] if look is None else look
    f = Figure(palette(look))
    side = 1 if facing == 3 else facing
    step = pose - 5 if pose >= 6 and not seated else 0
    y = (9 if seated else 4) - (1 if step else 0)
    stage = {4: 1, 5: 2}.get(pose, 0)
    body(f, look, side, y, step, seated)
    # Listeners nod or look down at their hands; the pelvis is never translated.
    nod = pose == 2 or stage == 2 and look['prop'] in ('notebook', 'script', 'tape', 'balls', 'scissors', 'wrench')
    head(f, look, side, y + int(nod), blink=pose == 1, talk=pose == 3)
    arm = working_arm(look, f.colors, side, y + 23, stage, step)
    person = f.pixels()
    if side == 2:
        arm.alpha_composite(person)
        person = arm
    else:
        person.alpha_composite(arm)
    image = finish(person, seated, side)
    return image.transpose(Image.Transpose.FLIP_LEFT_RIGHT) if facing == 3 else image


def camp_frame(name, facing, pose, seated=False, *, look=None):
    """Use the room figure at its native scale, with knees and props posed for the fire."""
    look = PEOPLE[name] if look is None else look
    f = Figure(palette(look), size=(32, 48))
    side = 1 if facing == 3 else facing
    walking = not seated and pose >= 6
    # Profiles show the widest stride; frontal views show alternate lifted feet.
    step = (pose - 6) * 2 + int(side != 1) if walking else None
    gesture = {4: 1, 5: 2}.get(pose, 0)
    y = 13 if seated else 9
    world_body(f, look, side, y, step, 'held', seated=seated)
    nod = pose == 2 or gesture == 2 and look['prop'] in ('notebook', 'script', 'balls')
    world_head(f, look, side, y + int(nod), blink=pose == 1, talk=pose == 3)
    # Downsample the close-up hand and its prop together, keeping the thumb on
    # the handle through both gestures. The working shoulder is at y + 13.
    arm = working_arm(look, f.colors, side, 23, gesture, pose - 5 if walking else 0)
    arm = arm.resize((32, 37), Image.Resampling.NEAREST)
    figure = Image.new('RGBA', (W, H))
    hand_origin = (8, 4 + y + 12 - 15)
    if side == 2:
        figure.alpha_composite(arm, hand_origin)
    figure.alpha_composite(f.pixels(), (8, 4))
    if side != 2:
        figure.alpha_composite(arm, hand_origin)
    figure = finish(figure, seated, side, world=True)
    return figure.transpose(Image.Transpose.FLIP_LEFT_RIGHT) if facing == 3 else figure


def sheet(name, seated=False, *, facings=4, poses=8, draw=camp_frame):
    atlas = Image.new('RGBA', (W * poses, H * facings))
    for facing in range(facings):
        for pose in range(poses):
            atlas.paste(draw(name, facing, pose, seated), (W * pose, H * facing))
    return atlas


def dialogue_portraits():
    """Witnesses whose conversations open a field note before leaving the room."""
    portraits = set()
    for chapter in CAMPERS:
        rooms = json.loads((OUT.parent / 'stories' / f'{chapter}.json').read_text(encoding='utf-8'))['rooms']
        conversations = {a['id'] for room in rooms for a in room['actions']
                         if not a.get('finish') and not a.get('escape')}
        for room in rooms:
            for person in room.get('residents', []):
                follow_up = person.get('followUp', [])
                if isinstance(follow_up, str):
                    follow_up = [follow_up]
                if conversations.intersection([person['action'], *follow_up]):
                    portraits.add(person['sprite'])
    return sorted(portraits)


def opening_props():
    """Freddy offers the same felt hat he wears at the fire, seen close up."""
    camp = OUT.parent / 'camp'
    camp.mkdir(parents=True, exist_ok=True)
    freddy = PEOPLE['noir']
    listener = PEOPLE['dawn']
    bare = dict(freddy, hat_style=None)
    heads = Image.new('RGBA', (6 * W, H))
    for pose in range(6):
        heads.paste(camp_frame('noir', 0, pose, seated=True, look=bare), (pose * W, 0))
    heads.save(camp / 'freddy-bareheaded.png', optimize=True)

    felt = Figure(palette(freddy))
    headwear(felt, freddy, 0, 3)
    hat = felt.pixels().crop((7, 2, 41, 18))
    width, height = 116, 32
    strip = Image.new('RGBA', (width * 10, height))
    for pose in range(10):
        give = min(pose, 5) * 3
        take = min(pose, 5) * 2
        release = max(0, pose - 5)
        left = 32 + give - release * 6
        right = 75 - take + release * 2
        brim = 25 + give + release * 2
        hands = Figure(palette(freddy), (width, height))
        hands.colors.update({CLOAK: rgb(listener['coat']), HAND: rgb(listener['skin'])})
        # Forearms enter from below. Bent fingers meet underneath the brim.
        hands.poly([(0, 30), (left-12, 20), (left-6, 25), (left-17, 32), (0, 32)], SLEEVE)
        hands.poly([(left-12, 20), (left-5, 17), (left+8, 17), (left+7, 20), (left-3, 25), (left-7, 26)], SKIN)
        hands.line([(left-11, 20), (left-7, 25)], SHIRT, 2)
        hands.poly([(right+8, 21), (right+14, 21), (115, 30), (115, 32), (right+16, 32), (right+7, 26)], CLOAK)
        hands.poly([(right-5, 17), (right+5, 17), (right+12, 21), (right+9, 26), (right+2, 24), (right-6, 20)], HAND)
        hands.line([(right+12, 20), (right+9, 26)], TRIM, 2)
        shot = hands.pixels()
        shot.alpha_composite(hat, (brim, 2))
        d = ImageDraw.Draw(shot)
        # One thumb holds the front of the brim until the other gets there.
        d.line((left-2, 17, left+2, 15), fill=freddy['skin'], width=2)
        d.line((right-2, 17, right+2, 15), fill=listener['skin'], width=2)
        if pose >= 3:
            drop = min(21, 15 + max(0, pose - 5) * 2)
            d.line((brim+25, drop, brim+25, drop+2), fill='#80a8b8')
            d.point((brim+25, drop+1), fill='#c6dee0')
        strip.paste(shot, (pose * width, 0))
    strip.save(camp / 'handoff.png', optimize=True)


if __name__ == '__main__':
    argparse.ArgumentParser(description=__doc__).parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    opening_props()
    for name in CAMPERS:
        sheet(name, seated=True).save(OUT / f'{name}.png', optimize=True)
        sheet(name).save(OUT / f'stand-{name}.png', optimize=True)
    sheet('shadow').save(OUT / 'shadow.png', optimize=True)  # Jason's board

    portraits = OUT.parent / 'portraits'
    portraits.mkdir(exist_ok=True)
    for name in dialogue_portraits():
        sheet(name, facings=1, poses=6, draw=frame).save(portraits / f'{name}.png', optimize=True)
