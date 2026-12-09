"""Rooms of the forest tale, keyed by their stable story location."""
import math
import random
from PIL import Image, ImageDraw
from .tiles import FLOOR, OUT, WALL_TOP, interior
from .scenery import (
    accent,
    room_tone,
    birch,
    bush,
    cabinet,
    crate,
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
    treeline,
    trunk,
    water,
    window,
)


def woods(width, seed, fog_line=80, ground='earth'):
    room = outdoors(width, ground)
    d = room.draw
    stamp_moon = seed % 2 == 0
    if stamp_moon:
        silhouette(room, 'full_moon', width - 90, 40, 9)
    for x in range(-40, width, 200):
        silhouette(room, 'hills', x, fog_line - 4, 2)
    treeline(room, fog_line + 6, 3, seed, 12, (30, 50))
    d.rectangle((0, fog_line + 2, width, fog_line + 4), fill=room_tone(room, 4))
    treeline(room, FLOOR - 6, 2, seed + 1, 22, (44, 70))
    for x in range(-60, width, 150):
        silhouette(room, 'thicket', x, FLOOR, 1)
    return room


def forest_floor():
    """Moss under the tactical overlay, in the same greens as the yew clearing."""
    rng = random.Random(287)
    field = Image.new('RGB', (96, 96), '#243d30')
    moss = ImageDraw.Draw(field)
    for _ in range(800):
        x, y = rng.randrange(96), rng.randrange(96)
        moss.line((x, y, x + rng.randrange(1, 5), y), fill=rng.choice(('#273f31', '#2d4838', '#1d352c', '#394f3b')))
    for _ in range(50):
        x, y = rng.randrange(96), rng.randrange(96)
        moss.line((x-1, y-2, x, y, x+2, y-1), fill='#50634a')
    field.save(OUT / 'forest-floor.png', optimize=True)


def forest_trailhead():
    room = plan(woods(416, 2), 60, weather='fog')
    d = room.draw
    birch(room, 64, 0, 7)
    with hide(room, 146, 44, 'brush') as front:
        bush(front, 146, 48, 30)
    # Signpost carrying the beacons, with the red ribbon on its arm.
    room.stamp('signboard', 186, bottom=FLOOR)
    for i, mx in enumerate((192, 199, 206)):
        d.line((mx, 70 + i, mx + 4, 74 - i), fill=room_tone(room, 10))
    spot(room, 'sign', 200, 60)
    d.line((226, 56, 256, 48), fill=room_tone(room, 4))
    d.rectangle((224, 56, 228, FLOOR - 1), fill=room_tone(room, 4))
    d.polygon([(246, 50), (250, 50), (252, 64), (248, 62)], fill=accent(2))
    spot(room, 'ribbon', 248, 40)
    # A pair of new boots on the stump.
    d.ellipse((276, FLOOR - 10, 304, FLOOR + 1), fill=room_tone(room, 4))
    d.rectangle((282, FLOOR - 16, 288, FLOOR - 9), fill=room_tone(room, 7))
    d.rectangle((292, FLOOR - 16, 298, FLOOR - 9), fill=room_tone(room, 7))
    spot(room, 'boots', 290, 92)
    trunk(room, 340, 12, 3)
    door(room, 1, 412, kind='edge')
    # A fish scratched into the birch at a child's height.
    d.line((62, 84, 70, 84), fill=room_tone(room, 3))
    d.line((62, 84, 66, 81), fill=room_tone(room, 3))
    d.line((62, 84, 66, 87), fill=room_tone(room, 3))
    d.line((70, 84, 73, 81), fill=room_tone(room, 3))
    d.line((70, 84, 73, 87), fill=room_tone(room, 3))
    for i in range(6):
        d.line((61 + i * 2, 90, 61 + i * 2, 94), fill=room_tone(room, 2 if i < 5 else 1))
    spot(room, 'fish', 66, 70, (58, 76, 76, 98))
    # The bell clapper, hung from a stump on its string.
    d.rectangle((310, FLOOR - 12, 328, FLOOR - 1), fill=room_tone(room, 4))
    d.line((310, FLOOR - 12, 328, FLOOR - 12), fill=room_tone(room, 6))
    d.line((319, FLOOR - 12, 319, FLOOR - 20), fill=room_tone(room, 8))
    d.ellipse((316, FLOOR - 24, 322, FLOOR - 18), fill=accent(3))
    spot(room, 'clapper', 319, 78, (308, 84, 330, FLOOR - 1))
    return room


