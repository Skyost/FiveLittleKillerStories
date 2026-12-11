"""Rooms of the radio tale, keyed by their stable story location."""
import random

from .tiles import FLOOR, HEIGHT, WALL_TOP, interior
from .scenery import (
    accent,
    room_tone,
    cabinet,
    chair,
    crate,
    dials,
    door,
    hanging_lamp,
    hide,
    light,
    outdoors,
    plan,
    resident,
    shelf,
    silhouette,
    spot,
    table,
    tubes,
    water,
    window,
)


def _far_shore(room):
    """The opposite shore of Bluestock and a broken trail of moonlight."""
    d = room.draw
    c = room.tone
    rng = random.Random(72)
    silhouette(room, 'full_moon', 44, 44, 8)
    d.ellipse((46, 13, 74, 41), fill=c(10))
    for x, y, r in ((51, 24, 3), (55, 19, 2), (64, 34, 3), (69, 28, 1)):
        d.ellipse((x - r, y - r, x + r, y + r), fill=c(9))
    for x, y, width in ((21, 33, 37), (38, 35, 29), (64, 39, 38), (221, 28, 40)):
        d.line((x, y, x + width, y), fill=c(5))
    d.polygon([(0, 40), (58, 64), (92, 48), (135, 62), (190, 43), (211, 52),
               (261, 29), (306, 56), (338, 42), (340, 72), (0, 72)], fill=c(3))
    d.polygon([(0, 52), (66, 66), (98, 57), (155, 67), (212, 56), (234, 60),
               (280, 46), (334, 57), (334, 72), (0, 72)], fill=c(2))
    for x in range(0, 341, 3):
        h = rng.randrange(3, 10) + (9 if x < 36 or 247 < x < 288 else 0)
        d.polygon([(x - 3, 72), (x, 72 - h), (x + 3, 72)], fill=c(1))
    water(room, 72, FLOOR - 1, 2)
    for x in (94, 103, 169, 178, 184, 231, 298):
        d.rectangle((x, 67, x + 5, 71), fill=c(0))
        d.polygon([(x - 1, 67), (x + 2, 64), (x + 6, 67)], fill=c(0))
        d.line((x + 2, 69, x + 3, 69), fill=accent(4))
        for y in range(73, 82, 3):
            offset = x + rng.randrange(-1, 3)
            d.line((offset, y, offset + 2, y), fill=accent(2 if y == 73 else 1))
    for y in range(73, FLOOR, 2):
        x = 60 + rng.randrange(-8, 9)
        reach = rng.randrange(3, 12)
        d.line((x - reach, y, x + reach, y), fill=c(rng.randrange(5, 9)))


def _station(room):
    """Two lit windows over the jetty, three in the water below."""
    d = room.draw
    c = room.tone
    d.rectangle((330, 20, 448, FLOOR - 1), fill=c(4))
    for y in range(22, FLOOR, 5):
        d.line((330, y, 448, y), fill=c(3))
    for x in (330, 392, 435):
        d.rectangle((x, 20, x + 3, FLOOR - 1), fill=c(2))
        d.line((x, 20, x, FLOOR - 1), fill=c(6))
    d.polygon([(320, 22), (388, 2), (455, 22)], fill=c(2))
    d.line((318, 22, 388, 1, 452, 21), fill=c(7), width=2)
    d.line((320, 22, 448, 22), fill=c(0), width=3)
    for y in (11, 14, 17):
        d.line((379, y, 396, y), fill=c(4))
    d.line((316, FLOOR, 330, HEIGHT), fill=c(0), width=2)
    d.line((316, FLOOR, 321, 86, 330, 80, 361, 80, 361, 57), fill=c(1))
    for x in (346, 372):
        d.rectangle((x - 2, 32, x + 14, 52), fill=c(1))
        d.rectangle((x, 34, x + 12, 50), fill=accent(3))
        d.rectangle((x, 34, x + 12, 39), fill=accent(4))
        d.line((x + 6, 34, x + 6, 50), fill=c(2))
        d.line((x, 40, x + 12, 40), fill=c(2))
        d.line((x - 3, 52, x + 15, 52), fill=c(8))
    # Inverted panes break up in the ripples. Only the third has an occupant.
    for index, x in enumerate((346, 372, 398)):
        for y in range(120, HEIGHT):
            row = y - 120
            if row in (3, 14, 20):
                continue
            left = x + (0, 1, 0, -2, 0, 2)[row % 6]
            for dx in range(13):
                if index == 2:
                    shadow = (dx - 6)**2 + (row - 10)**2 < 13 or (row < 8 and 2 <= dx <= 9)
                    mic = dx == 11 and row < 11 or dx == 10 and 8 <= row <= 10
                    if shadow or mic:
                        continue
                elif dx == 6 or row == 12:
                    continue
                d.point((left + dx, y), fill=accent((2 if index == 2 else 1) + (row % 4 == 0)))
    door(room, 1, 412, 'hatch')
    light(room, 358, 42, 40)
    spot(room, 'window', 372, 26, (342, 30, 388, 53, 341, 119, 415, 144))


