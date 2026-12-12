"""Draw the side-view character sheets. Run with Python and Pillow.

The rooms seen from the side are assembled from 16-pixel tiles whose doors
stand 44 pixels tall, so these figures are some 36 pixels tall, drawn on
32 × 48 frames at the same pixel density. They reuse the looks of
tool/people_art.py: palette, hair, headwear, clothes and prop.

Each sheet has four rows, facing the viewer, right, away and left, of ten
frames: 0 rest, 1 blink, 2 breath, 3 speech, 4 showing a prop, 5 recoil,
then 6 to 9 a four-step walk.
"""
import argparse
from pathlib import Path

from PIL import Image, ImageDraw

from people_art import (BAND, CLOAK, COAT, DARK, HAIR, HAND, HAT, INK, LEGS, PEOPLE, PROP2, SHIRT, SHOES, SKIN, SLEEVE, TRIM, BUN, Figure, mix,
                         palette, rgb)

OUT = Path(__file__).resolve().parents[1] / 'assets' / 'exploration' / 'actors'
W, H = 32, 48
FRAMES = 10
# Feet rest on this row; the game anchors figures there.
GROUND = 45


def head(f, look, side, y, blink, talk):
    style = look['hairstyle']
    face = look.get('face', 'plain')
    hat = look.get('hat_style')
    hood = hat == 'hood'
    if style in ('long', 'tied') and side == 2 and not hood and hat != 'souwester':
        f.rect((13, y + 10, 18, y + 17), HAIR)
    if style == 'tied' and side == 1 and not hood and hat != 'souwester':
        f.rect((8, y + 8, 11, y + 13), HAIR)
    if style == 'bun' and side == 1:
        f.oval((7, y + 2, 12, y + 7), BUN)
    if hood:
        f.oval((8, y - 1, 23, y + 14), HAT)
        f.rect((9, y + 8, 22, y + 15), HAT)
    f.oval((10, y, 21, y + 12), HAT if hood and side == 2 else HAIR)
    if style == 'curly':
        for cx, cy in ((10, 4), (21, 4), (13, 0), (18, 0), (9, 8), (22, 8)):
            if side == 1 and cx > 19 and cy > 2:
                continue
            f.oval((cx - 2, y + cy - 2, cx + 2, y + cy + 2), HAIR)
    if style == 'bob' and side != 1:
        f.rect((9, y + 5, 22, y + 12), HAIR)
    if style == 'bob' and side == 1:
        f.rect((9, y + 5, 14, y + 12), HAIR)
    if style == 'bun' and side != 1:
        f.oval((13, y - 3, 18, y + 2), BUN)
    if side == 0:
        f.oval((11, y + 4, 20, y + 13), SKIN)
        if style in ('short', 'swept', 'bald', 'tied', 'curly') and not hood and hat != 'phones':
            f.rect((10, y + 7, 10, y + 9), SKIN)
            f.rect((21, y + 7, 21, y + 9), SKIN)
        if style == 'bald':
            f.oval((11, y + 1, 20, y + 10), SKIN)
        elif style == 'swept':
            f.poly([(11, y + 3), (21, y + 2), (20, y + 6), (16, y + 5), (13, y + 7), (11, y + 7)], HAIR)
        elif style in ('bob', 'long'):
            f.rect((11, y + 3, 20, y + 5), HAIR)
        else:
            f.poly([(11, y + 3), (20, y + 3), (20, y + 5), (18, y + 6), (15, y + 5), (13, y + 6), (11, y + 6)], HAIR)
    elif side == 1:
        f.oval((14, y + 4, 22, y + 13), SKIN)
        f.rect((21, y + 7, 22, y + 9), SKIN)
        if style == 'bald':
            f.oval((12, y + 1, 21, y + 10), SKIN)
        else:
            f.poly([(10, y + 1), (20, y + 1), (22, y + 4), (19, y + 5), (17, y + 4), (15, y + 6), (15, y + 11), (10, y + 11)], HAIR)
        if style in ('bob', 'long'):
            f.rect((9, y + 4, 15, y + 12 if style == 'bob' else y + 15), HAIR)
        if not hood and hat != 'phones' and style not in ('bob', 'long'):
            f.rect((14, y + 7, 15, y + 9), SKIN)
    if style == 'bald' and side == 2:
        f.oval((11, y + 1, 20, y + 8), SKIN)
    if face in ('clown', 'mask') and side != 2:
        f.only((6, y - 2, 26, y + 15), (SKIN,), SHIRT)
    if face == 'void' and side != 2:
        f.only((6, y - 2, 26, y + 15), (SKIN, HAIR), CLOAK)
    if hood and side != 2:
        if side == 0:
            f.poly([(9, y + 14), (10, y + 4), (13, y + 2), (18, y + 2), (21, y + 4), (22, y + 14), (20, y + 14), (20, y + 6), (11, y + 6), (11, y + 14)], HAT)
        else:
            f.poly([(8, y + 2), (13, y), (20, y + 1), (23, y + 4), (18, y + 4), (16, y + 6), (15, y + 14), (9, y + 14)], HAT)
    headwear(f, look, side, y)
    features(f, look, side, y, blink, talk)