def forest_cabin():
    room = plan(interior(384, 'planks', 4), 40)
    d = room.draw
    door(room, 0, 28, 'panel')
    # Damp sweater on its hook above the register on the shelf.
    d.rectangle((86, 56, 88, 59), fill=room_tone(room, 8))
    d.polygon([(82, 59), (92, 59), (98, 63), (98, 75), (95, 75), (94, 66), (93, 77), (81, 77), (80, 66), (79, 75), (76, 75), (76, 63)], fill=accent(1))
    d.polygon([(85, 59), (89, 59), (87, 62)], fill=room_tone(room, 3))
    d.line((81, 75, 93, 75), fill=accent(2))
    d.line((81, 68, 93, 68), fill=accent(2))
    spot(room, 'keepsake', 87, 48, (74, 54, 100, 78))
    shelf(room, 70, 108, 86, [(14, 6, 8), (10, 4, 7)])
    spot(room, 'ledger', 88, 74)
    # Table with the cracked compass and its drawer.
    table(room, 132, 200, 96, 6)
    d.rectangle((150, 100, 180, 105), fill=room_tone(room, 4))
    d.rectangle((163, 102, 167, 103), fill=room_tone(room, 9))
    d.ellipse((140, 91, 150, 96), fill=room_tone(room, 9))
    d.line((145, 92, 146, 95), fill=accent(3))
    spot(room, 'compass', 145, 82)
    spot(room, 'drawer', 168, 98)
    hanging_lamp(room, 166, 66, 4)
    light(room, 166, 72, 40)
    window(room, 216, 46, 250, 72)
    # Cold stove and the woodpile behind it.
    with hide(room, 300, 40, 'duck') as front:
        front.draw.rectangle((270, 88, 300, FLOOR - 1), fill=room_tone(front, 2))
        front.draw.rectangle((268, 86, 302, 88), fill=room_tone(front, 4))
        front.draw.rectangle((275, 93, 295, 104), fill=room_tone(front, 1))
        front.draw.rectangle((282, 0, 288, 86), fill=room_tone(front, 2))
        for y in range(FLOOR - 30, FLOOR, 6):
            for x in range(304, 330, 7):
                front.draw.ellipse((x, y, x + 6, y + 5), fill=room_tone(front, 5 + (x + y) % 2))
    door(room, 2, 356, 'panel')
    return room