def radio_pier():
    room = plan(outdoors(448, 'boards'), 40, weather='spray')
    d = room.draw
    c = room.tone
    _far_shore(room)
    # Mooring rope, planks and wet pilings.
    for x in range(8, 330, 80):
        if x < 248:
            d.line((x, 86, x + 23, 94, x + 47, 96, x + 80, 86), fill=c(6))
        d.rectangle((x - 3, 82, x + 3, 111), fill=c(2), outline=c(1))
        d.line((x - 3, 82, x + 3, 82), fill=c(7))
        for y in (86, 88, 90):
            d.line((x - 3, y, x + 3, y), fill=c(6))
    for x in range(0, room.width, 14):
        d.line((x + 1, 112, x + 12, 112), fill=c(7))
        d.point((x + 2, 114), fill=c(1))
    _station(room)
    # The metal reel on its crate, with three spokes and a hollow hub.
    crate(room, 48, 28, 18)
    # The enamel plate lists the three channels in calling order.
    d.rectangle((138, 50, 142, FLOOR - 1), fill=c(5))
    d.line((138, 60, 138, FLOOR - 1), fill=c(7))
    d.rectangle((124, 44, 156, 66), fill=c(9), outline=c(3))
    d.rectangle((126, 46, 154, 64), outline=c(6))
    for y, digits, end in ((47, '111001111100111', 148), (53, '101101111001001', 143), (59, '111100111101111', 151)):
        for i, bit in enumerate(digits):
            if bit == '1':
                d.point((129 + i % 3, y + i // 3), fill=c(1))
        d.line((135, y + 2, end, y + 2), fill=c(3))
    spot(room, 'plate', 140, 38, (124, 44, 156, 66))
    with hide(room, 222, 44, 'duck') as front:
        crate(front, 196, 26, 22)
        crate(front, 222, 22, 16)
    # Five knife marks cut into the buoy's orange band.
    d.ellipse((288, 81, 298, 91), outline=c(9), width=2)
    d.ellipse((281, 86, 305, 111), fill=c(8), outline=c(1))
    d.ellipse((282, 86, 302, 106), fill=c(10))
    d.ellipse((287, 88, 294, 91), fill=c(11))
    d.rectangle((282, 95, 304, 101), fill=accent(2))
    for x in range(287, 302, 3):
        d.line((x, 96, x - 1, 100), fill=accent(0))
    spot(room, 'buoy', 293, 75, (281, 81, 306, 112))
    room.meta['pickup'] = ('spool', room.image.copy())
    d.ellipse((53, 80, 67, 94), fill=c(8), outline=c(11))
    for x, y in ((60, 83), (56, 89), (64, 89)):
        d.ellipse((x - 1, y - 1, x + 1, y + 1), fill=c(2))
    d.rectangle((59, 86, 61, 88), fill=c(11))
    d.point((60, 87), fill=c(1))
    spot(room, 'spool', 60, 74)
    return room


def radio_booth():
    room = plan(interior(352, 'planks', 4), 40)
    d = room.draw
    door(room, 0, 28, 'hatch')
    d.rectangle((70, FLOOR, 130, FLOOR + 3), fill=room_tone(room, 2))
    d.line((72, FLOOR + 1, 128, FLOOR + 2), fill=room_tone(room, 8))
    spot(room, 'tape', 100, 100)
    # Call board with three lamps, the deck beneath, the mended headphones.
    d.rectangle((150, 40, 204, 70), fill=room_tone(room, 3))
    for x in (160, 177, 194):
        d.ellipse((x - 4, 46, x + 4, 54), fill=accent(2))
        d.rectangle((x - 2, 58, x + 2, 64), fill=room_tone(room, 8))
    spot(room, 'switch', 177, 34, (150, 40, 204, 70))
    table(room, 146, 284, 94, 5)
    d.rectangle((212, 82, 262, 94), fill=room_tone(room, 2))
    for x in (222, 250):
        d.ellipse((x - 6, 83, x + 6, 93), fill=room_tone(room, 6))
        d.ellipse((x - 2, 86, x + 2, 90), fill=room_tone(room, 1))
    d.arc((160, 87, 176, 101), 180, 360, fill=accent(2))
    spot(room, 'deck', 236, 72, (212, 82, 262, 94))
    light(room, 177, 50, 40)
    with hide(room, 175, 40, 'duck') as front:
        front.draw.rectangle((150, 98, 200, FLOOR - 1), fill=room_tone(front, 2))
    door(room, 2, 324, 'panel')
    # The duty headset on its hook, its cord cut short.
    d.point((120, 54), fill=room_tone(room, 9))
    d.arc((112, 54, 128, 70), 180, 360, fill=room_tone(room, 8), width=2)
    d.rectangle((110, 62, 114, 70), fill=room_tone(room, 3))
    d.rectangle((126, 62, 130, 70), fill=room_tone(room, 3))
    d.point((111, 64), fill=accent(2))
    d.point((129, 64), fill=accent(2))
    d.line((128, 70, 132, 78), fill=room_tone(room, 6))
    spot(room, 'headset', 120, 46, (108, 50, 134, 80))
    return room


def radio_archives():
    room = plan(interior(448, 'planks', 3), 40, dark=True)
    d = room.draw
    door(room, 1, 28, 'panel')
    # Card drawers, then the wavy boxes of tapes.
    cabinet(room, 62, 112, 70, 4, 3, 5)
    spot(room, 'catalog', 87, 62)
    with hide(room, 146, 44, 'sidestep') as front:
        for px in (121, 169):
            front.draw.rectangle((px, 34, px + 2, FLOOR - 1), fill=room_tone(front, 4))
        for y in (48, 70, 92):
            shelf(front, 122, 170, y, [(10, 12, 6), (10, 13, 7), (10, 12, 5), (10, 11, 6)])
        front.draw.rectangle((122, 108, 170, 110), fill=room_tone(front, 5))
        front.draw.ellipse((132, 98, 146, 108), fill=room_tone(front, 8))
    spot(room, 'voices', 139, 86)
    # The diffusion cabinet with its three dials.
    d.rectangle((196, 64, 252, FLOOR - 1), fill=room_tone(room, 5))
    dials(room, 202, 70, 246, 84, 3, 3)
    for y in range(90, FLOOR - 6, 9):
        d.rectangle((202, y, 246, y + 6), outline=room_tone(room, 3))
    spot(room, 'cabinet', 224, 56, (196, 64, 252, 110))
    hanging_lamp(room, 224, 54, 3, WALL_TOP)
    light(room, 224, 60, 34)
    door(room, 3, 300, 'hatch')
    # A card wedged behind the last shelf.
    shelf(room, 340, 398, 70, [(12, 14, 6), (12, 12, 5), (12, 15, 7)])
    d.rectangle((384, 54, 394, 62), fill=room_tone(room, 10))
    spot(room, 'threshold', 389, 46)
    door(room, 6, 420, 'panel')
    resident(room, 'prompter', 344, 3)
    return room


def radio_transmitters():
    room = plan(interior(384, 'tiles', 4), 40, dark=True, lit_by='tune')
    d = room.draw
    door(room, 2, 28, 'hatch')
    shelf(room, 80, 120, 70, [(12, 16, 8), (8, 10, 6)])
    spot(room, 'manual', 94, 58)
    # Cabinets of glowing tubes.
    with hide(room, 162, 44, 'sidestep') as front:
        for x in (140, 196):
            front.draw.rectangle((x, 56, x + 44, FLOOR - 1), fill=room_tone(front, 3))
            front.draw.rectangle((x + 4, 62, x + 40, 84), fill=room_tone(front, 1))
            tubes(front, x + 8, 82, 5)
    light(room, 184, 72, 50)
    # Three geared knobs.
    d.rectangle((232, 70, 292, 94), fill=room_tone(room, 5))
    for x in (244, 262, 280):
        d.ellipse((x - 7, 75, x + 7, 89), fill=room_tone(room, 8))
        d.line((x, 82, x + 4, 76), fill=room_tone(room, 1))
    for x in (251, 269):
        d.line((x, 82, x + 4, 82), fill=room_tone(room, 9))
    d.rectangle((246, 94, 278, FLOOR - 1), fill=room_tone(room, 3))
    spot(room, 'tune', 262, 60, (232, 70, 292, 94))
    door(room, 4, 356, 'hatch')
    return room


def radio_studio():
    room = plan(interior(352, 'damask', 3), 40)
    d = room.draw
    door(room, 3, 28, 'hatch')
    # Slotted acoustic baffles fan out towards the microphones. The glowing
    # tally over the glass can also be read from the far side of the studio.
    for x in range(60, 137, 8):
        d.polygon([(x, 24), (x + 5, 25), (x + 5, 62), (x, 59)], fill=room_tone(room, 5))
        d.line((x + 1, 26, x + 1, 56), fill=room_tone(room, 7))
    d.rectangle((197, 15, 244, 27), fill=room_tone(room, 1))
    d.rectangle((199, 17, 242, 25), fill=accent(1))
    # Three bright bars on either side of the on-air microphone symbol.
    for x in (202, 205, 208, 231, 234, 237):
        d.line((x, 20, x, 22), fill=accent(3))
    d.rounded_rectangle((218, 18, 222, 22), 1, fill=accent(4))
    d.line((220, 22, 220, 24), fill=accent(4))
    table(room, 70, 130, 96, 5)
    d.rectangle((88, 92, 110, 96), fill=room_tone(room, 10))
    spot(room, 'weather', 99, 82)
    # Bay window on the fog, two microphones.
    window(room, 150, 34, 290, 82, moon=True, mullions=3)
    for x in (196, 236):
        d.line((x, 34, x, 68), fill=room_tone(room, 7))
        d.rounded_rectangle((x - 3, 68, x + 3, 78), 3, fill=room_tone(room, 8))
        d.line((x - 2, 72, x + 2, 72), fill=room_tone(room, 4))
    spot(room, 'mic', 216, 58)
    light(room, 220, 66, 50, 'cold')
    with hide(room, 260, 40, 'duck') as front:
        front.draw.rectangle((150, 94, 290, FLOOR - 1), fill=room_tone(front, 2))
    door(room, 5, 324, kind='up')
    # A child's chair facing the second microphone.
    chair(room, 140, tone=5)
    spot(room, 'chair', 144, 82, (134, 88, 156, FLOOR - 1))
    return room


def radio_mast():
    room = plan(outdoors(384, 'boards'), 40, weather='fog')
    d = room.draw
    water(room, 80, FLOOR - 1, 2)
    # The mast through the fog, five stays and the junction box.
    d.line((250, 0, 250, FLOOR - 1), fill=room_tone(room, 7))
    d.line((246, 0, 246, FLOOR - 1), fill=room_tone(room, 6))
    for y in range(4, FLOOR, 10):
        d.line((246, y, 250, y + 10), fill=room_tone(room, 6))
    for i, (x, y) in enumerate(((150, FLOOR - 1), (180, FLOOR - 1), (320, FLOOR - 1), (350, FLOOR - 1), (370, 90))):
        d.line((248, 10 + i * 12, x, y), fill=room_tone(room, 5 if i != 4 else 9))
    d.rectangle((250, 79, 270, 81), fill=room_tone(room, 6))
    d.rectangle((284, 100, 286, FLOOR - 1), fill=room_tone(room, 6))
    d.rectangle((270, 74, 300, 100), fill=room_tone(room, 5))
    dials(room, 274, 78, 296, 88, 2, 3, glow=True)
    spot(room, 'final', 285, 64, (270, 74, 300, 100))
    light(room, 285, 82, 40)
    door(room, 4, 30, kind='down')
    return room


def radio_cutting():
    room = plan(interior(352, 'tiles', 5), 40)
    d = room.draw
    door(room, 2, 28, 'hatch')
    resident(room, 'engineer', 104, 1)
    # Lathe with the wax disc under the raised stylus.
    with hide(room, 190, 44, 'duck') as front:
        front.draw.rectangle((150, 96, 230, FLOOR - 1), fill=room_tone(front, 3))
        front.draw.rectangle((146, 92, 234, 96), fill=room_tone(front, 7))
        front.draw.ellipse((160, 88, 210, 94), fill=room_tone(front, 1))
        front.draw.line((214, 74, 196, 87), fill=room_tone(front, 9))
        front.draw.line((214, 74, 214, 92), fill=room_tone(front, 7))
    shelf(room, 262, 316, 76, [(14, 14, 2), (14, 14, 9), (14, 14, 2)])
    spot(room, 'wax', 185, 78, (160, 86, 211, 96))
    hanging_lamp(room, 190, 60, 4)
    light(room, 190, 68, 40)
    door(room, 7, 324, 'panel')
    return room


def radio_switchboard():
    room = plan(interior(384, 'planks', 4), 40)
    d = room.draw
    door(room, 6, 28, 'panel')
    table(room, 70, 128, 96, 5)
    d.rectangle((86, 92, 106, 96), fill=room_tone(room, 9))
    spot(room, 'calls', 96, 82)
    # The switchboard, cords hanging like black fruit.
    d.rectangle((160, 42, 300, 94), fill=room_tone(room, 5))
    d.rectangle((164, 46, 296, 90), fill=room_tone(room, 2))
    for y in range(52, 88, 9):
        for x in range(170, 292, 10):
            d.ellipse((x, y, x + 3, y + 3), fill=room_tone(room, 8))
    for x in range(176, 290, 24):
        d.arc((x, 82, x + 20, 106), 0, 180, fill=room_tone(room, 1))
        d.ellipse((x + 8, 103, x + 13, 108), fill=room_tone(room, 0))
    d.rectangle((156, 94, 304, 99), fill=room_tone(room, 6))
    spot(room, 'patch', 230, 36, (160, 42, 300, 94))
    light(room, 230, 68, 50)
    with hide(room, 326, 32, 'sidestep') as front:
        cabinet(front, 316, 340, 74, 3, 1, 3)
    door(room, 8, 360, kind='down')
    # A torn cord with a medium plug, hanging from the desk.
    d.line((126, 97, 136, 104), fill=room_tone(room, 6))
    d.rectangle((134, 104, 138, 109), fill=accent(3))
    spot(room, 'jack', 135, 90, (126, 94, 144, 111))
    return room


def radio_hydrophone():
    room = plan(interior(352, 'tiles', 3), 40, dark=True)
    d = room.draw
    door(room, 7, 28, kind='up')
    # A pressure hull, riveted to the floor. The cable from the submerged
    # microphone climbs over the listening window and feeds the recorder.
    for x in (53, 108, 182, 266):
        d.rectangle((x, 16, x + 4, FLOOR - 1), fill=room_tone(room, 4))
        for y in range(22, FLOOR - 2, 14):
            d.point((x + 2, y), fill=room_tone(room, 8))
    d.line([(63, 53), (61, 43), (61, 28), (143, 28), (143, 66)], fill=room_tone(room, 1), width=3)
    d.line([(62, 42), (62, 27), (144, 27), (144, 66)], fill=room_tone(room, 7))
    # Porthole on the lake, still fish.
    d.ellipse((60, 40, 104, 84), fill=room_tone(room, 7))
    d.ellipse((64, 44, 100, 80), fill=room_tone(room, 2))
    for fx, fy in ((74, 56), (86, 66)):
        d.polygon([(fx, fy), (fx + 8, fy - 3), (fx + 8, fy + 3)], fill=room_tone(room, 5))
    # Oscillograph paper and the interval dials.
    d.rectangle((120, 66, 162, 94), fill=room_tone(room, 10))
    d.line([(122, 82), (128, 82), (130, 72), (132, 82), (144, 82), (146, 72), (148, 82), (160, 82)], fill=accent(2))
    d.rectangle((116, 94, 166, FLOOR - 1), fill=room_tone(room, 4))
    spot(room, 'pulse', 141, 56, (120, 66, 162, 94))
    dials(room, 204, 72, 256, 90, 3, 3, glow=True)
    d.rectangle((200, 90, 260, FLOOR - 1), fill=room_tone(room, 4))
    spot(room, 'pulsecode', 230, 60, (204, 72, 256, 90))
    light(room, 230, 78, 34)
    with hide(room, 291, 32, 'duck') as front:
        for y in range(FLOOR - 36, FLOOR, 12):
            front.draw.rounded_rectangle((276, y, 306, y + 10), 4, fill=room_tone(front, 6))
    door(room, 9, 324, 'hatch')
    return room


def radio_messages():
    room = plan(interior(320, 'damask', 4), 40)
    d = room.draw
    door(room, 8, 28, 'panel')
    table(room, 84, 140, 96, 5)
    d.rectangle((102, 91, 120, 96), fill=room_tone(room, 10))
    d.line((102, 91, 111, 94), fill=room_tone(room, 6))
    d.line((120, 91, 111, 94), fill=room_tone(room, 6))
    spot(room, 'envelope', 111, 82)
    # Five pigeonholes; Adrian's has no back.
    for i in range(5):
        x = 176 + i * 16
        d.rectangle((x, 40, x + 14, 60), fill=room_tone(room, 6))
        d.rectangle((x + 2, 42, x + 12, 58), fill=room_tone(room, 0 if i == 4 else 2))
    # A receiver mounted beneath the pigeonholes, with three preset keys.
    d.rectangle((188, 64, 215, 76), fill=room_tone(room, 2), outline=room_tone(room, 6))
    d.rectangle((191, 66, 207, 69), fill=accent(2))
    for x in (191, 197, 203):
        d.rectangle((x, 72, x+3, 74), fill=room_tone(room, 8))
    d.ellipse((209, 69, 213, 73), fill=room_tone(room, 7))
    spot(room, 'restore', 201, 57, (187, 64, 216, 77))
    hanging_lamp(room, 216, 70, 4, 60)
    light(room, 216, 74, 44)
    with hide(room, 282, 40, 'wardrobe') as front:
        front.stamp('wardrobe', 258)
    spot(room, 'letters', 246, 26, (238, 30, 254, 54))
    return room


PALETTE = (
    ['#03080c', '#071119', '#0b1a25', '#112533', '#173142', '#1f3f52', '#2a5064', '#386379', '#4c7a8f', '#6895a8', '#93b6c4', '#cfe2e8'],
    ['#3a1a08', '#7a3810', '#c2621e', '#ee9a3a', '#ffd690'],
)

# What drifts in each room besides its weather; see docs/story-format.md.
AMBIENCE = {
    'pier': ['stars', 'moths'],
    'booth': ['motes'],
    'archives': ['motes'],
    'transmitters': ['sparks'],
    'studio': ['motes'],
    'mast': ['stars', 'sparks'],
    'cuttingRoom': ['motes'],
    'switchboard': ['sparks'],
    'hydrophone': ['drips'],
    'messages': ['motes'],
}

ROOMS = {
    'pier': radio_pier,
    'booth': radio_booth,
    'archives': radio_archives,
    'transmitters': radio_transmitters,
    'studio': radio_studio,
    'mast': radio_mast,
    'cuttingRoom': radio_cutting,
    'switchboard': radio_switchboard,
    'hydrophone': radio_hydrophone,
    'messages': radio_messages,
}
