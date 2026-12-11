"""Rooms of the circus tale, keyed by their stable story location."""
from PIL import Image, ImageDraw, ImageOps
from PIL.ImageColor import getrgb as rgb

from .tiles import FLOOR, ROOT, WALL_TOP, interior
from .scenery import (
    accent,
    room_tone,
    bulbs,
    cabinet,
    chair,
    crate,
    door,
    frame,
    hanging_lamp,
    hide,
    light,
    mannequin,
    mirror,
    outdoors,
    plan,
    poster,
    resident,
    shelf,
    silhouette,
    spot,
    stool,
    table,
    tent,
    window,
)


def _ticket_booth(room):
    """A brass till and a string puppet in the two panes of a travelling booth."""
    d = room.draw
    c = room.tone
    blue = (100, 177, 204, 255)
    d.rectangle((149, 40, 249, 111), fill=c(2))
    for x in range(150, 247, 6):
        d.rectangle((x, 43, x + 4, 109), fill=accent(1))
        d.line((x, 48, x, 109), fill=accent(2))
    d.rectangle((158, 47, 242, 89), fill=c(0), outline=c(8))
    # Gathered curtains and the worn counter.
    for x, side in ((159, 1), (241, -1)):
        d.polygon([(x, 48), (x + side * 16, 48), (x + side * 4, 72),
                   (x + side * 8, 88), (x, 88)], fill=accent(1))
        for dx in (5, 11):
            d.line((x + side * dx, 48, x + side * 2, 72), fill=accent(2))
        d.line((x, 71, x + side * 4, 71), fill=c(9))
    d.rectangle((154, 89, 245, 93), fill=c(4), outline=c(2))
    d.line((154, 89, 245, 89), fill=c(10))
    for x in (154, 208):
        d.rectangle((x, 96, x + 36, 106), fill=accent(0), outline=c(8))
        for offset in (-1, 1):
            d.line((x + 18 + offset * 4, 101, x + 18 + offset * 13, 101), fill=c(7))
        d.polygon([(x + 15, 101), (x + 18, 98), (x + 21, 101), (x + 18, 104)], fill=c(9))

    # Ivory keys, number drum, drawer and crank.
    d.rounded_rectangle((183, 60, 201, 72), 3, fill=c(8), outline=c(5))
    d.rectangle((186, 62, 198, 67), fill=c(1))
    for x in (188, 193):
        d.rectangle((x, 63, x + 3, 66), outline=c(10))
    d.polygon([(180, 69), (203, 69), (207, 79), (176, 79)], fill=c(6))
    for row in range(3):
        for x in range(181 - row, 202 + row, 4):
            d.line((x, 70 + row * 3, x + 1, 70 + row * 3), fill=c(11))
    d.rectangle((175, 79, 208, 88), fill=c(5), outline=c(9))
    d.rectangle((178, 81, 205, 86), fill=c(3), outline=c(7))
    d.line((188, 83, 195, 83), fill=c(10))
    d.line((207, 76, 212, 76, 212, 68), fill=c(8))
    d.ellipse((211, 66, 214, 69), fill=accent(3))
    spot(room, 'till', 192, 53, (170, 57, 215, 91))

    # A jointed little auguste. The strings cross at the left wrist.
    d.line((216, 50, 237, 54), fill=c(8))
    for x, hand in ((217, 218), (227, 227), (235, 236)):
        d.line((x, 52, hand, 72 if hand != 227 else 59), fill=c(5))
    d.rectangle((223, 57, 231, 61), fill=c(4), outline=c(7))
    d.line((221, 61, 233, 61), fill=c(9))
    d.ellipse((222, 62, 232, 71), fill=c(10))
    for x in (225, 229):
        d.line((x, 64, x, 65), fill=c(0))
    d.line((225, 69, 229, 69), fill=c(2))
    d.rectangle((226, 66, 228, 67), fill=accent(2))
    d.line((218, 72, 221, 76, 227, 73, 232, 76, 236, 72), fill=accent(2), width=2)
    d.rectangle((224, 72, 230, 80), fill=accent(2))
    for y in (74, 77):
        d.point((227, y), fill=c(11))
    for x, foot in ((225, 222), (229, 232)):
        d.line((x, 81, foot, 86), fill=c(9), width=2)
        d.line((foot - 1, 87, foot + 2, 87), fill=accent(3), width=2)
    spot(room, 'puppet', 227, 55, (216, 56, 240, 88))

    # Striped canvas, scallops and blue glass bulbs.
    d.line((199, 13, 199, 22), fill=c(9))
    d.polygon([(200, 13), (211, 16), (200, 18)], fill=accent(2))
    for i in range(9):
        x = 145 + i * 12
        fabric, shade = (accent(2), accent(1)) if i % 2 == 0 else (c(10), c(8))
        d.polygon([(199, 20), (x, 41), (x + 12, 41)], fill=fabric)
        d.pieslice((x, 35, x + 11, 48), 0, 180, fill=shade)
        d.line((x, 41, x + 11, 41), fill=c(9))
        d.ellipse((x + 4, 43, x + 7, 46), fill=blue)
        d.point((x + 5, 44), fill=c(11))
    for y in range(53, 89, 9):
        for x in (153, 245):
            d.ellipse((x - 1, y - 1, x + 1, y + 1), fill=blue)
    light(room, 194, 64, 40)


