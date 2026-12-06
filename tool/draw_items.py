"""Build the 16 × 16 bag icons. Run with Python and Pillow from the project root.

Every icon is drawn here, either as a grid of palette letters or as shapes
that `sketch` paints and outlines. Variants of the same object (a torch empty or
lit, a coin pierced or hung on a string) share one drawing.
"""
import argparse
from pathlib import Path

from PIL import Image, ImageDraw

OUT = Path(__file__).resolve().parents[1] / 'assets' / 'items'

# Letters used by the icons, with a dark outline shared by all of them.
PALETTE = {
    'o': (14, 7, 27), 'w': (255, 255, 255), 'l': (199, 207, 221), 'g': (146, 161, 185), 'd': (101, 115, 146), 'D': (58, 68, 102),
    'n': (42, 47, 78), 'r': (228, 59, 68), 'R': (162, 38, 51), 'y': (254, 174, 52), 'Y': (254, 231, 97), 'O': (247, 118, 34),
    'b': (0, 153, 219), 'B': (18, 78, 137), 'c': (44, 232, 245), 't': (249, 230, 207), 'T': (230, 156, 105), 'k': (191, 111, 74),
    'K': (138, 72, 54), 'm': (93, 44, 40), 'M': (57, 31, 33), 'G': (99, 199, 77), 'E': (62, 137, 72), 'p': (104, 56, 108), 'P': (181, 80, 136),
}


def drawn(rows):
    assert len(rows) == 16 and all(len(r) == 16 for r in rows), rows
    image = Image.new('RGBA', (16, 16))
    for y, row in enumerate(rows):
        for x, k in enumerate(row):
            if k != '.':
                image.putpixel((x, y), PALETTE[k] + (255,))
    return image


def paint(image, points, key):
    out = image.copy()
    for x, y in points:
        out.putpixel((x, y), PALETTE[key] + (255,))
    return out


TICKET_LEFT = ['................', '................', '................', '................', 'oooooooo........', 'otttttto........', 'ottyYtto........',
               'otyYYyto........', 'ottyytTo........', 'otRRRRto........', 'ottttttTo.......', 'ooooooooo.......', '................', '................', '................', '................']
TICKET_RIGHT = ['................', '................', '................', '................', '........oooooooo', '........ottttttto'[:16], '........ottbbtto',
                '........otbttTto', '........otbttTto', '........ottbbtto', '........ottttTTo', '........oooooooo', '................', '................', '................', '................']


def ticket(left, right):
    image = Image.new('RGBA', (16, 16))
    if left:
        image.alpha_composite(drawn(TICKET_LEFT))
    if right:
        image.alpha_composite(drawn(TICKET_RIGHT))
    return image



def disc(cx, cy, radius):
    """Pixels of a filled circle centred between pixels when cx and cy end in .5."""
    return [(x, y) for x in range(16) for y in range(16) if (x - cx) ** 2 + (y - cy) ** 2 <= radius ** 2]


def ring(cx, cy, outer, inner):
    return [p for p in disc(cx, cy, outer) if p not in set(disc(cx, cy, inner))]


def flashlight(lens, beam=False):
    """A torch lying flat, its lens on the left; [beam] adds sparks of light."""
    image = sketch(('g', rect(1, 5, 4, 10)), ('l', [(4, y) for y in range(5, 11)] + [(2, 5), (3, 5)]),
                   ('d', rect(5, 6, 13, 9)), ('D', rect(5, 9, 13, 9) + [(13, 7), (13, 8)]),
                   ('n', rect(14, 6, 14, 9)), ('o', [(9, 7), (10, 7)]), ('y', [(9, 5), (10, 5)]),
                   (lens, rect(1, 6, 1, 9)), ('w' if lens != PALETTE['d'] else 'l', [(1, 6)]))
    if beam:
        draw = ImageDraw.Draw(image)
        for x, y in ((1, 3), (0, 2), (2, 2), (1, 12), (0, 13), (2, 13)):
            draw.point((x, y), fill=PALETTE['Y'])
    return image


