"""Rooms of the stage tale, keyed by their stable story location."""
import math
import random
from .tiles import FLOOR, HEIGHT, Room, interior
from .scenery import (
    accent,
    room_tone,
    chair,
    crate,
    dials,
    door,
    drape,
    footlights,
    hanging_lamp,
    hide,
    light,
    mannequin,
    mirror,
    plan,
    poster,
    rack,
    railing,
    resident,
    shelf,
    spot,
    table,
)


def stage_foyer():
    room = plan(interior(416, 'damask', 5), 60)
    d = room.draw
    # Red carpet running toward the auditorium.
    d.rectangle((0, FLOOR, room.width, FLOOR + 2), fill=accent(1))
    door(room, 1, 28, 'panel')
    # Cloakroom counter with the usher behind it.
    with hide(room, 86, 40, 'fabric') as front:
        rack(front, 64, 108, 70, [(9, 26, 3), (8, 22, 6), (10, 28, 2)])
    d.rectangle((126, 92, 184, FLOOR - 1), fill=room_tone(room, 3))
    d.rectangle((122, 89, 188, 92), fill=room_tone(room, 7))
    for x in range(130, 182, 12):
        d.rectangle((x, 95, x + 8, FLOOR - 4), outline=room_tone(room, 2))
    d.rectangle((136, 86, 146, 89), fill=room_tone(room, 10))
    d.rectangle((148, 86, 156, 89), fill=accent(3))
    spot(room, 'stub', 142, 80)
    resident(room, 'usher', 166, 3)
    # Bill in a gilt frame, chandelier, the act chimes by the auditorium.
    d.rectangle((210, 40, 246, 82), fill=accent(1))
    poster(room, 213, 43, 243, 79, 10, accent(2))
    d.ellipse((222, 54, 234, 66), fill=room_tone(room, 3))
    d.ellipse((225, 56, 233, 64), fill=room_tone(room, 10))
    spot(room, 'bill', 228, 40, (210, 40, 246, 82))
    room.stamp('chandelier', 288, bottom=56, warm=True)
    light(room, 298, 48, 52)
    for i, x in enumerate((316, 330, 344)):
        d.line((x, 70, x, 76), fill=room_tone(room, 7))
        d.ellipse((x - 5 + i, 76, x + 5 - i, 86 - i * 2), fill=accent(2 + i % 2))
    d.rectangle((310, 68, 350, 70), fill=room_tone(room, 8))
    d.rectangle((328, 70, 332, FLOOR - 1), fill=room_tone(room, 6))
    d.rectangle((322, FLOOR - 2, 338, FLOOR - 1), fill=room_tone(room, 7))
    spot(room, 'bell', 330, 62, (309, 66, 351, 88))
    door(room, 2, 388, 'velvet')
    light(room, 388, 70, 30)
    # An unclaimed child's coat on the last hook of the cloakroom.
    d.line((197, 66, 197, 70), fill=room_tone(room, 8))
    d.polygon([(193, 70), (201, 70), (203, 88), (191, 88)], fill=room_tone(room, 1))
    d.polygon([(194, 70), (200, 70), (197, 74)], fill=room_tone(room, 8))
    d.line((197, 74, 197, 87), fill=room_tone(room, 3))
    d.rectangle((193, 78, 195, 80), fill=room_tone(room, 10))
    d.point((200, 82), fill=accent(3))
    spot(room, 'cloak', 197, 60, (189, 64, 205, 90))
    # Pedestal table with the paper bouquet still waiting for its card.
    table(room, 262, 282, 96, 6)
    d.line((272, 82, 270, 96), fill=accent(1))
    d.line((272, 82, 275, 96), fill=accent(1))
    for fx, fy in ((266, 78), (272, 74), (278, 78), (269, 83), (276, 83)):
        d.ellipse((fx - 3, fy - 3, fx + 3, fy + 3), fill=room_tone(room, 11))
        d.point((fx, fy), fill=accent(3))
    spot(room, 'bouquet', 272, 66, (260, 70, 284, FLOOR - 1))
    return room