def circus_box():
    room = plan(outdoors(448, 'earth'), 148)
    d = room.draw
    for x in range(-20, room.width, 160):
        silhouette(room, 'thicket', x, FLOOR - 14, 1)
    # Big top far away, and the bunting.
    d.polygon([(250, 84), (330, 30), (410, 84)], fill=room_tone(room, 3))
    for x in range(260, 400, 20):
        d.line((330, 30, x, 84), fill=room_tone(room, 4))
    d.line((330, 30, 330, 20), fill=room_tone(room, 5))
    d.polygon([(330, 20), (340, 23), (330, 26)], fill=accent(2))
    # The caravan on the left, its door open.
    d.rounded_rectangle((8, 40, 96, FLOOR - 10), 10, fill=room_tone(room, 5))
    for y in range(48, 96, 5):
        d.line((9, y, 95, y), fill=room_tone(room, 4))
    d.rounded_rectangle((6, 39, 98, 53), 7, fill=room_tone(room, 3), outline=room_tone(room, 7))
    for x in (14, 74):
        d.rectangle((x, 58, x + 16, 77), fill=room_tone(room, 2), outline=room_tone(room, 8))
        for i in (2, 9):
            d.rectangle((x + i, 60, x + i + 5, 73), fill=room_tone(room, 6))
        d.line((x, 66, x + 16, 66), fill=room_tone(room, 2))
    d.rectangle((8, 81, 96, 83), fill=accent(2))
    d.line((8, 85, 96, 85), fill=room_tone(room, 8))
    for x in (20, 82):
        d.ellipse((x - 8, FLOOR - 18, x + 8, FLOOR - 2), fill=room_tone(room, 2))
        d.ellipse((x - 2, FLOOR - 12, x + 2, FLOOR - 8), fill=room_tone(room, 7))
    door(room, 1, 54, 'panel')
    # Box office with blue bulbs, the puppet in its window and the faded bill.
    poster(room, 108, 46, 132, 80, 9, accent(2))
    spot(room, 'poster', 120, 40, (108, 46, 132, 80))
    _ticket_booth(room)
    bulbs(room, 240, 448, 24, 14, 12)
    with hide(room, 278, 40, 'duck') as front:
        front.stamp('barrel', 262, bottom=FLOOR)
        front.stamp('barrel_open', 284, bottom=FLOOR)
    door(room, 2, 400, 'flap')
    resident(room, 'prompter', 340, 3)
    room.meta['pickup'] = ('coin', room.image.copy())
    d.ellipse((175, 107, 184, 112), fill=room.tone(10), outline=room.tone(8))
    d.line((178, 109, 181, 109), fill=room.tone(1))
    d.line((177, 107, 182, 107), fill=room.tone(11))
    spot(room, 'coin', 179, 100)
    return room