def headwear(f, look, side, y):
    hat = look.get('hat_style')
    if hat == 'fedora':
        f.rect((6, y + 3, 25, y + 4) if side != 1 else (7, y + 3, 26, y + 4), HAT)
        f.poly([(10, y + 3), (11, y - 2), (14, y - 3), (18, y - 3), (20, y - 2), (21, y + 3)], HAT)
        f.rect((10, y + 1, 21, y + 2), BAND)
    elif hat == 'kepi':
        f.rect((11, y - 3, 20, y + 3), HAT)
        f.rect((11, y, 20, y + 1), BAND)
        if side == 0:
            f.rect((12, y + 3, 19, y + 4), PROP2)
        elif side == 1:
            f.rect((18, y + 3, 24, y + 4), PROP2)
    elif hat == 'peaked':
        f.oval((9, y - 2, 22, y + 2), HAT)
        f.rect((11, y, 20, y + 3), HAT)
        f.rect((11, y + 2, 20, y + 2), BAND)
        if side == 0:
            f.rect((12, y + 3, 19, y + 4), PROP2)
        elif side == 1:
            f.rect((18, y + 3, 24, y + 4), PROP2)
    elif hat == 'beret':
        f.oval((9, y - 2, 20, y + 3) if side != 1 else (10, y - 2, 21, y + 3), HAT)
        f.dot(14, y - 3, mix(f.colors[HAT], DARK, .3))
    elif hat == 'bandana':
        f.rect((10, y + 2, 21, y + 3), HAT)
        if side == 1:
            f.poly([(10, y + 2), (7, y + 5), (8, y + 6), (11, y + 3)], HAT)
    elif hat == 'phones':
        if side == 1:
            f.line([(14, y), (15, y - 1), (15, y + 6)], HAT)
            f.rect((13, y + 6, 16, y + 10), BAND)
        else:
            f.line([(10, y + 6), (10, y + 2), (13, y - 1), (18, y - 1), (21, y + 2), (21, y + 6)], HAT)
            f.rect((8, y + 6, 10, y + 10), BAND)
            f.rect((21, y + 6, 23, y + 10), BAND)
    elif hat == 'tophat':
        f.rect((11, y - 6, 20, y + 2), HAT)
        f.rect((11, y - 1, 20, y), BAND)
        f.rect((8, y + 2, 23, y + 3) if side != 1 else (9, y + 2, 24, y + 3), HAT)
    elif hat == 'bowler':
        f.oval((11, y - 4, 20, y + 3), HAT)
        f.rect((11, y + 1, 20, y + 1), BAND)
        f.rect((9, y + 2, 22, y + 3) if side != 1 else (10, y + 2, 23, y + 3), HAT)
    elif hat == 'cone':
        f.poly([(12, y + 2), (15, y - 7), (19, y + 2)], HAT)
        f.oval((14, y - 9, 16, y - 7), BAND)
    elif hat == 'pillbox':
        f.rect((12, y - 2, 19, y + 1), HAT)
        f.rect((12, y + 1, 19, y + 1), BAND)
    elif hat == 'flatcap':
        f.oval((9, y - 2, 22, y + 4), HAT)
        if side == 0:
            f.rect((11, y + 2, 20, y + 3), BAND)
        elif side == 1:
            f.rect((18, y + 2, 24, y + 3), BAND)
    elif hat == 'beanie':
        f.oval((10, y - 2, 21, y + 6), HAT)
        f.rect((10, y + 2, 21, y + 4), BAND)
        f.oval((14, y - 4, 17, y - 1), BAND)
    elif hat == 'souwester':
        f.oval((10, y - 2, 21, y + 5), HAT)
        if side == 1:
            f.poly([(7, y + 3), (14, y + 3), (14, y + 10), (8, y + 9)], HAT)
        elif side == 2:
            f.rect((8, y + 3, 23, y + 10), HAT)
        f.rect((7, y + 3, 24, y + 4) if side != 1 else (7, y + 3, 25, y + 4), BAND)