def stage_dressing():
    room = plan(interior(320, 'stripes', 4), 290)
    d = room.draw
    rack(room, 40, 120, 70, [(12, 28, 6), (10, 26, accent(1)), (14, 32, 3), (11, 24, 8)])
    spot(room, 'moon', 68, 74)
    spot(room, 'hem', 104, 96)
    # Folding screen to slip behind.
    with hide(room, 164, 36, 'sidestep') as front:
        for i, x in enumerate(range(146, 182, 12)):
            front.draw.polygon([(x, 64 + (i % 2) * 2), (x + 12, 64 + ((i + 1) % 2) * 2), (x + 12, FLOOR - 1), (x, FLOOR - 1)], fill=room_tone(front, 6 + i % 2))
            front.draw.line((x, 64, x, FLOOR - 1), fill=room_tone(front, 3))
    # Vanity with the lit mirror and the pot of stage white.
    mirror(room, 214, 54, 250, 84, lights=True)
    # Lise's three marks: jardin and cour outlined, the centre filled white.
    for i, cx in enumerate((222, 232, 242)):
        d.ellipse((cx - 3, 63, cx + 3, 69), outline=room_tone(room, 9), fill=room_tone(room, 11) if i == 1 else None)
    table(room, 204, 262, 96, 5)
    d.ellipse((252, 90, 260, 96), fill=room_tone(room, 11))
    spot(room, 'mirror', 232, 48, (214, 54, 250, 84))
    spot(room, 'chalk', 256, 84)
    chair(room, 222, flip=True)
    light(room, 232, 68, 44)
    door(room, 0, 292, 'panel')
    return room


def stage_stage():
    room = plan(Room(448), 40)
    d = room.draw
    d.rectangle((0, 0, room.width, FLOOR), fill=room_tone(room, 1))
    # Painted cardboard city and the plywood moon.
    rng = random.Random(3)
    x = 60
    while x < 400:
        w, h = rng.randrange(18, 34), rng.randrange(22, 48)
        d.rectangle((x, FLOOR - 12 - h, x + w, FLOOR - 12), fill=room_tone(room, 3))
        for wy in range(FLOOR - 8 - h, FLOOR - 16, 7):
            for wx in range(x + 3, x + w - 3, 6):
                if rng.random() < .4:
                    d.rectangle((wx, wy, wx + 2, wy + 3), fill=accent(2))
        x += w + rng.randrange(0, 6)
    d.line((224, 0, 224, 22), fill=room_tone(room, 6))
    d.ellipse((206, 22, 242, 58), fill=room_tone(room, 9))
    d.ellipse((212, 26, 244, 56), fill=room_tone(room, 7))
    # Wings, borders and the floorboards of the stage.
    with hide(room, 30, 40, 'fabric') as front:
        drape(front, 0, 52, 0, 5)
    drape(room, 396, 448, 0, 5)
    d.rectangle((0, 0, room.width, 14), fill=room_tone(room, 5))
    for x in range(0, room.width, 24):
        d.pieslice((x, 6, x + 24, 22), 0, 180, fill=room_tone(room, 5))
        d.rectangle((x, 12, x + 24, 13), fill=accent(2))
    d.rectangle((0, FLOOR, room.width, FLOOR + 8), fill=room_tone(room, 6))
    for x in range(0, room.width, 18):
        d.line((x, FLOOR + 1, x, FLOOR + 7), fill=room_tone(room, 4))
    d.line((0, FLOOR, room.width, FLOOR), fill=room_tone(room, 8))
    d.rectangle((0, FLOOR + 9, room.width, HEIGHT), fill=room_tone(room, 2))
    footlights(room, 0, room.width)
    # Chalk marks in three rows.
    for row, y in enumerate((FLOOR + 2, FLOOR + 4, FLOOR + 6)):
        for x in (196 + row * 8, 232 - row * 6):
            d.line((x, y, x + 4, y), fill=room_tone(room, 10))
    spot(room, 'marks', 224, 104)
    # The painted cloth hiding the little theatre, then the closed music stand.
    d.rectangle((96, 44, 132, FLOOR - 13), fill=room_tone(room, 6))
    for y in range(48, FLOOR - 14, 6):
        d.line((96, y, 132, y + 3), fill=room_tone(room, 7))
    d.polygon([(124, 70), (132, 64), (132, FLOOR - 13), (124, FLOOR - 13)], fill=room_tone(room, 0))
    room.meta['doors']['6'] = {'x': 114}
    spot(room, 'threshold', 114, 58, (96, 44, 132, 99))
    d.line((300, 90, 300, FLOOR - 1), fill=room_tone(room, 7))
    d.line((294, FLOOR - 1, 306, FLOOR - 1), fill=room_tone(room, 7))
    d.polygon([(290, 80), (310, 80), (312, 92), (288, 92)], fill=room_tone(room, 4))
    d.rectangle((294, 84, 306, 88), fill=accent(2))
    spot(room, 'score', 300, 74)
    # Turnstile of the fly gallery and the ladder up.
    d.ellipse((362, 70, 382, 90), outline=room_tone(room, 8))
    for a in range(0, 360, 60):
        d.line((372, 80, 372 + 10 * math.cos(math.radians(a)), 80 + 10 * math.sin(math.radians(a))), fill=room_tone(room, 8))
    d.rectangle((370, 90, 374, FLOOR - 1), fill=room_tone(room, 6))
    spot(room, 'lift', 372, 66, (362, 70, 382, 94))
    door(room, 3, 422, kind='up')
    door(room, 0, 4, kind='edge')
    resident(room, 'prompter', 170, 1)
    light(room, 224, 40, 64, 'cold')
    return room