def uv_lamp():
    """Portable inspection lamp with a broad UV tube and a folding grip."""
    return sketch(('D', rect(1, 2, 14, 6)), ('g', rect(2, 2, 12, 2)),
                  ('p', rect(2, 3, 13, 5)), ((228, 202, 249), rect(3, 4, 11, 4)),
                  ('P', rect(4, 5, 12, 5)), ('l', [(2, 3), (13, 3)]),
                  ('g', rect(8, 7, 10, 8)), ('d', rect(7, 9, 9, 12)),
                  ('D', rect(6, 12, 8, 13)), ('P', [(8, 9)]),
                  ('n', rect(5, 14, 10, 14)), ('g', rect(5, 13, 7, 13)))


def room_key():
    """A brass room key, its bow pierced."""
    bow = [p for p in disc(7.5, 4, 3.6) if p not in {(7, 4), (8, 4), (7, 3), (8, 3)}]
    shaft = rect(7, 7, 8, 14)
    bit = rect(9, 10, 10, 10) + rect(9, 12, 9, 13)
    return sketch(('y', bow + shaft + bit), ('Y', [(5, 2), (6, 1), (5, 3), (7, 7), (7, 8), (7, 9)]),
                  ('O', [(10, 5), (9, 6), (8, 10), (8, 11), (8, 12), (8, 13), (8, 14), (10, 10), (9, 13)]))


def batteries():
    """A dry cell with its copper cap."""
    return sketch(('n', rect(5, 4, 10, 13)), ('O', rect(5, 4, 10, 6)), ('y', [(5, 4), (6, 4), (5, 5), (6, 5)]),
                  ('l', rect(7, 2, 8, 3)), ('g', [(6, y) for y in range(7, 14)]), ('D', [(10, y) for y in range(7, 14)]),
                  ('Y', [(8, 9), (7, 10), (8, 10), (9, 10), (8, 11)]))


def tag():
    """A florist's card on a string."""
    return sketch(('t', rect(3, 5, 12, 13)), ('T', [(12, y) for y in range(6, 14)] + [(x, 13) for x in range(4, 13)]),
                  ('w', [(4, 6), (5, 6)]), ('o', [(7, 7), (8, 7)]), ('k', [(9, 4), (10, 3), (10, 2), (11, 1)]),
                  ('g', rect(5, 10, 10, 10) + rect(5, 12, 8, 12)), ('r', [(10, 12)]))


def leather():
    """A rolled leather strap, its buckle end hanging free."""
    roll = disc(5.5, 8.5, 4.2)
    tail = [(x, y) for x in range(8, 15) for y in (11, 12, 13)]
    layers = [('k', roll + tail), ('K', ring(5.5, 8.5, 2.4, 1.2) + [(x, 13) for x in range(8, 15)]),
              ('T', [(3, 5), (4, 5), (5, 4), (6, 4), (2, 6)] + [(x, 11) for x in range(9, 14)]),
              ('m', [(5, 8), (6, 9)]), ('l', [(14, 10), (15, 10), (15, 11), (15, 12), (15, 13), (14, 14), (13, 14)]),
              ('K', [(11, 12), (12, 12)])]
    return sketch(*layers)


def spool(thread, light, dark):
    """A wooden spool wound with thread, its loose end trailing."""
    return sketch(('T', rect(4, 2, 11, 3) + rect(4, 12, 11, 13)), ('k', [(x, 3) for x in range(4, 12)] + [(x, 13) for x in range(4, 12)]),
                  (thread, rect(5, 4, 10, 11)), (light, [(6, y) for y in range(4, 12)]),
                  (dark, [(x, y) for y in (5, 8, 11) for x in range(7, 11)] + [(10, y) for y in range(4, 12)]),
                  (thread, [(4, 6), (3, 7), (2, 8), (2, 9), (3, 10), (2, 11), (1, 12)]))


def coin():
    """A large copper coin."""
    return sketch(('y', disc(7.5, 8, 4.6)), ('O', ring(7.5, 8, 4.6, 3.4)), ('Y', [(5, 5), (6, 4), (4, 6), (6, 6), (5, 7)]),
                  ('k', [(10, 11), (11, 10), (9, 12)]))