def circus_caravan():
    room = plan(interior(320, 'stripes', 4), 290)
    d = room.draw
    d.rectangle((0, 0, room.width, WALL_TOP), fill=room_tone(room, 1))
    d.pieslice((-20, 8, room.width + 20, 70), 180, 360, fill=room_tone(room, 3))
    # The box on the floor with a coin slot.
    d.rectangle((52, 90, 74, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((58, 90, 68, 92), fill=room_tone(room, 0))
    spot(room, 'photo', 63, 80, (52, 90, 74, 112))
    with hide(room, 114, 40, 'wardrobe') as front:
        front.stamp('wardrobe_wood', 90)
    # The make-up mirror with drying smiles.
    mirror(room, 150, 52, 188, 82, lights=True)
    for x in (156, 168, 180):
        d.arc((x - 4, 66, x + 4, 74), 20, 160, fill=accent(3))
    spot(room, 'diary', 169, 44)
    light(room, 169, 66, 40)
    table(room, 192, 236, 96, 5)
    for i, x in enumerate((198, 210, 222)):
        d.ellipse((x, 91, x + 9, 96), fill=(room_tone(room, 10), accent(3), room_tone(room, 6))[i])
    spot(room, 'palette', 214, 82)
    # Blue thread across the rug.
    d.rectangle((236, FLOOR, 288, FLOOR + 3), fill=accent(1))
    d.line((240, FLOOR + 1, 280, FLOOR + 2), fill=rgb('#5a8acb') + (255,))
    spot(room, 'thread', 262, 100, (237, 109, 288, 115))
    door(room, 0, 292, 'panel')
    # An empty gilt frame waiting for the right portrait.
    d.rectangle((244, 44, 262, 60), fill=accent(3))
    d.rectangle((246, 46, 260, 58), fill=room_tone(room, 2))
    d.point((253, 43), fill=room_tone(room, 9))
    spot(room, 'frame', 253, 36, (242, 40, 264, 62))
    return room


def circus_ring():
    room = plan(tent(448, 4, 6), 40)
    d = room.draw
    door(room, 0, 28, 'flap')
    # Ring curb painted in red and cream.
    for x in range(60, 400, 10):
        d.rectangle((x, FLOOR - 8, x + 9, FLOOR - 1), fill=accent(2) if x // 10 % 2 else room_tone(room, 10))
    # Three stools and the pendulum over them.
    for i, x in enumerate((120, 150, 180)):
        stool(room, x, 14 + i * 3, 6, top=accent(2 + i % 2))
    spot(room, 'stools', 150, 84, (109, 88, 191, 112))
    d.line((210, 0, 230, 56), fill=room_tone(room, 8))
    d.ellipse((226, 54, 236, 64), fill=room_tone(room, 9))
    spot(room, 'pendulum', 231, 44)
    # Carousel of the three performers.
    d.rectangle((282, 52, 322, 56), fill=accent(2))
    d.polygon([(276, 52), (302, 36), (328, 52)], fill=room_tone(room, 8))
    d.line((302, 56, 302, FLOOR - 9), fill=room_tone(room, 9))
    for x in (288, 302, 316):
        d.line((x, 56, x, 72), fill=room_tone(room, 7))
        d.ellipse((x - 4, 72, x + 4, 80), fill=room_tone(room, 10))
    spot(room, 'rehearse', 302, 30, (276, 36, 328, 82))
    light(room, 224, 40, 70, 'cold')
    with hide(room, 370, 32, 'duck') as front:
        front.draw.rectangle((356, 82, 384, FLOOR - 9), fill=room_tone(front, 3))
        front.draw.line((356, 82, 384, 82), fill=room_tone(front, 7))
    door(room, 3, 414, kind='down')
    # A child's yellow umbrella, folded against the prop box.
    d.line((355, 90, 348, FLOOR - 1), fill=(214, 178, 52))
    d.polygon([(356, 90), (353, 89), (349, 102), (352, 103)], fill=(214, 178, 52))
    d.arc((352, 87, 357, 92), 180, 360, fill=room_tone(room, 9))
    spot(room, 'umbrella', 352, 80, (342, 86, 360, FLOOR - 1))
    return room


def circus_workshop():
    room = plan(interior(384, 'planks', 4), 40, dark=True)
    d = room.draw
    door(room, 2, 30, kind='up')
    # Cork nose on a shelf of heads.
    shelf(room, 54, 92, 56, [(9, 12, 8), (9, 12, 8), (9, 12, 8)])
    d.ellipse((76, 46, 82, 52), fill=accent(3))
    spot(room, 'nose', 73, 34)
    door(room, 4, 136, 'panel')
    # Bench with the music box, the punched strip on the floor.
    table(room, 168, 244, 94, 5)
    d.rectangle((192, 84, 216, 94), fill=room_tone(room, 6))
    d.rectangle((194, 81, 214, 84), fill=room_tone(room, 8))
    d.line((216, 89, 223, 84), fill=room_tone(room, 9))
    spot(room, 'box', 204, 70)
    hanging_lamp(room, 204, 62, 3)
    light(room, 204, 70, 36)
    d.rectangle((244, FLOOR + 1, 284, FLOOR + 4), fill=room_tone(room, 10))
    for x in range(246, 282, 5):
        d.point((x, FLOOR + 2), fill=room_tone(room, 2))
    spot(room, 'strip', 264, 98, (244, 110, 284, 116))
    # An automaton cabinet; the drawing of a wagon pinned by the far door.
    with hide(room, 306, 34, 'sidestep') as front:
        cabinet(front, 290, 322, 66, 1, 1, 3)
        front.draw.ellipse((300, 72, 312, 84), fill=room_tone(front, 9))
        front.draw.arc((302, 76, 310, 82), 20, 160, fill=accent(2))
    d.rectangle((330, 46, 346, 58), fill=room_tone(room, 10))
    d.rectangle((333, 50, 343, 55), outline=rgb('#5a8acb') + (255,))
    spot(room, 'threshold', 338, 40)
    door(room, 6, 360, 'panel')
    return room


def circus_mirrors():
    room = plan(interior(384, 'damask', 3), 40, dark=True)
    d = room.draw
    door(room, 3, 28, 'panel')
    for i, x in enumerate(range(60, 340, 40)):
        mirror(room, x, 38, x + 26, 98, tone=2 + (i == 5))
        if i in (4, 5, 6):
            d.ellipse((x + 9, 54, x + 17, 62), fill=room_tone(room, 8))
    # The true mirror speaks back with the cork nose.
    spot(room, 'name', 133, 34, (120, 38, 146, 98))
    spot(room, 'glass', 273, 34, (260, 38, 286, 98))
    with hide(room, 201, 40, 'fabric') as front:
        front.draw.rectangle((180, 36, 222, FLOOR - 1), fill=accent(1))
        for x in range(182, 222, 5):
            front.draw.line((x, 36, x, FLOOR - 1), fill=accent(0))
    light(room, 273, 60, 36, 'cold')
    door(room, 5, 356, 'arch')
    return room


def circus_last():
    room = plan(tent(384, 3, 4), 40)
    d = room.draw
    door(room, 4, 28, 'flap')
    for i, x in enumerate((130, 200, 270)):
        chair(room, x, flip=i == 2, tone=6)
    d.ellipse((120, FLOOR - 4, 300, FLOOR + 4), fill=room_tone(room, 6))
    bulbs(room, 60, 340, 10, 18, 14)
    resident(room, 'clown', 226, 3)
    light(room, 210, 50, 70, 'cold')
    spot(room, 'gift', 136, 86, (126, 90, 146, FLOOR - 1))
    return room


def circus_photo():
    room = plan(tent(384, 4, 5), 40)
    d = room.draw
    door(room, 3, 28, 'flap')
    resident(room, 'photographer', 92, 1)
    # Stool with the clown jacket, then the loading slips pinned on a crate.
    stool(room, 140, 12)
    d.polygon([(131, FLOOR - 14), (149, FLOOR - 14), (151, FLOOR - 3), (129, FLOOR - 3)], fill=accent(2))
    door(room, 7, 196, 'flap')
    crate(room, 236, 32, 26)
    for x in (240, 250, 260):
        d.rectangle((x, FLOOR - 36, x + 8, FLOOR - 27), fill=room_tone(room, 10))
    spot(room, 'ticket', 254, 68)
    # Bellows camera on a tripod behind a drape.
    with hide(room, 307, 36, 'fabric') as front:
        front.draw.rectangle((290, 50, 324, FLOOR - 1), fill=room_tone(front, 2))
        front.draw.rectangle((296, 72, 312, 84), fill=room_tone(front, 7))
        front.draw.ellipse((290, 74, 298, 82), fill=room_tone(front, 1))
    light(room, 200, 40, 60)
    door(room, 8, 356, 'flap')
    return room


def circus_organ():
    room = plan(interior(320, 'stripes', 3), 40)
    d = room.draw
    door(room, 6, 28, 'panel')
    # Brass pipes catching the dead garlands.
    d.rectangle((106, FLOOR - 34, 214, FLOOR - 1), fill=room_tone(room, 4))
    d.line((104, FLOOR - 34, 216, FLOOR - 34), fill=room_tone(room, 7))
    for px in range(112, 206, 24):
        d.rectangle((px, FLOOR - 28, px + 16, FLOOR - 8), outline=room_tone(room, 2))
    for i, x in enumerate(range(110, 214, 12)):
        h = 44 - abs(i - 4) * 5
        d.rectangle((x, FLOOR - 34 - h, x + 8, FLOOR - 34), fill=room_tone(room, 8))
        d.rectangle((x + 2, FLOOR - 34 - h, x + 3, FLOOR - 34), fill=room_tone(room, 10))
        d.ellipse((x + 1, FLOOR - 34 - h + 4, x + 7, FLOOR - 34 - h + 8), fill=room_tone(room, 1))
    d.rectangle((166, 60, 174, 64), fill=accent(2))
    spot(room, 'pipes', 160, 26, (110, 34, 214, 98))
    bulbs(room, 100, 224, 20, 8, 10)
    # Keyboard and roll, the bellows.
    d.rectangle((210, FLOOR - 22, 260, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((214, FLOOR - 19, 256, FLOOR - 16), fill=room_tone(room, 10))
    d.rectangle((222, FLOOR - 32, 248, FLOOR - 22), fill=room_tone(room, 9))
    spot(room, 'song', 236, 68, (210, 78, 261, 100))
    with hide(room, 285, 32, 'duck') as front:
        for y in range(FLOOR - 40, FLOOR, 6):
            front.draw.polygon([(270, y), (300, y), (296, y + 6), (274, y + 6)], fill=room_tone(front, 4 + (y // 6) % 2))
    light(room, 160, 60, 50)
    return room

WAGONS = (rgb('#5a8acb') + (255,), rgb('#d8a840') + (255,), rgb('#c22a34') + (255,))


def circus_tailor():
    room = plan(interior(384, 'damask', 4), 40)
    d = room.draw
    door(room, 6, 28, 'panel')
    resident(room, 'tailor', 96, 1)
    # Three coupons in the window.
    window(room, 124, 36, 168, 72, moon=False)
    # Blue for the cloth, yellow for the wood, red for the music, like the wagons.
    for i, c in enumerate(WAGONS):
        d.rectangle((130 + i * 13, 36, 138 + i * 13, 60), fill=c)
    spot(room, 'silks', 146, 28, (130, 36, 164, 60))
    # The little train on its table.
    table(room, 200, 290, 96, 5, cloth=rgb('#3a5a8a') + (255,))
    d.line((204, 94, 286, 94), fill=room_tone(room, 8))
    for i, x in enumerate((212, 236, 260)):
        d.rectangle((x, 86, x + 16, 91), fill=WAGONS[i])
        for wx in (x + 4, x + 12):
            d.ellipse((wx - 2, 90, wx + 2, 94), fill=room_tone(room, 1))
    spot(room, 'wagons', 245, 74)
    hanging_lamp(room, 245, 60, 4)
    light(room, 245, 66, 40)
    with hide(room, 330, 40, 'sidestep') as front:
        mannequin(front, 318, coat=room_tone(front, 6))
        mannequin(front, 340, coat=accent(1))
    door(room, 9, 380, kind='edge')
    return room


def circus_railway():
    room = plan(outdoors(448, 'earth'), 30)
    d = room.draw
    for x in range(-40, room.width, 150):
        silhouette(room, 'thicket', x, FLOOR - 16, 1)
    d.rectangle((0, FLOOR + 3, room.width, FLOOR + 4), fill=room_tone(room, 7))
    # The little train, each wagon carrying the scenery of a number.
    x = 120
    for i, (w, c) in enumerate(((64, room_tone(room, 5)), (52, accent(1)), (56, room_tone(room, 6)), (60, rgb('#3a5a8a') + (255,)))):
        d.rectangle((x, 66, x + w, FLOOR - 8), fill=c)
        d.rectangle((x, 62, x + w, 66), fill=room_tone(room, 8))
        for wx in (x + 10, x + w - 10):
            d.ellipse((wx - 6, FLOOR - 12, wx + 6, FLOOR), fill=room_tone(room, 2))
        if i == 3:
            d.rectangle((x + 20, 72, x + 40, FLOOR - 10), fill=room_tone(room, 0))
        x += w + 6
    d.rounded_rectangle((66, 70, 100, FLOOR - 10), 5, fill=room_tone(room, 4))
    for bx in (76, 88):
        d.line((bx, 71, bx, FLOOR - 11), fill=room_tone(room, 7))
    d.rectangle((98, 54, 116, FLOOR - 8), fill=room_tone(room, 4))
    d.rectangle((96, 50, 118, 54), fill=room_tone(room, 7))
    d.rectangle((102, 60, 112, 70), fill=accent(1))
    d.rectangle((72, 52, 80, 70), fill=room_tone(room, 4))
    d.rectangle((70, 48, 82, 52), fill=room_tone(room, 7))
    d.rectangle((60, FLOOR - 14, 66, FLOOR - 8), fill=room_tone(room, 6))
    d.line((116, FLOOR - 14, 120, FLOOR - 14), fill=room_tone(room, 7))
    for wx in (76, 92, 108):
        d.ellipse((wx - 6, FLOOR - 12, wx + 6, FLOOR), fill=room_tone(room, 2))
        d.point((wx, FLOOR - 6), fill=room_tone(room, 7))
    spot(room, 'restore', 196, 52, (119, 62, 250, 105))
    # Folded paper horse fallen on the track.
    d.polygon([(370, FLOOR - 1), (380, FLOOR - 12), (388, FLOOR - 10), (384, FLOOR - 1)], fill=room_tone(room, 11))
    spot(room, 'horse', 380, 96)
    bulbs(room, 20, 440, 20, 10, 16)
    door(room, 8, 4, kind='edge')
    spot(room, 'wagon', 340, 60, (330, 70, 352, 98))
    return room


def contact_prints():
    """Three neighbouring exposures from the same camera at the caravan step."""
    for frame in range(3):
        im = Image.new('RGBA', (84, 48), '#57545a')
        d = ImageDraw.Draw(im)
        for y in range(3, 37, 5):
            d.line((0, y, 83, y), fill='#827b70')
        d.rectangle((31, 1, 58, 39), fill='#24252b')
        gap = (0, 10, 23)[frame]
        d.rectangle((33 + gap, 3, 56, 38), fill='#8a8073')
        d.line((35 + gap, 4, 35 + gap, 36), fill='#b3aa96')
        d.rectangle((29, 39, 61, 41), fill='#ad9f8a')
        d.rectangle((0, 42, 83, 47), fill='#373237')
        def person(name, facing, pose, at, child=False):
            sheet = Image.open(ROOT / 'assets' / 'exploration' / 'actors' / f'{name}.png').convert('RGBA')
            sprite = sheet.crop((pose * 32, facing * 48, pose * 32 + 32, facing * 48 + 48))
            if child:
                sprite = sprite.resize((23, 34), Image.Resampling.NEAREST)
            im.alpha_composite(sprite, at)
        if frame == 1:
            person('circus', 3, 7, (29, 6), child=True)
        person('clown', (1, 1, 0)[frame], (0, 4, 4)[frame], ((11, -3), (12, -3), (32, -5))[frame])
        print_image = ImageOps.colorize(ImageOps.grayscale(im), '#19171e', '#e3d3ae')
        d = ImageDraw.Draw(print_image)
        for x in range(2, 84, 7):
            d.rectangle((x, 0, x + 3, 1), fill='#e8ddbd')
            d.rectangle((x, 46, x + 3, 47), fill='#e8ddbd')
        print_image.save(ROOT / 'assets' / 'puzzles' / f'circus-proof-{frame}.png', optimize=True)


PALETTE = (
    ['#0d0806', '#1a0f0b', '#281812', '#38221a', '#4a2e22', '#5e3d2c', '#754e37', '#8e6445', '#a87d58', '#c39b73', '#ddbf9b', '#f4e6cf'],
    ['#3a0c10', '#7a1820', '#c22a34', '#ee5a5a', '#ffb0a0'],
)

# What drifts in each room besides its weather; see docs/story-format.md.
AMBIENCE = {
    'boxOffice': ['stars', 'moths'],
    'caravan': ['motes'],
    'ring': ['confetti', 'motes'],
    'workshop': ['motes'],
    'mirrors': ['motes'],
    'lastLaugh': ['confetti'],
    'photoTent': ['motes'],
    'organ': ['motes'],
    'tailor': ['motes'],
    'railway': ['stars', 'fireflies'],
}

ROOMS = {
    'boxOffice': circus_box,
    'caravan': circus_caravan,
    'ring': circus_ring,
    'workshop': circus_workshop,
    'mirrors': circus_mirrors,
    'lastLaugh': circus_last,
    'photoTent': circus_photo,
    'organ': circus_organ,
    'tailor': circus_tailor,
    'railway': circus_railway,
}