def stage_flyloft():
    room = plan(Room(384), 40, dark=True)
    d = room.draw
    d.rectangle((0, 0, room.width, HEIGHT), fill=room_tone(room, 0))
    # Battens and ropes falling into the void.
    for x in range(20, room.width, 34):
        d.line((x, 0, x, FLOOR - 1), fill=room_tone(room, 2))
    for y in (18, 40):
        d.rectangle((0, y, room.width, y + 2), fill=room_tone(room, 3))
    for x in range(30, room.width, 52):
        d.rectangle((x, 42, x + 3, 70), fill=room_tone(room, 4))
        d.rectangle((x - 2, 70, x + 5, 74), fill=room_tone(room, 5))
    # Catwalk grating over the stage, the stage far below.
    d.rectangle((0, FLOOR, room.width, FLOOR + 4), fill=room_tone(room, 5))
    for x in range(0, room.width, 4):
        d.line((x, FLOOR + 1, x + 2, FLOOR + 3), fill=room_tone(room, 2))
    d.line((0, FLOOR, room.width, FLOOR), fill=room_tone(room, 8))
    for y in range(FLOOR + 10, HEIGHT, 6):
        d.line((0, y, room.width, y), fill=room_tone(room, 1))
    d.ellipse((150, 132, 290, 150), fill=room_tone(room, 2))
    railing(room, 0, room.width, 88, 6)
    # Lamp diagram pinned to the batten and the three chase levers on copper wire.
    d.rectangle((104, 42, 138, 66), fill=room_tone(room, 9))
    for i, cx in enumerate((112, 121, 130)):
        d.ellipse((cx - 3, 50, cx + 3, 56), outline=room_tone(room, 3), fill=room_tone(room, 9) if i != 1 else room_tone(room, 3))
    d.line((110, 60, 132, 60), fill=room_tone(room, 4))
    spot(room, 'diagram', 121, 40, (104, 42, 138, 66))
    for i, x in enumerate((214, 232, 250)):
        d.line((x, 40, x, 62), fill=accent(2))
        d.ellipse((x - 4, 62, x + 4, 70), fill=accent(3 if i != 1 else 1))
        d.line((x, 90, x + 4, 78), fill=room_tone(room, 8))
        d.rectangle((x + 3, 75, x + 6, 78), fill=room_tone(room, 9))
    spot(room, 'practice', 232, 56, (204, 59, 260, 79))
    light(room, 232, 64, 26)
    with hide(room, 315, 36, 'duck') as front:
        crate(front, 300, 30, 18, tone=4)
        front.draw.rectangle((296, FLOOR - 30, 334, FLOOR - 19), fill=room_tone(front, 3))
    door(room, 2, 30, kind='down')
    door(room, 4, 356, kind='down')
    return room