def compass():
    """A brass pocket compass with its needle."""
    return sketch(('y', disc(7.5, 8.5, 6) + rect(7, 1, 8, 2)), ('O', ring(7.5, 8.5, 6, 5) + [(8, 1), (8, 2)]),
                  ('w', disc(7.5, 8.5, 4.4)), ('l', ring(7.5, 8.5, 4.4, 3.6)),
                  ('r', [(8, 7), (9, 6), (10, 5)]), ('D', [(7, 9), (6, 10), (5, 11)]), ('n', [(7, 8), (8, 8)]),
                  ('Y', [(4, 4), (3, 5)]))


def whistle():
    """A red pea whistle on a ring."""
    return sketch(('r', disc(6, 9.5, 3.6) + rect(8, 6, 14, 8)), ('R', [(x, 12) for x in range(4, 9)] + [(9, 11)] + [(x, 8) for x in range(10, 15)]),
                  ('P', [(4, 7), (5, 7), (3, 8)] + [(x, 6) for x in range(9, 14)]), ('o', [(7, 7), (8, 7)]),
                  ('l', [(1, 6), (2, 5), (1, 7)]), ('w', [(4, 8)]))


def record():
    """A dark wax disc; its grooves catch the light."""
    return sketch(('n', disc(7.5, 7.5, 7)), ('D', ring(7.5, 7.5, 5.6, 5) + ring(7.5, 7.5, 3.9, 3.3)),
                  ('d', [(3, 4), (4, 3), (5, 2), (2, 5), (11, 12), (12, 11)]), ('g', [(4, 4)]))


def paint_tin():
    """A tin of white stage paint, a drip running down its side."""
    return sketch(('g', [(3, 3), (2, 2), (3, 1)] + [(x, 0) for x in range(4, 12)] + [(12, 1), (13, 2), (12, 3)]),
                  ('l', rect(3, 5, 12, 14)), ('w', rect(3, 3, 12, 5) + [(5, 6), (5, 7), (5, 8), (6, 6), (4, 6)]),
                  ('g', [(12, y) for y in range(6, 15)] + [(x, 14) for x in range(4, 13)]), ('d', [(8, 9), (9, 9), (10, 9), (8, 11), (9, 11)]),
                  ('g', [(x, 5) for x in range(6, 13)]), ('d', [(x, 6) for x in range(7, 12)]))


def coat():
    """A rehearsal coat on its hanger: violet wool, brass buttons."""
    deep, light = (60, 30, 72), (214, 150, 222)
    body = rect(4, 3, 11, 14) + rect(2, 5, 3, 13) + rect(12, 5, 13, 13)
    return sketch(('g', [(7, 0), (8, 0), (8, 1), (6, 2), (9, 2)]), ('p', body), (deep, [(7, y) for y in range(5, 15)] + rect(2, 11, 3, 13) + rect(12, 11, 13, 13)),
                  ('P', [(5, 3), (6, 3), (6, 4), (9, 3), (10, 3), (9, 4)] + [(4, y) for y in range(5, 10)]),
                  (light, [(5, 4), (10, 4)]), ('y', [(8, 6), (8, 9), (8, 12)]), ('O', [(5, 11), (10, 11)]))


def viewer(with_lens=False, with_film=False):
    image = drawn([
        '................', '................', '.....oooooo.....', '...ooKKKKKKoo...', '..oTKmmnnmmKTo..', '..oKnnDDDDnnKo..', '..oKDDDnnDDnKo..', '..okKnnnnnnKKo..',
        '...okKKKKKKko...', '...okKKoomMKo...', '...okkKKKKMKo...', '...oKkkKKKmKo...', '....oKKkkKmo....', '.....oooooo.....', '................', '................'])
    if with_lens:
        image = paint(image, [(5, 4), (6, 4), (7, 4), (8, 4), (4, 5), (5, 5), (6, 5), (7, 5), (8, 5), (9, 5), (6, 6), (7, 6)], 'B')
        image = paint(image, [(5, 4), (6, 4), (4, 5), (7, 5)], 'c')
    if with_film:
        pen = ImageDraw.Draw(image)
        pen.rectangle((0, 9, 15, 12), fill=PALETTE['o'])
        pen.rectangle((1, 10, 4, 11), fill=PALETTE['p'])
        pen.rectangle((7, 10, 14, 11), fill=PALETTE['p'])
        for x in (1, 3, 8, 11, 14):
            pen.point((x, 9), fill=PALETTE['t'])
        pen.point((11, 11), fill=PALETTE['P'])
    return image