def features(f, look, side, y, blink, talk):
    face = look.get('face', 'plain')
    if side == 2:
        return
    ink = rgb('#22203a')
    if face == 'void':
        for x in ((13, 18) if side == 0 else (19,)):
            f.dot(x, y + 8, rgb('#f2c45a') if not blink else rgb('#7a5a2a'))
        return
    eyes = (13, 18) if side == 0 else (19,)
    for x in eyes:
        f.dot(x, y + 8, ink)
        if not blink:
            f.dot(x, y + 7, ink)
    skin = f.colors[SKIN]
    mouth = mix(skin, rgb('#6a2a34'), .65)
    if face == 'clown':
        if side == 0:
            f.dot(15, y + 9, rgb('#d8403a'))
            f.dot(16, y + 9, rgb('#d8403a'))
            for x in range(14, 18):
                f.dot(x, y + 11, rgb('#c8303a'))
        else:
            f.dot(23, y + 9, rgb('#d8403a'))
            f.dot(21, y + 11, rgb('#c8303a'))
        return
    if face == 'mask':
        f.dot(eyes[0] - 1, y + 6, ink)
        return
    if side == 0:
        f.dot(12, y + 10, mix(skin, rgb('#e0606a'), .3))
        f.dot(19, y + 10, mix(skin, rgb('#e0606a'), .3))
        if look.get('glasses'):
            for x in eyes:
                f.dot(x - 1, y + 7, rgb('#3a3444'))
                f.dot(x + 1, y + 7, rgb('#3a3444'))
        if look.get('moustache'):
            for x in range(14, 18):
                f.dot(x, y + 10, mix(f.colors[HAIR], DARK, .2))
        if talk:
            f.dot(15, y + 11, mouth)
            f.dot(16, y + 11, mouth)
            f.dot(15, y + 12, mouth)
        elif not look.get('moustache'):
            f.dot(15, y + 11, mouth)
            f.dot(16, y + 11, mouth)
    else:
        f.dot(19, y + 10, mix(skin, rgb('#e0606a'), .3))
        if look.get('glasses'):
            f.dot(18, y + 7, rgb('#3a3444'))
            f.dot(20, y + 7, rgb('#3a3444'))
            for x in range(15, 18):
                f.dot(x, y + 7, rgb('#3a3444'))
        if look.get('moustache'):
            for x in (20, 21):
                f.dot(x, y + 10, mix(f.colors[HAIR], DARK, .2))
        f.dot(21, y + 11, mouth)
        if talk:
            f.dot(21, y + 12, mouth)
            f.dot(20, y + 11, mouth)