def forest_ford():
    room = plan(woods(448, 3), 30, weather='fog')
    d = room.draw
    # The river and the footbridge hanging above it.
    water(room, FLOOR - 22, FLOOR - 1, 3)
    d.line((120, 54, 384, 66), fill=room_tone(room, 5))
    d.line((120, 54, 250, 70), fill=room_tone(room, 6))
    d.line((250, 70, 384, 66), fill=room_tone(room, 6))
    for x in range(130, 380, 10):
        y = 54 + (x - 120) * 12 / 264 + 16 * math.sin(math.pi * (x - 120) / 264)
        d.line((x, y - 6, x, y), fill=room_tone(room, 4))
    for x in (120, 384):
        d.rectangle((x - 2, 50, x + 2, FLOOR - 1), fill=room_tone(room, 4))
    # Stones of the second crossing.
    for x in (210, 236, 262, 290, 316):
        d.ellipse((x - 8, FLOOR - 6, x + 8, FLOOR + 2), fill=room_tone(room, 6))
        d.line((x - 6, FLOOR - 5, x + 4, FLOOR - 5), fill=room_tone(room, 8))
    spot(room, 'cross', 262, 92)
    # The warden's whistle on a post.
    d.rectangle((150, 80, 153, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((146, 78, 158, 81), fill=room_tone(room, 6))
    d.rectangle((150, 74, 156, 78), fill=room_tone(room, 10))
    spot(room, 'whistle', 152, 68)
    with hide(room, 78, 36, 'brush') as front:
        for x in range(60, 96, 5):
            front.draw.line((x, FLOOR - 1, x + (x % 3) - 1, FLOOR - 24 - (x * 7) % 10), fill=room_tone(front, 5))
    door(room, 1, 4, kind='edge')
    door(room, 3, 444, kind='edge')
    resident(room, 'prompter', 360, 3)
    return room


def forest_grove():
    room = plan(woods(448, 4), 30, weather='fog')
    d = room.draw
    # Birches notched at three heights.
    for x in (70, 104, 300, 372):
        birch(room, x, 0, 8)
    for y in (60, 76, 92):
        d.line((106, y, 110, y), fill=accent(3))
    spot(room, 'bark', 108, 48)
    with hide(room, 156, 44, 'brush') as front:
        bush(front, 156, 48, 28)
    # A stump where the jays answer.
    d.rectangle((206, 92, 226, FLOOR - 1), fill=room_tone(room, 4))
    d.ellipse((204, 88, 228, 96), fill=room_tone(room, 6))
    d.polygon([(214, 86), (220, 82), (224, 86)], fill=room_tone(room, 8))
    spot(room, 'call', 216, 74)
    # Rope ladder to the lookout and the floor of the platform above.
    door(room, 4, 258, kind='up')
    d.rectangle((226, 14, 292, 20), fill=room_tone(room, 5))
    d.line((226, 14, 292, 14), fill=room_tone(room, 7))
    for px in (232, 286):
        d.line((px, 20, px, 30), fill=room_tone(room, 4))
    # Three beacon vanes.
    for i, x in enumerate((326, 338, 350)):
        d.line((x, 78, x, FLOOR - 1), fill=room_tone(room, 7))
        d.polygon([(x, 78 - i), (x + 8, 81), (x, 84 + i)], fill=accent(2))
    spot(room, 'bearings', 338, 66)
    # Far off, the old buoy's bell on the reeds.
    d.line((420, 80, 420, FLOOR - 1), fill=room_tone(room, 5))
    d.polygon([(414, 74), (426, 74), (424, 82), (416, 82)], fill=room_tone(room, 6))
    spot(room, 'threshold', 420, 64)
    door(room, 2, 4, kind='edge')
    door(room, 6, 444, kind='edge')
    return room


def forest_lookout():
    room = plan(interior(352, 'planks', 4), 60)
    d = room.draw
    door(room, 3, 30, kind='down')
    # Door frame with the height notches.
    d.rectangle((70, 62, 100, FLOOR - 1), fill=room_tone(room, 6))
    d.rectangle((74, 66, 96, FLOOR - 1), fill=room_tone(room, 1))
    for y in range(72, 106, 4):
        d.line((70, y, 76, y), fill=room_tone(room, 10))
    spot(room, 'tally', 86, 54, (70, 62, 100, 110))
    # Wide shutter open on the clearing, the scope on its tripod.
    window(room, 170, 38, 296, 74, moon=True, mullions=1)
    d.rectangle((170, 74, 296, 76), fill=room_tone(room, 7))
    d.line((241, 78, 228, FLOOR - 1), fill=room_tone(room, 6))
    d.line((241, 78, 254, FLOOR - 1), fill=room_tone(room, 6))
    d.line((241, 78, 241, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((238, 74, 244, 78), fill=room_tone(room, 6))
    d.polygon([(226, 72), (256, 66), (258, 71), (228, 77)], fill=room_tone(room, 7))
    spot(room, 'scope', 240, 56, (224, 64, 260, 90))
    light(room, 236, 56, 46, 'cold')
    with hide(room, 134, 34, 'duck') as front:
        crate(front, 120, 28, 26, tone=4)
        crate(front, 126, 18, 14, bottom=FLOOR - 26, tone=5)
    door(room, 5, 324, kind='down')
    return room


def forest_yew():
    room = plan(woods(384, 6), 30, dark=True)
    d = room.draw
    room.stamp('hollow_trunk', 116, bottom=FLOOR)
    d.line((164, 56, 171, 56), fill=(9, 19, 18))
    d.line((164, 57, 172, 57), fill=(57, 88, 67))
    d.rectangle((164, 58, 172, 60), fill=(42, 70, 54))
    d.line((164, 61, 171, 61), fill=(9, 19, 18))
    # The warden's bell caught in the trunk.
    d.polygon([(184, 52), (196, 52), (200, 66), (180, 66)], fill=accent(2))
    d.ellipse((186, 64, 194, 70), fill=accent(3))
    for x in range(100, 300, 9):
        d.line((x, FLOOR - 1, x + 6, FLOOR + 4), fill=room_tone(room, 5))
    door(room, 4, 4, kind='edge')
    resident(room, 'shadow', 264, 3)
    light(room, 190, 60, 40)
    spot(room, 'lure', 190, 50, (176, 54, 206, 86))
    return room


def forest_quay():
    room = plan(outdoors(448, 'boards'), 30, weather='fog')
    d = room.draw
    water(room, 70, FLOOR - 1, 3)
    silhouette(room, 'crescent', 360, 40, 9)
    treeline(room, 72, 2, 9, 18, (14, 26))
    # The ferry's boat rubbing the quay, its lantern.
    d.polygon([(170, 92), (300, 92), (290, 106), (182, 106)], fill=room_tone(room, 4))
    d.line((170, 92, 300, 92), fill=room_tone(room, 7))
    d.rectangle((292, 58, 293, 92), fill=room_tone(room, 6))
    d.line((280, 58, 293, 58), fill=room_tone(room, 6))
    hanging_lamp(room, 280, 74, 3, 58)
    d.line((280, 58, 280, 68), fill=room_tone(room, 6))
    light(room, 280, 76, 40)
    resident(room, 'ferry', 232, 3)
    # Water-level marks on a post.
    d.rectangle((112, 40, 120, FLOOR - 1), fill=room_tone(room, 6))
    for y in range(48, 104, 8):
        d.line((112, y, 117, y), fill=room_tone(room, 10))
    d.line((112, 80, 120, 80), fill=accent(2))
    spot(room, 'depth', 116, 34, (111, 39, 125, 109))
    # The station hut, its door on the quay.
    d.rectangle((316, 34, 400, FLOOR - 1), fill=room_tone(room, 4))
    d.polygon([(310, 36), (358, 18), (406, 36)], fill=room_tone(room, 2))
    for y in range(40, FLOOR, 6):
        d.line((316, y, 400, y), fill=room_tone(room, 3))
    door(room, 7, 352, 'panel')
    with hide(room, 396, 36, 'duck') as front:
        front.stamp('barrel', 380, bottom=FLOOR)
        front.stamp('barrel', 402, bottom=FLOOR)
    door(room, 3, 4, kind='edge')
    door(room, 8, 444, kind='edge')
    # A small yellow life jacket drying on a mooring post.
    d.rectangle((139, 76, 141, FLOOR - 1), fill=room_tone(room, 5))
    d.polygon([(134, 80), (146, 80), (148, 94), (132, 94)], fill=(214, 178, 52))
    d.line((140, 80, 140, 94), fill=(150, 118, 30))
    d.line((134, 87, 146, 87), fill=room_tone(room, 2))
    spot(room, 'vest', 140, 68, (130, 72, 150, 98))
    return room


def forest_wind():
    room = plan(interior(320, 'brick', 4), 40)
    d = room.draw
    door(room, 6, 28, 'panel')
    # Rain gauge full of chalk, the two calibrated jars.
    d.rectangle((86, 82, 98, FLOOR - 1), fill=room_tone(room, 7))
    d.rectangle((88, 86, 96, FLOOR - 4), fill=room_tone(room, 10))
    d.polygon([(82, 78), (102, 78), (98, 84), (86, 84)], fill=room_tone(room, 8))
    for x, h in ((108, 20), (120, 14)):
        d.rectangle((x, FLOOR - h, x + 8, FLOOR - 1), fill=room_tone(room, 6))
        d.rectangle((x + 1, FLOOR - h // 2, x + 7, FLOOR - 2), fill=room_tone(room, 8))
    spot(room, 'level', 104, 68, (82, 76, 130, 105))
    # Window with the black anemometer turning outside.
    window(room, 150, 40, 200, 74)
    d.line((175, 48, 175, 74), fill=room_tone(room, 2))
    for a in (0, 120, 240):
        ax, ay = 175 + 9 * math.cos(math.radians(a)), 48 + 4 * math.sin(math.radians(a))
        d.line((175, 48, ax, ay), fill=room_tone(room, 2))
        d.ellipse((ax - 2, ay - 2, ax + 2, ay + 2), fill=room_tone(room, 1))
    with hide(room, 179, 34, 'duck') as front:
        cabinet(front, 160, 198, 92, 2, 2)
    # Desk with the wind notebook.
    table(room, 224, 290, 96, 5)
    d.rectangle((242, 92, 260, 96), fill=room_tone(room, 10))
    d.line((251, 92, 251, 96), fill=room_tone(room, 6))
    hanging_lamp(room, 252, 64, 4)
    spot(room, 'wind', 251, 80)
    light(room, 252, 70, 40)
    return room


def forest_nursery():
    room = plan(interior(384, 'brick', 3), 40)
    d = room.draw
    # Broken greenhouse panes over the seedbeds.
    d.rectangle((0, 0, room.width, WALL_TOP - 1), fill=room_tone(room, 1))
    for x in range(10, room.width, 30):
        d.rectangle((x, 36, x + 26, 80), fill=room_tone(room, 2))
        d.line((x, 36, x + 26, 80), fill=room_tone(room, 3)) if x % 60 else d.polygon([(x + 4, 40), (x + 16, 40), (x + 6, 56)], fill=room_tone(room, 0))
        d.rectangle((x, 36, x + 26, 80), outline=room_tone(room, 6))
    door(room, 6, 28, 'glass')
    # Three seed plates on a trestle.
    table(room, 74, 136, 94, 5)
    for i, x in enumerate((80, 98, 116)):
        d.rectangle((x, 90, x + 14, 94), fill=room_tone(room, 4))
        for k in range(3):
            d.line((x + 3 + k * 4, 90, x + 3 + k * 4, 86 - i), fill=room_tone(room, 8))
    spot(room, 'seed', 104, 76, (80, 82, 130, 94))
    # A potting stand high enough to crouch behind.
    with hide(room, 186, 44, 'duck') as front:
        for y in (FLOOR - 22, FLOOR - 1):
            front.draw.rectangle((162, y - 2, 210, y), fill=room_tone(front, 5))
            for j, px in enumerate(range(166, 206, 9)):
                front.draw.polygon([(px + 1, y - 3), (px + 5, y - 3), (px + 6, y - 8), (px, y - 8)], fill=accent(1))
                front.draw.rectangle((px, y - 9, px + 6, y - 8), fill=accent(2))
                front.draw.line((px + 3, y - 9, px + 3 + (j % 2) * 2 - 1, y - 14), fill=room_tone(front, 8))
        for px in (163, 208):
            front.draw.line((px, FLOOR - 24, px, FLOOR - 1), fill=room_tone(front, 4))
    # Three weathervanes before the windows.
    for i, x in enumerate((240, 266, 292)):
        d.line((x, 70, x, FLOOR - 1), fill=room_tone(room, 7))
        d.line((x - 4, FLOOR - 1, x + 4, FLOOR - 1), fill=room_tone(room, 7))
        d.polygon([(x - 8, 70 + i), (x + 8, 68), (x + 4, 74)], fill=room_tone(room, 9))
    spot(room, 'plant', 266, 60, (232, 66, 301, 110))
    d.rectangle((210, FLOOR - 4, 330, FLOOR - 1), fill=room_tone(room, 4))
    for x in range(214, 330, 6):
        d.line((x, FLOOR - 4, x + 1, FLOOR - 10 - (x * 3) % 6), fill=room_tone(room, 7))
    door(room, 9, 356, 'panel')
    # Seedlings set out in the shape of a child, a red thread at the heart.
    for sx, sy in ((338, 78), (334, 86), (342, 86), (338, 86), (336, 94), (340, 94), (334, 102), (342, 102), (338, 82)):
        d.line((sx, sy, sx, sy + 3), fill=room_tone(room, 9))
        d.point((sx - 1, sy), fill=room_tone(room, 10))
    d.point((338, 88), fill=accent(2))
    d.line((338, 88, 345, 96), fill=accent(2))
    spot(room, 'seedling', 338, 68, (326, 74, 350, FLOOR - 1))
    return room


def forest_refuge():
    room = plan(interior(352, 'planks', 4), 40)
    d = room.draw
    door(room, 8, 28, 'panel')
    # Bunk bed.
    with hide(room, 92, 40, 'underBed') as front:
        for y in (82, 102):
            front.draw.rectangle((64, y, 120, y + 4), fill=room_tone(front, 6))
            front.draw.rectangle((66, y - 3, 118, y), fill=room_tone(front, 8))
        front.draw.rectangle((62, 72, 65, FLOOR - 1), fill=room_tone(front, 3))
        front.draw.rectangle((120, 72, 123, FLOOR - 1), fill=room_tone(front, 3))
    # The last map of the basin, behind cracked glass.
    d.rectangle((168, 38, 234, 80), fill=room_tone(room, 7))
    d.rectangle((171, 41, 231, 77), fill=room_tone(room, 9))
    d.line((178, 70, 200, 52), fill=accent(2))
    d.line((200, 52, 226, 60), fill=accent(2))
    d.line((172, 42, 194, 76), fill=room_tone(room, 11))
    spot(room, 'restore', 201, 34, (168, 38, 235, 81))
    # The flooded door with its height marks.
    d.rectangle((280, 64, 312, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((280, 92, 312, FLOOR - 1), fill=room_tone(room, 3))
    d.line((280, 92, 312, 92), fill=room_tone(room, 8))
    for y in range(74, 106, 5):
        d.line((286, y, 292, y), fill=room_tone(room, 10))
    d.arc((290, 68, 306, 76), 180, 360, fill=accent(3))
    spot(room, 'heights', 296, 56, (280, 64, 312, 110))
    light(room, 201, 56, 40, 'cold')
    # The leather strap of the ranger's bell, on its nail.
    d.point((150, 66), fill=room_tone(room, 9))
    d.line((150, 67, 147, 82), fill=accent(1))
    d.line((150, 67, 153, 82), fill=accent(1))
    d.line((147, 82, 153, 82), fill=accent(2))
    spot(room, 'strap', 150, 58, (142, 62, 158, 86))
    return room


PALETTE = (
    ['#04090a', '#091312', '#0e1d1a', '#152922', '#1e372c', '#2a4636', '#395843', '#4e6d52', '#698668', '#8ba385', '#b3c4a7', '#e1e9d5'],
    ['#3a1c0c', '#7a3516', '#c25a2a', '#ee8a4a', '#ffd09a'],
)

# What drifts in each room besides its weather; see docs/story-format.md.
AMBIENCE = {
    'trailhead': ['stars', 'leaves', 'fireflies'],
    'cabin': ['moths'],
    'ford': ['stars', 'fireflies'],
    'grove': ['stars', 'leaves', 'fireflies'],
    'lookout': ['motes'],
    'hollowYew': ['stars', 'fireflies'],
    'quay': ['stars', 'moths'],
    'windStation': ['motes'],
    'nursery': ['motes'],
    'refuge': ['motes'],
}

ROOMS = {
    'trailhead': forest_trailhead,
    'cabin': forest_cabin,
    'ford': forest_ford,
    'grove': forest_grove,
    'lookout': forest_lookout,
    'hollowYew': forest_yew,
    'quay': forest_quay,
    'windStation': forest_wind,
    'nursery': forest_nursery,
    'refuge': forest_refuge,
}