CLASS_PHOTO = ['................', 'oooooooooooooooo', 'owwwwwwwwwwwwwwo', 'owDDDDDDDDDDDDwo', 'owDttDDttDDttDwo', 'owDttDDttDDttDwo', 'owDggDDggDDggDwo', 'owDggDDggDDggDwo',
               'owDDDDDDDDDDDDwo', 'owDttDDttDDttDwo', 'owDttDDttDDttDwo', 'owDllDDllDDllDwo', 'owDllDDllDDllDwo', 'owwwwwwwwwwwwwwo', 'oooooooooooooooo', '................']


def class_photo(complete):
    """Freddy's class photo. The child on the right of the front row was cut
    out; once the face is back, the sailor collar sets him apart."""
    image = drawn(CLASS_PHOTO)
    for x in (11, 12):
        for y in (9, 10, 11):
            image.putpixel((x, y), PALETTE[('t' if y < 11 else 'b')] + (255,) if complete else (0, 0, 0, 0))
        if complete:
            image.putpixel((x, 12), PALETTE['B'] + (255,))
    if complete:
        image.putpixel((11, 11), PALETTE['w'] + (255,))
    return image


def rect(x0, y0, x1, y1):
    return [(x, y) for x in range(x0, x1 + 1) for y in range(y0, y1 + 1)]


