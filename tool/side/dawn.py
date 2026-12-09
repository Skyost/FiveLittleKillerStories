"""Rooms of the dawn tale, keyed by their stable story location."""
import math
import random
from .tiles import FLOOR, interior
from .scenery import (
    accent,
    room_tone,
    birch,
    bush,
    dials,
    door,
    ground_strip,
    hide,
    light,
    mannequin,
    outdoors,
    pine,
    plan,
    rack,
    resident,
    silhouette,
    spot,
    table,
    tent,
    treeline,
    trunk,
    window,
)


def dawn_sky(room, sun=None, bright=False):
    """Night giving way, from ash above to an ember line on the horizon; on
    the road out, the day itself."""
    d = room.draw
    bands = [(0, room_tone(room, 2)), (18, room_tone(room, 3)), (34, room_tone(room, 4)), (46, room_tone(room, 6)), (56, room_tone(room, 8)), (64, accent(1)), (72, accent(2)), (80, accent(3)), (88, accent(4))]
    if bright:
        bands = [(0, room_tone(room, 5)), (14, room_tone(room, 7)), (28, room_tone(room, 9)), (40, room_tone(room, 10)), (50, accent(4)), (60, accent(3)), (74, accent(4)), (84, room_tone(room, 11))]
    for i, (y0, color) in enumerate(bands):
        y1 = bands[i + 1][0] if i + 1 < len(bands) else FLOOR
        d.rectangle((0, y0, room.width, y1), fill=color)
        if i:
            for x in range(0, room.width, 2):
                d.point((x + (y0 // 2) % 2, y0), fill=bands[i - 1][1])
    if sun is not None:
        d.ellipse((sun - 20, 58, sun + 20, 98), fill=accent(3))
        d.ellipse((sun - 16, 62, sun + 16, 94), fill=room_tone(room, 11))
    rng = random.Random(room.width)
    for _ in range(room.width // 14):
        d.point((rng.randrange(room.width), rng.randrange(2, 24)), fill=room_tone(room, 8))


def dawn_ashes():
    room = plan(outdoors(448, 'earth'), 40, weather='ash')
    dawn_sky(room)
    d = room.draw
    for x in range(-40, room.width, 110):
        silhouette(room, 'hills', x, 90, 3)
    treeline(room, FLOOR - 6, 1, 21, 18, (34, 58))
    for x in range(-60, room.width, 150):
        silhouette(room, 'thicket', x, FLOOR, 1)
    ground_strip(room, 'earth')
    # The storytellers' logs, empty now.
    room.stamp('flowers', 30, bottom=FLOOR)
    d.ellipse((90, FLOOR - 6, 116, FLOOR + 2), fill=room_tone(room, 3))
    spot(room, 'lamp', 104, 92)
    d.rectangle((98, FLOOR - 10, 110, FLOOR - 4), fill=room_tone(room, 8))
    with hide(room, 170, 44, 'crawl') as front:
        for x, w in ((146, 48), (330, 40)):
            front.draw.rounded_rectangle((x, FLOOR - 10, x + w, FLOOR), 4, fill=room_tone(front, 5))
            front.draw.ellipse((x - 2, FLOOR - 10, x + 6, FLOOR), fill=room_tone(front, 7))
    # The fire, down to embers.
    for i in range(5):
        d.line((206 + i * 8, FLOOR, 214 + i * 3, FLOOR - 10), fill=room_tone(room, 3))
    d.ellipse((208, FLOOR - 6, 244, FLOOR + 2), fill=accent(2))
    d.ellipse((216, FLOOR - 4, 236, FLOOR), fill=accent(4))
    spot(room, 'embers', 226, 92)
    light(room, 226, 100, 60)
    # Freddy's last page pinned to a stake, the pocket receiver.
    d.line((282, 70, 282, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((276, 70, 290, 86), fill=room_tone(room, 10))
    spot(room, 'page', 283, 60)
    d.rectangle((362, FLOOR - 8, 376, FLOOR - 1), fill=room_tone(room, 6))
    d.line((372, FLOOR - 8, 378, FLOOR - 16), fill=room_tone(room, 8))
    spot(room, 'cell', 369, 94)
    door(room, 1, 420, 'flap')
    return room


def dawn_costumes():
    room = plan(tent(384, 3, 5), 40)
    d = room.draw
    door(room, 0, 28, 'flap')
    with hide(room, 98, 44, 'fabric') as front:
        rack(front, 60, 136, 70, [(12, 28, 6), (10, 26, accent(1)), (14, 32, 8), (12, 24, 4)])
    # Three small chase lamps over a single thread.
    for px in (150, 250):
        d.rectangle((px - 1, 62, px, FLOOR - 1), fill=room_tone(room, 6))
        d.line((px - 5, FLOOR - 1, px + 4, FLOOR - 1), fill=room_tone(room, 6))
    d.line((150, 64, 250, 64), fill=room_tone(room, 10))
    for x in (170, 200, 230):
        d.line((x, 0, x, 30), fill=room_tone(room, 2))
        d.polygon([(x - 6, 30), (x + 6, 30), (x + 4, 38), (x - 4, 38)], fill=room_tone(room, 6))
        d.ellipse((x - 2, 37, x + 2, 41), fill=accent(4))
    spot(room, 'play', 200, 30)
    light(room, 200, 48, 50)
    # The coat whose lining hides Jason's route.
    mannequin(room, 300, coat=room_tone(room, 3))
    d.line((295, 86, 305, 96), fill=accent(3))
    spot(room, 'map', 300, 60, (290, 68, 312, 104))
    door(room, 2, 380, kind='edge')
    return room


def dawn_trail():
    room = plan(outdoors(448, 'earth'), 30, weather='fog')
    dawn_sky(room)
    d = room.draw
    for x in range(-40, room.width, 110):
        silhouette(room, 'hills', x, 90, 3)
    treeline(room, FLOOR - 6, 1, 23, 20, (40, 66))
    for x in range(-60, room.width, 150):
        silhouette(room, 'thicket', x, FLOOR, 1)
    ground_strip(room, 'earth')
    for x in (60, 330):
        birch(room, x, 0, 8)
    trunk(room, 120, 12, 2)
    with hide(room, 166, 40, 'brush') as front:
        bush(front, 166, 46, 30, 3)
    # Beacons: a red rag, a white blaze, a chalk arrow.
    for x, c in ((210, accent(2)), (236, room_tone(room, 11)), (262, room_tone(room, 9))):
        d.line((x, 72, x, FLOOR - 1), fill=room_tone(room, 5))
        d.rectangle((x - 3, 72, x + 3, 78), fill=c)
    spot(room, 'cross', 236, 62)
    door(room, 1, 4, kind='edge')
    door(room, 3, 444, kind='edge')
    return room


def dawn_mirrors():
    room = plan(interior(352, 'stripes', 4), 40)
    d = room.draw
    d.pieslice((-20, 8, room.width + 20, 70), 180, 360, fill=room_tone(room, 3))
    door(room, 2, 28, 'panel')
    # Window glass reflecting the three masks; Michael's coin on the step.
    window(room, 78, 40, 122, 70, moon=False)
    for i, x in enumerate((86, 98, 110)):
        d.ellipse((x - 4, 48, x + 4, 58), fill=room_tone(room, 9 - i))
    spot(room, 'reflection', 100, 32)
    d.ellipse((150, FLOOR - 3, 156, FLOOR + 1), fill=accent(3))
    with hide(room, 184, 40, 'wardrobe') as front:
        front.stamp('wardrobe_wood', 160)
    # The small door guarded by three masks on a wheel.
    d.ellipse((234, 40, 286, 92), fill=room_tone(room, 5))
    for a in (90, 210, 330):
        mx, my = 260 + 16 * math.cos(math.radians(a)), 66 + 16 * math.sin(math.radians(a))
        d.ellipse((mx - 6, my - 7, mx + 6, my + 7), fill=room_tone(room, 10))
        d.point((mx - 2, my - 2), fill=room_tone(room, 1))
        d.point((mx + 2, my - 2), fill=room_tone(room, 1))
    spot(room, 'wheel', 260, 32)
    light(room, 260, 60, 44)
    door(room, 4, 318, 'arch')
    return room


def dawn_rescue():
    room = plan(interior(384, 'tiles', 5), 40)
    d = room.draw
    door(room, 3, 28, 'panel')
    d.rectangle((82, 44, 116, 64), fill=room_tone(room, 10))
    for y in range(48, 62, 3):
        d.line((86, y, 112, y), fill=room_tone(room, 6))
    spot(room, 'label', 99, 36)
    # The rescue set with its loudspeakers and the headset.
    table(room, 150, 300, 94, 5)
    d.rectangle((170, 68, 238, 94), fill=room_tone(room, 3))
    dials(room, 176, 74, 232, 88, 3, 2, glow=True)
    spot(room, 'radio', 204, 56)
    for x in (130, 316):
        d.ellipse((x - 9, 40, x + 9, 58), fill=room_tone(room, 2))
        d.ellipse((x - 5, 44, x + 5, 54), fill=room_tone(room, 6))
    d.arc((256, 78, 280, 100), 180, 360, fill=room_tone(room, 9))
    d.ellipse((254, 87, 260, 94), fill=room_tone(room, 8))
    d.ellipse((276, 87, 282, 94), fill=room_tone(room, 8))
    spot(room, 'exit', 268, 70)
    light(room, 204, 70, 50)
    window(room, 330, 38, 352, 70, moon=False)
    with hide(room, 222, 40, 'duck') as front:
        front.draw.rectangle((150, 98, 300, FLOOR - 1), fill=room_tone(front, 3))
    door(room, 5, 368, 'glass')
    return room


def dawn_road():
    room = plan(outdoors(448, 'road'), 30)
    dawn_sky(room, sun=210, bright=True)
    d = room.draw
    # Both ridgelines continue below the visible horizon.
    for ridge, tone in (
        ([(0, 76), (21, 70), (40, 72), (60, 67), (77, 68), (107, 57), (122, 59),
          (156, 77), (174, 80), (193, 87), (218, 89), (254, 79), (274, 69),
          (288, 68), (317, 74), (341, 73), (365, 61), (384, 65), (412, 79), (448, 74)], 8),
        ([(0, 66), (15, 65), (33, 72), (59, 85), (78, 91), (97, 88), (123, 80),
          (142, 78), (164, 83), (185, 94), (212, 98), (241, 88), (261, 79),
          (287, 73), (301, 75), (333, 89), (356, 92), (383, 85), (411, 72), (448, 64)], 6),
    ):
        d.polygon([*ridge, (room.width, FLOOR), (0, FLOOR)], fill=room_tone(room, tone))

    # The pines stand on an unbroken embankment. Their exposed trunks
    # penetrate its edge rather than ending in a band of bright sky.
    rng = random.Random(31)
    bank = [(x, 99 + rng.randrange(-2, 3)) for x in range(0, room.width + 1, 16)]
    d.polygon([*bank, (room.width, FLOOR), (0, FLOOR)], fill=room_tone(room, 4))
    for x, y in bank:
        if rng.randrange(5):
            pine(room, x + rng.randrange(-4, 5), y + 3, rng.randrange(15, 31), 4)
    for x, h in ((12, 39), (46, 22), (54, 25), (119, 31), (131, 34),
                 (171, 22), (245, 29), (254, 37), (286, 21), (374, 32), (404, 40), (437, 22)):
        pine(room, x, 106, h, 3)

    # A grassy bank, a gravel verge, then the kerb that carries the actors.
    verge = [(x, 106 + rng.randrange(-1, 2)) for x in range(0, room.width + 1, 8)]
    d.polygon([*verge, (room.width, FLOOR + 1), (0, FLOOR + 1)], fill=room_tone(room, 6))
    for x in range(1, room.width, 4):
        y = rng.randrange(106, 112)
        if y < 108:
            d.line((x, y + 1, x - 1, y - 2), fill=room_tone(room, 4))
        else:
            d.point((x, y), fill=room_tone(room, rng.choice((5, 7))))
    ground_strip(room, 'road')

    # Enamel bus-stop plate and timetable case on the same post.
    pole = 198
    d.line((pole - 10, FLOOR - 1, pole + 2, FLOOR - 1), fill=room_tone(room, 4))
    d.rectangle((pole - 1, 61, pole + 1, FLOOR - 2), fill=room_tone(room, 2))
    d.line((pole + 1, 61, pole + 1, FLOOR - 3), fill=room_tone(room, 8))
    d.rectangle((pole - 3, FLOOR - 3, pole + 3, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((pole - 9, 60, pole + 9, 76), fill=room_tone(room, 2))
    d.rectangle((pole - 8, 61, pole + 8, 75), fill=room_tone(room, 10))
    d.rectangle((pole - 7, 62, pole + 7, 74), fill=room_tone(room, 4))
    d.rounded_rectangle((pole - 4, 63, pole + 4, 72), radius=1, fill=room_tone(room, 11))
    d.rectangle((pole - 3, 65, pole + 3, 68), fill=room_tone(room, 4))
    for dx in (-3, 2):
        d.point((pole + dx, 70), fill=room_tone(room, 5))
        d.rectangle((pole + dx, 72, pole + dx + 1, 73), fill=room_tone(room, 10))
    d.rectangle((pole - 4, 82, pole + 4, 93), fill=room_tone(room, 3))
    d.rectangle((pole - 3, 83, pole + 3, 91), fill=room_tone(room, 10))
    for y in (85, 87, 89):
        d.line((pole - 2, y, pole + 1, y), fill=room_tone(room, 7))

    # The coach stands on the asphalt, just below the pavement. The tyre
    # contact patches, step and skirt all refer to the same road level.
    axle = FLOOR - 5
    d.ellipse((296, FLOOR, 454, FLOOR + 6), fill=room_tone(room, 2))
    d.rectangle((303, 97, 447, FLOOR - 3), fill=room_tone(room, 2))
    d.rounded_rectangle((296, 50, 455, FLOOR - 7), 7, fill=room_tone(room, 7))
    d.line((304, 51, 448, 51), fill=room_tone(room, 10))
    d.rectangle((297, 57, 448, 78), fill=room_tone(room, 3))
    d.rectangle((298, 60, 307, 75), fill=room_tone(room, 6))
    d.line((298, 72, 306, 62), fill=room_tone(room, 8))
    d.rectangle((296, 81, 448, 87), fill=accent(2))
    d.line((297, 88, 448, 88), fill=accent(3))
    for x in range(333, 448, 20):
        d.rectangle((x, 59, x + 15, 75), fill=room_tone(room, 5))
        d.line((x + 1, 60, x + 13, 60), fill=room_tone(room, 8))
        d.polygon([(x + 4, 75), (x + 4, 71), (x + 7, 70), (x + 9, 75)], fill=room_tone(room, 3))
    d.rectangle((310, 58, 327, FLOOR - 5), fill=room_tone(room, 1))
    d.line((325, 66, 325, 98), fill=accent(3))
    for x, y in ((319, 98), (315, 101), (311, 104)):
        d.line((x, y, 326, y), fill=room_tone(room, 7))
    d.rectangle((296, 92, 301, 95), fill=accent(4))
    d.line((297, 100, 304, 100), fill=room_tone(room, 3))
    for x in (347, 425):
        d.ellipse((x - 11, axle - 11, x + 11, axle + 7), fill=room_tone(room, 2))
        d.ellipse((x - 9, axle - 9, x + 9, axle + 9), fill=room_tone(room, 1))
        d.ellipse((x - 4, axle - 4, x + 4, axle + 4), fill=room_tone(room, 6))
        d.ellipse((x - 1, axle - 1, x + 1, axle + 1), fill=room_tone(room, 3))
    spot(room, 'bus', 314, 46, (296, 51, 447, 108))
    resident(room, 'driver', 270, 3)
    resident(room, 'prompter', 180, 1)
    light(room, 300, 92, 40)
    door(room, 4, 4, kind='edge')
    return room


PALETTE = (
    ['#0a0809', '#151013', '#21191d', '#2e2228', '#3d2d33', '#4e3a40', '#62494f', '#7a5c60', '#957275', '#b28f8d', '#d2b3ad', '#f2ddd3'],
    ['#3a140a', '#7a2a12', '#c24a1e', '#ee7a3a', '#ffc48a'],
)

# What drifts in each room besides its weather; see docs/story-format.md.
AMBIENCE = {
    'costumes': ['motes'],
    'trail': ['leaves'],
    'mirrors': ['motes'],
    'rescue': ['sparks'],
    'road': ['birds'],
}

ROOMS = {
    'ashes': dawn_ashes,
    'costumes': dawn_costumes,
    'trail': dawn_trail,
    'mirrors': dawn_mirrors,
    'rescue': dawn_rescue,
    'road': dawn_road,
}