def stage_pit():
    room = plan(interior(352, 'planks', 3), 40, dark=True)
    d = room.draw
    door(room, 3, 30, kind='up')
    # Harp with the mute caught in its strings.
    d.polygon([(72, FLOOR - 1), (78, 68), (100, 76), (88, FLOOR - 1)], outline=room_tone(room, 8))
    for x in range(79, 97, 3):
        d.line((x, 71 + (x - 78) // 3, x - 3 + (x - 78) // 4, FLOOR - 4), fill=room_tone(room, 6))
    d.rectangle((84, 88, 89, 93), fill=room_tone(room, 2))
    spot(room, 'reed', 86, 78)
    # Grand piano, open, with empty glove fingers on the keys.
    with hide(room, 168, 40, 'crawl') as front:
        front.draw.polygon([(118, 92), (196, 92), (210, 98), (118, 98)], fill=room_tone(front, 6))
        front.draw.line((118, 92, 196, 92), fill=room_tone(front, 8))
        front.draw.polygon([(124, 92), (186, 70), (190, 73), (132, 92)], fill=room_tone(front, 5))
        front.draw.rectangle((114, 97, 126, 100), fill=room_tone(front, 10))
        for x in range(115, 126, 2):
            front.draw.point((x, 96), fill=room_tone(front, 9))
        for x in (122, 200):
            front.draw.rectangle((x, 98, x + 3, FLOOR - 1), fill=room_tone(front, 5))
    spot(room, 'piano', 150, 78, (114, 72, 205, 101))
    # Music stand with Lise's notebook, lit by its small lamp.
    d.line((272, 92, 272, FLOOR - 1), fill=room_tone(room, 7))
    d.line((266, FLOOR - 1, 278, FLOOR - 1), fill=room_tone(room, 7))
    d.polygon([(262, 78), (282, 78), (284, 92), (260, 92)], fill=room_tone(room, 4))
    d.rectangle((265, 80, 279, 90), fill=room_tone(room, 10))
    d.line((283, 78, 283, 70), fill=room_tone(room, 7))
    hanging_lamp(room, 276, 74, 3, 70)
    d.line((276, 70, 283, 70), fill=room_tone(room, 7))
    spot(room, 'lise', 272, 66)
    light(room, 274, 76, 30)
    door(room, 5, 324, 'velvet')
    # The accompanist's stool, with a schoolboy's sheet under its cushion.
    d.rectangle((230, 101, 246, 103), fill=room_tone(room, 7))
    d.rectangle((232, 99, 244, 101), fill=accent(1))
    for x in (231, 244):
        d.line((x, 104, x, FLOOR - 1), fill=room_tone(room, 5))
    d.rectangle((236, 97, 242, 99), fill=room_tone(room, 10))
    spot(room, 'bench', 238, 88, (228, 94, 250, FLOOR - 1))
    return room


def stage_curtain():
    room = plan(Room(352), 40)
    d = room.draw
    d.rectangle((0, 0, room.width, HEIGHT), fill=room_tone(room, 0))
    drape(room, 0, 70, 0, 4)
    drape(room, 300, 352, 0, 4)
    d.rectangle((0, 0, room.width, 12), fill=room_tone(room, 4))
    d.rectangle((0, FLOOR, room.width, FLOOR + 8), fill=room_tone(room, 4))
    d.line((0, FLOOR, room.width, FLOOR), fill=room_tone(room, 7))
    d.rectangle((0, FLOOR + 9, room.width, HEIGHT), fill=room_tone(room, 1))
    # One white beam from the gallery.
    d.polygon([(198, 12), (226, 12), (256, FLOOR - 1), (168, FLOOR - 1)], fill=room_tone(room, 2))
    d.polygon([(206, 12), (218, 12), (236, FLOOR - 1), (188, FLOOR - 1)], fill=room_tone(room, 3))
    for y in range(20, FLOOR, 13):
        d.point((200 + (y * 7) % 30, y), fill=room_tone(room, 7))
    d.ellipse((168, FLOOR - 3, 252, FLOOR + 5), fill=room_tone(room, 6))
    door(room, 4, 30, 'velvet')
    resident(room, 'mask', 214, 3)
    light(room, 212, 60, 70, 'cold')
    # Lise's mark, taped downstage, where her bow never came.
    d.line((114, FLOOR + 2, 126, FLOOR + 6), fill=room_tone(room, 10))
    d.line((114, FLOOR + 6, 126, FLOOR + 2), fill=room_tone(room, 10))
    spot(room, 'tribute', 120, 84, (108, 92, 132, FLOOR + 8))
    return room


def stage_model():
    room = plan(interior(320, 'planks', 4), 40)
    d = room.draw
    door(room, 2, 28, 'panel')
    # Register of roles on a lectern.
    d.polygon([(64, 86), (90, 82), (92, 88), (66, 92)], fill=room_tone(room, 9))
    d.line((78, 90, 78, FLOOR - 1), fill=room_tone(room, 5))
    d.line((70, FLOOR - 1, 86, FLOOR - 1), fill=room_tone(room, 5))
    spot(room, 'cast', 78, 74)
    # The model theatre on its workbench, under the lamp.
    table(room, 124, 212, 92, 5)
    d.rectangle((140, 64, 196, 92), fill=room_tone(room, 2))
    d.rectangle((136, 60, 200, 66), fill=room_tone(room, 6))
    d.rectangle((144, 68, 192, 90), fill=room_tone(room, 1))
    for gx in range(146, 190, 15):
        for gy in range(70, 88, 8):
            d.rectangle((gx, gy, gx + 13, gy + 6), fill=room_tone(room, 3 + (gx + gy) % 3))
    d.rectangle((140, 66, 148, 90), fill=accent(1))
    d.rectangle((188, 66, 196, 90), fill=accent(1))
    # The last seat folds up after the player studies the model.
    for x in range(150, 187, 8):
        d.rectangle((x, 78, x + 6, 86), fill='#491b34', outline='#171420')
        d.rectangle((x, 86, x + 6, 88), fill='#aa4350', outline='#692339')
        d.line((x, 86, x + 6, 86), fill='#daa06c')
    hanging_lamp(room, 168, 52, 3)
    spot(room, 'model', 168, 54, (136, 60, 201, 92))
    light(room, 168, 62, 40)
    shelf(room, 224, 270, 60, [(8, 10, 7), (10, 14, 5), (6, 8, 9), (9, 12, 6)])
    with hide(room, 251, 34, 'duck') as front:
        crate(front, 236, 30, 22, tone=4)
    door(room, 7, 292, 'panel')
    spot(room, 'audience', 248, 52, (226, 56, 270, 74))
    return room


def stage_seamstress():
    room = plan(interior(384, 'damask', 4), 40)
    d = room.draw
    door(room, 6, 28, 'panel')
    # Swatch board of the linings.
    d.rectangle((54, 40, 92, 72), fill=room_tone(room, 8))
    for i, c in enumerate((room_tone(room, 10), accent(2), accent(3))):
        d.rectangle((58 + i * 11, 46, 66 + i * 11, 66), fill=c)
    spot(room, 'lining', 73, 38, (54, 40, 92, 72))
    # Bolts of cloth to hide among.
    with hide(room, 134, 36, 'sidestep') as front:
        for i, x in enumerate((116, 128, 140)):
            front.draw.rectangle((x, FLOOR - 34 + i * 4, x + 10, FLOOR - 1), fill=room_tone(front, 5 + i))
            front.draw.ellipse((x, FLOOR - 37 + i * 4, x + 10, FLOOR - 31 + i * 4), fill=room_tone(front, 7 + i))
    # Cutting table with the thimble, the seamstress at work.
    table(room, 180, 280, 92, 6, cloth=accent(1))
    d.ellipse((240, 99, 246, 105), fill=room_tone(room, 9))
    resident(room, 'seam', 250, 3)
    hanging_lamp(room, 230, 60, 4)
    light(room, 230, 68, 44)
    # Dress form wearing the rehearsal coat.
    mannequin(room, 320, coat=room_tone(room, 2))
    spot(room, 'coat', 320, 62, (306, 68, 334, 104))
    door(room, 8, 356, 'glass')
    return room


def stage_sound():
    room = plan(interior(320, 'planks', 3), 40, dark=True)
    d = room.draw
    door(room, 7, 28, 'panel')
    # Quilted curtain.
    with hide(room, 68, 32, 'fabric') as front:
        front.draw.rectangle((52, 34, 84, FLOOR - 1), fill=room_tone(front, 5))
        for y in range(36, FLOOR, 8):
            for x in range(54, 84, 8):
                front.draw.rectangle((x, y, x + 5, y + 5), outline=room_tone(front, 3))
    # Foley table: sand roller, a thunder sheet, the box of pebbles.
    d.rectangle((104, 30, 150, 34), fill=room_tone(room, 6))
    d.polygon([(110, 34), (146, 34), (150, 70), (106, 70)], fill=room_tone(room, 7))
    for y in range(38, 70, 5):
        d.line((108, y, 148, y + 1), fill=room_tone(room, 8))
    table(room, 98, 166, 94, 5)
    d.ellipse((104, 84, 122, 94), fill=room_tone(room, 6))
    d.rectangle((134, 86, 154, 94), fill=room_tone(room, 3))
    for x in range(136, 152, 4):
        d.point((x, 88), fill=room_tone(room, 9))
    spot(room, 'foley', 132, 74, (104, 70, 155, 94))
    # Desk with the red on-air light.
    d.rectangle((206, 88, 262, 100), fill=room_tone(room, 4))
    d.line((206, 88, 262, 88), fill=room_tone(room, 7))
    dials(room, 212, 90, 256, 98, 4, 2)
    d.rectangle((210, 100, 258, FLOOR - 1), fill=room_tone(room, 2))
    d.rectangle((231, 70, 233, 87), fill=room_tone(room, 6))
    d.rectangle((226, 86, 238, 87), fill=room_tone(room, 6))
    d.ellipse((228, 62, 236, 70), fill=accent(3))
    spot(room, 'cue', 232, 56, (206, 60, 262, 100))
    light(room, 232, 66, 30, 'red')
    door(room, 9, 292, 'panel')
    return room


def stage_rehearsal():
    room = plan(interior(352, 'planks', 5), 40)
    d = room.draw
    door(room, 8, 28, 'panel')
    # Barre, piano cover and the white line splitting the parquet.
    d.line((50, 90, 160, 90), fill=room_tone(room, 9))
    for x in (56, 154):
        d.line((x, 90, x, 96), fill=room_tone(room, 7))
    d.rectangle((166, FLOOR, 170, FLOOR + 7), fill=room_tone(room, 11))
    d.line((167, FLOOR - 1, 169, FLOOR - 1), fill=room_tone(room, 11))
    d.rectangle((132, FLOOR - 4, 140, FLOOR - 1), fill=room_tone(room, 10))
    d.rectangle((142, FLOOR - 4, 150, FLOOR - 1), fill=room_tone(room, 10))
    spot(room, 'steps', 146, 102)
    # Mirror wall: the other half of the room, reflected.
    mirror(room, 184, 36, 330, 100, tone=4)
    for x in range(218, 330, 36):
        d.line((x, 36, x, 100), fill=room_tone(room, 7))
    d.line((190, 90, 326, 90), fill=room_tone(room, 7))
    spot(room, 'restore', 256, 40, (210, 44, 300, 90))
    with hide(room, 82, 40, 'duck') as front:
        front.draw.rectangle((60, 94, 104, FLOOR - 1), fill=room_tone(front, 3))
        front.draw.polygon([(58, 94), (106, 94), (102, 88), (62, 88)], fill=room_tone(front, 4))
    light(room, 256, 30, 60, 'cold')
    return room


PALETTE = (
    ['#0a0610', '#150a19', '#211025', '#2f1533', '#401c42', '#542552', '#6b3162', '#854670', '#a2617f', '#c08a95', '#dcb6b2', '#f4e4d6'],
    ['#3a2a0c', '#7a5a18', '#c2952a', '#eecb5a', '#fff0a8'],
)

# What drifts in each room besides its weather; see docs/story-format.md.
AMBIENCE = {
    'foyer': ['moths', 'motes'],
    'dressingRoom': ['motes'],
    'stage': ['motes'],
    'flyLoft': ['motes'],
    'pit': ['motes'],
    'curtainCall': ['petals'],
    'modelShop': ['motes'],
    'seamstress': ['motes'],
    'soundBooth': ['sparks'],
    'rehearsal': ['motes'],
}

ROOMS = {
    'foyer': stage_foyer,
    'dressingRoom': stage_dressing,
    'stage': stage_stage,
    'flyLoft': stage_flyloft,
    'pit': stage_pit,
    'curtainCall': stage_curtain,
    'modelShop': stage_model,
    'seamstress': stage_seamstress,
    'soundBooth': stage_sound,
    'rehearsal': stage_rehearsal,
}