def sketch(*layers):
    """Paints palette letters (or raw colours) over point lists, then traces
    the dark outline around every painted pixel."""
    image = Image.new('RGBA', (16, 16))
    for key, points in layers:
        for x, y in points:
            image.putpixel((x, y), (PALETTE[key] if isinstance(key, str) else key) + (255,))
    out = image.copy()
    for y in range(16):
        for x in range(16):
            if image.getpixel((x, y))[3] == 0 and any(
                    0 <= x + dx < 16 and 0 <= y + dy < 16 and image.getpixel((x + dx, y + dy))[3] for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                out.putpixel((x, y), PALETTE['o'] + (255,))
    return out


def bouquet(card):
    flowers = []
    for cx, cy in ((5, 4), (8, 2), (11, 4), (6, 7), (10, 7)):
        flowers += [(cx, cy), (cx - 1, cy), (cx + 1, cy), (cx, cy - 1), (cx, cy + 1)]
    layers = [('E', [(7, 9), (7, 10), (6, 11), (6, 12), (8, 9), (8, 10), (8, 11), (8, 12), (9, 10), (10, 11), (10, 12), (7, 13), (9, 13)]),
              ('w', flowers), ('l', [(cx + 1, cy + 1) for cx, cy in ((5, 4), (8, 2), (11, 4), (6, 7), (10, 7))]),
              ('r', [(5, 4), (8, 2), (11, 4), (6, 7), (10, 7)]), ('P', rect(6, 10, 10, 10)), ('p', [(7, 11), (9, 11)])]
    if card:
        layers += [('t', rect(11, 10, 13, 12)), ('T', [(13, 12), (12, 12)]), ('R', [(12, 11)])]
    return sketch(*layers)


def clapper(laced):
    layers = [('g', [(7, 3), (8, 3), (6, 4), (9, 4), (7, 5), (8, 5)]), ('y', rect(7, 6, 8, 11) + rect(6, 12, 9, 14)),
              ('Y', [(7, y) for y in range(6, 12)] + [(6, 12), (7, 12)]), ('O', [(8, 14), (9, 14), (9, 13)])]
    if laced:
        layers += [('k', [(6, 2), (5, 1), (6, 0), (9, 2), (10, 1), (9, 0), (7, 0), (8, 0)]), ('K', [(10, 2), (11, 3), (12, 4), (12, 5), (13, 6)])]
    return sketch(*layers)


def print_face(x, y):
    """Émile frowning on sepia paper, with his top-left corner at x, y."""
    return [('T', rect(x, y, x + 7, y + 7)), ('t', rect(x + 2, y + 2, x + 5, y + 5)), ('K', rect(x + 1, y, x + 6, y + 1) + [(x + 2, y + 3), (x + 5, y + 3), (x + 3, y + 5), (x + 4, y + 5)]),
            ('k', rect(x + 1, y + 6, x + 6, y + 7))]


def frame_layers(inner):
    return [('y', rect(1, 1, 14, 14)), ('Y', [(x, 1) for x in range(1, 14)] + [(1, y) for y in range(1, 14)]), ('O', [(x, 14) for x in range(2, 15)] + [(14, y) for y in range(2, 15)]),
            ('n', rect(3, 3, 12, 12)), *inner]


def headset(plug):
    layers = [('D', [(4, 4), (5, 3), (6, 2), (7, 2), (8, 2), (9, 2), (10, 3), (11, 4), (3, 5), (12, 5)]), ('g', [(6, 2), (7, 2)]),
              ('n', rect(2, 6, 4, 10) + rect(11, 6, 13, 10)), ('D', [(4, 7), (4, 8), (4, 9), (11, 7), (11, 8), (11, 9)]),
              ('r', [(3, 7), (3, 9), (12, 7), (12, 9)]), ('g', [(12, 11), (12, 12), (13, 13)])]
    layers += [('n', rect(12, 14, 13, 15)), ('y', [(14, 15)])] if plug else [('O', [(13, 14)])]
    return sketch(*layers)


def build():
    compass_case = compass()
    holed = paint(coin(), [(7, 7), (8, 7), (7, 8), (8, 8)], 'o')
    reel = ['................', '.....oooooo.....', '....ollllllo....', '...olnnllnnlgo..', '..olnnnllnnnlgo.', '..olnnollonnlgo.', '..ollllooolllgo.',
            '..olnnolllonnlgo', '..olnnnllnnnlgo.', '...olnnllnnlgo..', '....oggggggo....', '.....oooooo.....', '................', '................', '................', '................']
    reel = [r[:16].ljust(16, '.') for r in reel]
    full = [r.replace('n', 'm') for r in reel]
    return {
        'bedroomKey': room_key(),
        'blancBadge': drawn([
            '................', '...oooooooooo...', '..ollllllllllo..', '..olwllyylllgo..', '..olllyYYyllgo..', '..olyyYYYYyygo..', '..ollyYYYYylgo..', '..ollyYllYylgo..',
            '..olllllllllgo..', '..olllRRRRllgo..', '...olllllllgo...', '....ollllggo....', '.....ollggo.....', '......oggo......', '.......oo.......', '................']),
        'uvLamp': uv_lamp(),
        'battery': batteries(),
        'contactPlate': drawn([
            '................', 'ooooooooooooooo.', 'ottttttttttttto.', 'otDDDtDDDtDDDto.', 'otDcDtDwDtDcDto.', 'otDDDtDDDtDDDto.', 'ottttttttttttto.', 'otDDDtDDDtDDDto.',
            'otDwDtDcDtDwDto.', 'otDDDtDDDtDDDto.', 'ottttttttttttto.', 'otDDDtDDDtwwwto.', 'otDcDtDwDtwwwto.', 'otDDDtDDDtwwwto.', 'otttttttttttTTo.', 'ooooooooooooooo.']),
        'emptyTorch': flashlight(PALETTE['d']),
        'litTorch': flashlight(PALETTE['Y'], beam=True),
        'holedClassPhoto': class_photo(False),
        'wholeClassPhoto': class_photo(True),
        'cutOutFace': drawn([
            '................', '................', '................', '.....oooooo.....', '....oDDDDDDo....', '...oDDmmmmDDo...', '...oDmmttmmDo...', '...oDmttttmDo...',
            '...oDtottotDo...', '...oDttttttDo...', '...oDDtRRtDDo...', '...oDwbwwbwDo...', '....obbbbbbo....', '.....oooooo.....', '................', '................']),
        'bouquetWithoutCard': bouquet(False),
        'liseBouquet': bouquet(True),
        'bouquetCard': tag(),
        'bellClapper': clapper(False),
        'strappedClapper': clapper(True),
        'leatherStrap': leather(),
        'emptyFrame': sketch(*frame_layers([])),
        'emilePrint': sketch(('w', rect(2, 1, 13, 14)), ('l', [(13, y) for y in range(2, 15)] + [(x, 14) for x in range(3, 14)]), *print_face(4, 3), ('g', rect(4, 12, 11, 12))),
        'emilePortrait': sketch(*frame_layers(print_face(4, 4))),
        'mendedHeadset': headset(False),
        'watchHeadset': headset(True),
        'switchboardPlug': sketch(('Y', rect(7, 1, 8, 3)), ('n', rect(7, 4, 8, 4)), ('y', rect(7, 5, 8, 6)), ('D', rect(6, 7, 9, 12)), ('g', [(6, y) for y in range(7, 13)]),
                                 ('n', rect(7, 13, 8, 15))),
        'redPaperClip': drawn([
            '................', '................', '.....oooooo.....', '....orrrrrro....', '...orRooooRro...', '...orooooooRo...', '...oro.orro.ro..'[:16], '...oro.oro.oro..',
            '...oro.oro.oro..', '...oro.oro.oro..', '...oro.ooo.oro..', '...oro.....oro..', '...oRroooooRro..'[:16].ljust(16, '.'), '....oRRRRRRro...', '.....oooooooo...', '................']),
        'blueThread': spool('b', 'c', 'B'),
        'corkNose': drawn([
            '................', '................', '................', '.....oooooo.....', '....oTTTTTko....', '...oTtTTkTTko...', '...oTTTTTTkko...', '...oTkTTTkTko...',
            '...oTTTkTTkKo...', '...okTTTTkKKo...', '....okkKkKKo....', '.....oooooo.....', '................', '................', '................', '................']),
        'emileNegative': drawn([
            '................', '................', '................', 'oooooooooooooooo', 'oKtKtKtKtKtKtKKo', 'oKKKKKKKKKKKKKKo', 'oKkkkkKKkkkkKKko', 'oKkTkkKKkTkkKKko',
            'oKkTTkKKkTTkKKko', 'oKkkkkKKkkkkKKko', 'oKKKKKKKKKKKKKKo', 'oKtKtKtKtKtKtKKo', 'oooooooooooooooo', '................', '................', '................']),
        'holedSou': holed,
        'hangingSou': paint(paint(holed, [(7, 3), (7, 2), (8, 1), (9, 1), (10, 2), (10, 3), (9, 4)], 'b'), [(8, 2)], 'B'),
        'crackedCompass': paint(compass_case, [(5, 7), (6, 8), (7, 8), (8, 9), (9, 10), (10, 10)], 'o'),
        'strappedCompass': paint(paint(compass_case, [(5, 7), (6, 8), (7, 8), (8, 9), (9, 10), (10, 10)], 'o'),
                                  [(x, 9) for x in range(1, 15)] + [(0, 9), (15, 9), (1, 10), (14, 10)], 'r'),
        'carvedFloat': drawn([
            '........o.......', '.......oko......', '.......oko......', '......okkko.....', '.....orwrrRo....', '....orwrrrrRo...', '....oyyyyyyOo...', '....oyyyyyyOo...',
            '....obbbbbbBo...', '....obbbbbbBo...', '.....okkkkKo....', '......okKo......', '.......oKo......', '.......oKo......', '........o.......', '................']),
        'redRibbon': drawn([
            '................', '................', '..oo.......oo...', '.orro.....orro..', '.orrro...orrRo..', '.orrrRoooRrrRo..', '.orrrRrrrRrrRo..', '.orrRRrrRRRrRo..',
            '..ooRoRRoRoRo...', '....oRoooRo.....', '...oRo...oRo....', '...oRo....oRo...', '..oRo.....oRo...', '..ooo......ooo..', '................', '................']),
        'whistle': whistle(),
        'lakeTape': drawn([
            '................', '................', '.....oooooo.....', '....oKKKKKKo....', '...oKmmmmmmKo...', '..oKmKKKKKKmKo..', '..oKmKooooKmKo..', '..oKmKo..oKmKo..',
            '..oKmKooooKmKoo.', '..oKmKKKKKKmKKKo', '...oKmmmmmmKmKo.', '....oKKKKKKoooKo', '.....oooooo..oKo', '..............oo', '................', '................']),
        'emptyReel': drawn(reel),
        'lakeReel': drawn(full),
        'waxDisc': paint(paint(record(), [(6, 6), (7, 6), (8, 6), (9, 6), (6, 7), (9, 7), (6, 8), (9, 8), (6, 9), (7, 9), (8, 9), (9, 9)], 'r'),
                             [(7, 7), (8, 8)], 'R'),
        'wholeTicket': ticket(True, True),
        'sunHalfTicket': ticket(True, False),
        'moonHalfTicket': ticket(False, True),
        'stageWhite': paint_tin(),
        'rehearsalCoat': coat(),
        'posterMagnet': drawn([
            '................', '......oooo......', '.....olggoo.....', '.....og..do.....', '.....oldoDo.....', '.....ooccoo.....', '....oorrrroo....', '...orrwrrrrRo...',
            '..orrrrrrrrRRo..', '..orrrrrrRRRRo..', '..olllllllgggo..', '...ogggggggdo...', '....oooooooo....', '................', '................', '................']),
        'bootLace': drawn([
            '................', '....ooooo.......', '...oTtttko......', '..otko.oko......', '..oto..oTo..oo..', '..oTo.oTko.olgo.', '...okokko.otko..', '....okko.otko...',
            '....oTo.otko....', '...oTko.oko.....', '...oko..oTko....', '..olgo...oTtoo..', '..ogo.....okkTo.', '...o.......oggo.', '............oo..', '................']),
        'magnetOnLace': drawn([
            '....oooo........', '...ottkko.......', '...oko.oto......', '....o..oTo......', '......oTko......', '.....oTko.......', '.....okko.......', '.....ogkgo......',
            '.....odoDo......', '....oorrrroo....', '...orrwrrrrRo...', '..orrrrrrrrRRo..', '..olllllllgggo..', '...ogggggggdo...', '....oooooooo....', '................']),
        'cardboardSleeve': viewer(),
        'glassLens': drawn([
            '................', '................', '.....oooooo.....', '...oollllgggoo..', '..olwwccbBBggo..', '..olwcbbbbBBgo..', '..ogcbbbbbbBgo..', '..ogbbbbbbBBdo..',
            '...ogbbbbBBdo...', '...oggbBBBddo...', '....odgggddo....', '.....oooooo.....', '................', '................', '................', '................']),
        'viewer': viewer(with_lens=True),
        'loadedViewer': viewer(with_lens=True, with_film=True),
        'shortCord': drawn([
            '................', '.....ooooo......', '....obcccbo.....', '...obbo.occo....', '...obo...obo....', '...obo...obo....', '...occo.obbo....', '....obcccco.....',
            '...obbo..obbo...', '..obbo....obbo..', '..oDDo....oDDo..', '..oggo....oggo..', '...olo....olo...', '...ogo....ogo...', '....o......o....', '................']),
        'plugAdapter': drawn([
            '................', '................', '......oooo......', '.....ogllgo.....', '.....ooggoo.....', '.....oDggDo.....', '.....oDDnDo.....', '.....oggggo.....',
            '......oyyo......', '......oYYo......', '......oOOo......', '......oYYo......', '......oyyo......', '.......oo.......', '................', '................']),
        'patchCord': drawn([
            '................', '.....ooooo......', '....obcccbo.....', '...obbo.occo....', '...obo...obo....', '...occo..obo....', '....obcccbbo....', '...obbo..obbo...',
            '..obbo...ogllo..', '..oDDo...oDDDo..', '..oggo...ogdgo..', '...olo....oYyo..', '...ogo....oOOo..', '....o.....oYyo..', '...........oo...', '................']),
        'mute': drawn([
            '................', '................', '..........ooo...', '.........owwo...', '.....oooowRwo...', '....oEEEEowwo...', '...oEGGGEEooo...', '...oEGEEEEEo....',
            '...oEEEEEEEo....', '...oEEoooEEo....', '...oEEo.oEEo....', '...oEEo.oEEo....', '...oEEo.oEEo....', '...oMMo.oMMo....', '....oo...oo.....', '................']),
    }


if __name__ == '__main__':
    argparse.ArgumentParser(description=__doc__).parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    for name, image in build().items():
        image.save(OUT / f'{name}.png', optimize=True)