def body(f, look, side, y, step, arm, *, seated=False):
    """Torso, arms and legs. step: None at rest, else 0 to 3 of the walk."""
    kind = look['body']
    long_coat = kind in ('trench', 'dress', 'cloak', 'clown')
    top = y + 12
    bottom = y + (27 if long_coat else 24)
    toe = 3 if look.get('big_shoes') else 0
    feet = GROUND
    if seated:
        bottom = min(bottom, 39)
        if side == 0:
            for x in (11, 17):
                f.oval((x, 36, x + 4, 40), LEGS)
                f.rect((x + 1, 39, x + 3, 44), LEGS)
                f.rect((x, 44, x + 4, 46), SHOES)
        elif side == 1:
            for x, knee in ((15, 23), (13, 20)):
                lift = 2 if knee == 23 else 0
                f.poly([(x, 36), (knee + 2, 36), (knee + 2, 40), (x, 39)], LEGS)
                f.rect((knee, 39, knee + 2, 44 - lift), LEGS)
                f.rect((knee, 44 - lift, knee + 4, 46 - lift), SHOES)
        else:
            # From behind, the log hides the dangling shins.
            f.oval((10, 35, 21, 40), LEGS)
    elif side == 1:
        # Thigh and foot offsets of the far and near legs in a four-step walk.
        stride = [(-3, 3), (0, 0), (3, -3), (0, 0)][step] if step is not None else (0, 0)
        for dx in stride:
            lift = 1 if step in (1, 3) and dx == 0 and stride == (0, 0) else 0
            x = 15 + dx
            f.rect((x, top + 12, x + 2, feet - 2 - lift), LEGS)
            f.rect((x, feet - 2 - lift, x + 4 + toe, feet - lift), SHOES)
    else:
        lift = [(0, 0), (-1, 0), (0, 0), (0, -1)][step] if step is not None else (0, 0)
        for x, dy in ((12, lift[0]), (17, lift[1])):
            f.rect((x, top + 12, x + 2, feet - 2 + dy), LEGS)
            f.rect((x - (1 + toe if x == 12 else 0), feet - 2 + dy, x + 2 + (1 + toe if x == 17 else 0), feet + dy), SHOES)
    swing = [3, 0, -3, 0][step] if step is not None else 0
    cloak = kind == 'cloak'
    if side == 1 and not cloak:
        f.rect((16 - swing // 2, top + 1, 17 - swing // 2, top + 8), SLEEVE)
    if look.get('pack') and side != 0:
        f.rect((9, top + 1, 13, top + 9) if side == 1 else (11, top + 1, 20, top + 9), PROP2)
    if side == 1:
        f.rect((13, top, 19, bottom - 1), COAT)
        if long_coat:
            f.poly([(13, bottom - 2), (19, bottom - 2), (20, bottom), (12, bottom)], COAT)
    else:
        f.rect((11, top + 1, 20, bottom - 1), COAT)
        f.rect((12, top, 19, top), COAT)
        if long_coat:
            f.poly([(11, bottom - 2), (20, bottom - 2), (21, bottom), (10, bottom)], COAT)
        else:
            f.rect((11, bottom - 1, 20, bottom), COAT)
    if cloak:
        if side == 1:
            f.poly([(11, top), (20, top), (22, bottom + 1), (9, bottom + 1)], COAT)
        else:
            f.poly([(10, top), (21, top), (23, bottom + 1), (8, bottom + 1)], COAT)
            if side == 0:
                f.poly([(15, top + 1), (16, top + 1), (17, bottom + 1), (14, bottom + 1)], CLOAK)
    clothes(f, look, side, top, bottom)
    if cloak and arm in (None, 'held'):
        return
    if side == 1:
        if arm == 'held':
            return
        if arm == 'show':
            f.rect((16, top + 1, 18, top + 4), SLEEVE)
            f.rect((17, top + 4, 22, top + 6), SLEEVE)
            f.rect((22, top + 4, 23, top + 6), HAND)
        elif arm == 'speak':
            f.poly([(16, top + 1), (18, top + 1), (22, top + 5), (21, top + 7)], SLEEVE)
            f.rect((22, top + 2, 23, top + 4), HAND)
        elif arm == 'recoil':
            f.poly([(15, top + 1), (17, top + 1), (20, top - 3), (19, top - 4)], SLEEVE)
            f.rect((19, top - 6, 21, top - 4), HAND)
        else:
            f.rect((15 + swing // 2, top + 1, 17 + swing // 2, top + 8), SLEEVE)
            f.rect((15 + swing // 2, top + 9, 17 + swing // 2, top + 10), HAND)
        return
    left, right = (swing // 3, -swing // 3)
    if side == 0 and arm == 'show':
        f.rect((9, top + 1, 10, top + 5), SLEEVE)
        f.rect((10, top + 5, 14, top + 6), SLEEVE)
        f.rect((14, top + 4, 15, top + 6), HAND)
    elif side == 0 and arm in ('speak', 'recoil'):
        f.poly([(9, top + 1), (10, top + 1), (8, top - 4), (7, top - 4)], SLEEVE)
        f.rect((6, top - 6, 8, top - 4), HAND)
    elif not cloak and (arm != 'held' or side == 2):
        f.rect((9, top + 1 + max(0, left), 10, top + 8 + left), SLEEVE)
        f.rect((9, top + 9 + left, 10, top + 10 + left), HAND)
    if not cloak and (arm != 'held' or side == 0):
        f.rect((21, top + 1 + max(0, right), 22, top + 8 + right), SLEEVE)
        f.rect((21, top + 9 + right, 22, top + 10 + right), HAND)


def clothes(f, look, side, top, bottom):
    kind = look['body']
    if side == 0:
        if kind in ('trench', 'jacket', 'uniform', 'vest', 'dress', 'clown'):
            f.poly([(14, top), (17, top), (16, top + 3), (15, top + 3)], SHIRT)
        if kind == 'trench':
            f.only((11, top + 7, 20, top + 7), (COAT,), BAND)
            f.line([(15, top + 4), (15, bottom - 1)], CLOAK)
            f.colors[CLOAK] = mix(f.colors[COAT], DARK, .3)
        if kind == 'jacket':
            f.only((15, top + 3, 15, bottom), (COAT,), TRIM)
            f.colors[TRIM] = mix(f.colors[COAT], DARK, .35) if not look.get('scarf') else f.colors[TRIM]
        if kind == 'uniform':
            for yy in (top + 4, top + 7):
                f.dot(14, yy, rgb('#f2d77a'))
                f.dot(17, yy, rgb('#f2d77a'))
            f.only((11, top + 9, 20, top + 9), (COAT,), BAND)
        if kind == 'vest':
            f.rect((13, top, 18, bottom), SHIRT)
            f.poly([(12, top + 2), (15, top + 7), (15, bottom)], COAT)
            f.poly([(19, top + 2), (16, top + 7), (16, bottom)], COAT)
            f.colors[SLEEVE] = f.colors[SHIRT]
        if kind == 'dress':
            f.only((11, top + 7, 20, top + 7), (COAT,), TRIM)
        if kind == 'stripes':
            for row in range(top + 2, bottom - 1, 2):
                f.only((11, row, 20, row), (COAT,), SHIRT)
            f.line([(13, top), (13, bottom)], TRIM)
            f.line([(18, top), (18, bottom)], TRIM)
        if kind == 'overalls':
            f.colors[SLEEVE] = f.colors[SHIRT]
            f.rect((11, top, 20, top + 3), SHIRT)
            f.rect((13, top, 13, top + 3), COAT)
            f.rect((18, top, 18, top + 3), COAT)
        if kind == 'apron':
            f.rect((12, top + 3, 19, bottom + 1), SHIRT)
            f.colors[SHIRT] = rgb(look['apron'])
        if kind == 'clown':
            for x in range(10, 22, 2):
                f.oval((x, top - 1, x + 2, top + 1), SHIRT)
            f.only((11, top + 2, 15, bottom), (COAT,), LEGS)
            f.colors[LEGS] = rgb('#3c7ab0')
        if look.get('cape'):
            f.rect((10, top, 21, top + 4), CLOAK)
            f.colors[CLOAK] = rgb(look['cape'])
        if look.get('scarf'):
            f.rect((12, top - 1, 19, top + 1), TRIM)
            f.colors[TRIM] = rgb(look['scarf'])
            f.rect((17, top + 1, 18, top + 5), TRIM)
    elif side == 1:
        if kind == 'trench':
            f.only((13, top + 7, 19, top + 7), (COAT,), BAND)
            f.line([(18, top), (18, bottom - 2)], CLOAK)
            f.colors[CLOAK] = mix(f.colors[COAT], DARK, .3)
        if kind in ('trench', 'jacket', 'uniform', 'vest', 'dress'):
            f.rect((18, top, 19, top + 2), SHIRT)
        if kind == 'uniform':
            f.only((13, top + 9, 19, top + 9), (COAT,), BAND)
        if kind == 'stripes':
            for row in range(top + 2, bottom - 1, 2):
                f.only((13, row, 19, row), (COAT,), SHIRT)
        if kind == 'apron':
            f.rect((18, top + 3, 20, bottom + 1), SHIRT)
            f.colors[SHIRT] = rgb(look['apron'])
        if kind in ('overalls', 'vest'):
            f.colors[SLEEVE] = f.colors[SHIRT]
        if kind == 'dress':
            f.only((13, top + 7, 19, top + 7), (COAT,), TRIM)
        if kind == 'clown':
            for x in range(12, 21, 2):
                f.oval((x, top - 1, x + 2, top + 1), SHIRT)
        if look.get('cape'):
            f.rect((12, top, 20, top + 4), CLOAK)
            f.colors[CLOAK] = rgb(look['cape'])
        if look.get('scarf'):
            f.rect((13, top - 1, 20, top + 1), TRIM)
            f.poly([(13, top), (10, top + 3), (11, top + 4), (14, top + 1)], TRIM)
            f.colors[TRIM] = rgb(look['scarf'])
    else:
        if kind == 'trench':
            f.only((11, top + 7, 20, top + 7), (COAT,), BAND)
        if kind == 'uniform':
            f.only((11, top + 9, 20, top + 9), (COAT,), BAND)
        if kind in ('overalls', 'vest'):
            f.colors[SLEEVE] = f.colors[SHIRT]
        if kind == 'stripes':
            for row in range(top + 2, bottom - 1, 2):
                f.only((11, row, 20, row), (COAT,), SHIRT)
        if kind == 'clown':
            for x in range(10, 22, 2):
                f.oval((x, top - 1, x + 2, top + 1), SHIRT)
        if look.get('cape'):
            f.rect((10, top, 21, top + 5), CLOAK)
            f.colors[CLOAK] = rgb(look['cape'])
        if look.get('scarf'):
            f.rect((12, top - 1, 19, top + 1), TRIM)
            f.colors[TRIM] = rgb(look['scarf'])


PROPS = {
    # Small held objects, as (colour, list of pixel offsets from the hand).
    'notebook': ('#ece4d0', [(0, -2), (1, -2), (0, -1), (1, -1), (0, 0), (1, 0), (2, -2), (2, -1)]),
    'camera': ('#2a2834', [(0, -2), (1, -2), (2, -2), (0, -1), (1, -1), (2, -1), (3, -1), (0, 0), (1, 0), (2, 0)]),
    'whistle': ('#d9b44a', [(0, -1), (1, -1), (2, -1)]),
    'lantern': ('#ffd46a', [(0, 0), (0, 1), (1, 1), (0, 2), (1, 2)]),
    'ticket': ('#efd98a', [(0, -1), (1, -1), (2, -1), (3, -1), (0, 0), (1, 0), (2, 0), (3, 0)]),
    'keys': ('#e9c45a', [(0, 0), (1, 1), (0, 2)]),
}


def prop(f, look, side, top, arm):
    if arm != 'show' or side == 2:
        return
    color, pixels = PROPS.get(look['prop'], ('#d8cfbe', [(0, -1), (1, -1), (0, 0), (1, 0)]))
    hx, hy = (14, top + 3) if side == 0 else (23, top + 3)
    for dx, dy in pixels:
        f.dot(hx + dx, hy + dy, rgb(color))


def costume(name):
    # Michael wears the auguste's shoes inside his tale only.
    return dict(PEOPLE[name], shoes='#ed493d', big_shoes=True) if name == 'circus' else PEOPLE[name]


def frame(name, facing, pose, *, empty_hand=False):
    look = costume(name)
    f = Figure(palette(look), size=(W, H))
    side = 1 if facing == 3 else facing
    step = pose - 6 if pose >= 6 else None
    bob = -1 if step in (1, 3) else 0
    breath = 1 if pose == 2 else 0
    y = 9 + bob + breath
    arm = {3: 'speak', 4: 'show', 5: 'recoil'}.get(pose)
    body(f, look, side, y - breath, step, arm)
    head(f, look, side, y, blink=pose == 1, talk=pose == 3)
    if not empty_hand:
        prop(f, look, side, y - breath + 12, arm)
    image = f.pixels()
    outline = image.copy()
    alpha = image.getchannel('A').load()
    for yy in range(H):
        for xx in range(W):
            if not alpha[xx, yy] and any(0 <= xx + dx < W and 0 <= yy + dy < H and alpha[xx + dx, yy + dy] == 255 for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                outline.putpixel((xx, yy), INK + (255,))
    shadow = Image.new('RGBA', (W, H))
    ImageDraw.Draw(shadow).ellipse((9, GROUND, 23, GROUND + 2), fill=(8, 10, 18, 110))
    shadow.alpha_composite(outline)
    return shadow.transpose(Image.Transpose.FLIP_LEFT_RIGHT) if facing == 3 else shadow


def sheet(name):
    atlas = Image.new('RGBA', (W * FRAMES, H * 4))
    for facing in range(4):
        for pose in range(FRAMES):
            atlas.paste(frame(name, facing, pose), (W * pose, H * facing))
    return atlas


if __name__ == '__main__':
    argparse.ArgumentParser(description=__doc__).parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    for name in PEOPLE:
        sheet(name).save(OUT / f'{name}.png', optimize=True)
