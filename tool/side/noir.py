"""Freddy’s rooms, including the bedroom after its shutters close.

Their interactive positions are authored separately in assets/exploration/stages/noir.json.
"""
from PIL import Image, ImageDraw
from PIL.ImageColor import getrgb as rgb

from draw_items import uv_lamp
from .tiles import FLOOR, HEIGHT, Room, interior


def back_door(room, x, kind):
    """A door in the back wall, standing on the floor, centred on x."""
    room.stamp(kind, x, center=True)


def draw(room, shapes):
    """Draw room details using a ramp tone or a specific accent colour."""
    d = room.draw
    for kind, box, tone in shapes:
        fill = room.tone(tone) if isinstance(tone, int) else rgb(tone) + (255,)
        if kind == 'rect':
            d.rectangle(box, fill=fill)
        elif kind == 'oval':
            d.ellipse(box, fill=fill)
        elif kind == 'line':
            d.line(box, fill=fill)
        elif kind == 'poly':
            d.polygon(box, fill=fill)


def facade(room, x0, x1, roof, tone=3, windows=(), door_gap=()):
    """A Paris-style stone front from x0 to x1, its cornice at row roof."""
    d = room.draw
    d.rectangle((x0, roof, x1, FLOOR - 1), fill=room.tone(tone))
    for y in range(roof + 4, FLOOR, 7):
        d.line((x0, y, x1, y), fill=room.tone(tone - 1))
        for x in range(x0 + (y // 7 % 2) * 9, x1, 18):
            d.line((x, y, x, y + 6), fill=room.tone(tone - 1))
    # Mansard with dormers, then the cornice.
    d.polygon([(x0 + 4, roof - 16), (x1 - 4, roof - 16), (x1, roof), (x0, roof)], fill=room.tone(2))
    for x in range(x0 + 14, x1 - 16, 34):
        d.rectangle((x, roof - 14, x + 9, roof - 3), fill=room.tone(4))
        d.rectangle((x + 2, roof - 11, x + 7, roof - 3), fill=room.tone(1))
        d.polygon([(x - 1, roof - 14), (x + 4, roof - 19), (x + 10, roof - 14)], fill=room.tone(4))
    d.rectangle((x0 - 2, roof - 1, x1 + 2, roof + 2), fill=room.tone(tone + 3))
    d.rectangle((x0 - 2, roof + 3, x1 + 2, roof + 3), fill=room.tone(1))
    # Upper storey: tall windows with shutters and a balcony rail.
    for x in windows:
        d.rectangle((x - 1, roof + 9, x + 12, roof + 35), fill=room.tone(tone + 2))
        d.rectangle((x + 1, roof + 11, x + 10, roof + 33), fill=room.tone(1))
        d.line((x + 5, roof + 11, x + 5, roof + 33), fill=room.tone(tone + 1))
        d.line((x + 1, roof + 20, x + 10, roof + 20), fill=room.tone(tone + 1))
        for sx in (x - 6, x + 13):
            d.rectangle((sx, roof + 10, sx + 4, roof + 33), fill=room.tone(tone + 1))
            for y in range(roof + 12, roof + 33, 3):
                d.line((sx + 1, y, sx + 3, y), fill=room.tone(tone - 1))
        d.rectangle((x - 3, roof + 34, x + 14, roof + 35), fill=room.tone(tone + 3))
        for bx in range(x - 2, x + 14, 3):
            d.line((bx, roof + 29, bx, roof + 33), fill=room.tone(1))
    # A plinth along the pavement.
    d.rectangle((x0, FLOOR - 6, x1, FLOOR - 1), fill=room.tone(tone + 1))
    d.line((x0, FLOOR - 7, x1, FLOOR - 7), fill=room.tone(tone + 3))


def alley(ticket=True):
    room = Room(448, outdoor=True)
    d = room.draw
    for y in range(0, 70):
        d.line((0, y, room.width, y), fill=room.tone(1 if y < 26 else 2))
    # Chimneys and roofs further back.
    for x, h in ((20, 14), (150, 8), (236, 18), (330, 6), (420, 12)):
        d.rectangle((x, h, x + 6, 30), fill=room.tone(2))
    facade(room, 0, 188, 30, 3, windows=(24, 70, 116, 160))
    facade(room, 262, 448, 26, 4, windows=(286, 330, 374, 418))
    # The narrow passage between the buildings, lost in the dark.
    d.rectangle((189, 40, 261, FLOOR - 1), fill=room.tone(1))
    for y in range(44, FLOOR, 9):
        d.line((189, y, 261, y), fill=room.tone(2))
    # Pavement, gutter and cobbles.
    d.rectangle((0, FLOOR, room.width, FLOOR + 4), fill=room.tone(6))
    d.line((0, FLOOR, room.width, FLOOR), fill=room.tone(8))
    d.rectangle((0, FLOOR + 5, room.width, FLOOR + 7), fill=room.tone(2))
    d.rectangle((0, FLOOR + 8, room.width, HEIGHT), fill=room.tone(3))
    for y in range(FLOOR + 10, HEIGHT, 5):
        for x in range((y // 5 % 2) * 4, room.width, 8):
            d.rectangle((x, y, x + 5, y + 2), fill=room.tone(4))
    back_door(room, 60, 'door')
    back_door(room, 392, 'door_red')
    room.stamp('wall_lamp', 84, bottom=76, warm=True)
    room.stamp('wall_lamp', 364, bottom=76, warm=True)
    with room.foreground('shadow') as front:
        front.stamp('lantern', 225, bottom=74, warm=True)
        draw(front, [('rect', (231, 74, 233, FLOOR - 1), 2), ('rect', (228, FLOOR - 3, 236, FLOOR - 1), 2)])
    room.stamp('bench_street', 120)
    # Blanc has put his umbrella down beside the bench.
    draw(room, [('poly', [(151, 92), (154, 87), (161, 84), (167, 86), (172, 91), (170, 94), (165, 92), (160, 95), (156, 93)], 1),
                ('line', (151, 91, 160, 85), 7), ('line', (162, 85, 165, 91), 5),
                ('line', (162, 94, 157, 108), 7), ('line', (157, 108, 154, 106), 7)])
    with room.foreground('duck') as front:
        front.stamp('bin_full', 272)
        front.stamp('bin', 288)
    if ticket:
        draw(room, [('rect', (205, 114, 215, 119), 1), ('rect', (205, 113, 214, 118), 11),
                    ('line', (207, 114, 207, 117), 7), ('line', (209, 115, 212, 115), 4),
                    ('line', (211, 117, 212, 117), 6)])
    return room


def umbrella_stand(room):
    """Three hooked handles above a metal drip tray, including the child's yellow umbrella."""
    draw(room, [
        ('oval', (291, 109, 312, 111), 2),
        ('line', (291, 79, 290, 76, 291, 74, 294, 74, 296, 78, 299, 97), 1),
        ('line', (291, 75, 294, 75, 295, 78), 8),
        ('poly', [(295, 80), (298, 77), (301, 95), (297, 99), (293, 84)], 1),
        ('line', (296, 82, 298, 93), 6),
        ('line', (306, 74, 307, 71, 305, 69, 303, 70, 301, 77), 2),
        ('line', (303, 71, 305, 70, 306, 72), 7),
        ('poly', [(301, 76), (304, 78), (303, 96), (298, 99), (298, 88)], 2),
        ('line', (302, 81, 300, 93), 5),
        ('line', (312, 83, 313, 81, 312, 79, 310, 79, 308, 84), '#eeb04a'),
        ('poly', [(306, 83), (310, 85), (308, 93), (303, 99), (302, 97)], '#9d622a'),
        ('poly', [(306, 84), (309, 85), (306, 92), (303, 96)], '#f2c65c'),
        ('line', (307, 85, 305, 90), '#ffe599'), ('line', (304, 90, 307, 91), '#875539'),
        ('rect', (296, 94, 308, 109), 2), ('rect', (297, 95, 307, 107), 5),
        ('rect', (298, 96, 299, 106), 7), ('line', (306, 96, 306, 107), 3),
        ('line', (295, 94, 309, 94), 8), ('rect', (295, 109, 309, 110), 4),
        ('line', (296, 109, 307, 109), 7),
    ])


def office(photo='clipped'):
    room = interior(320, 'damask', 4)
    back_door(room, 30, 'door_glass')
    room.stamp('corkboard', 92, bottom=80)
    draw(room, [('line', (96, 52, 118, 70), '#b03a4a'), ('line', (100, 66, 124, 56), '#b03a4a')])
    room.stamp('empty_photo_mount' if photo == 'removed' else 'class_print', 154, bottom=69)
    if photo == 'clipped':
        draw(room, [('line', (179, 60, 179, 65, 181, 67, 184, 67, 185, 66, 185, 60,
                              184, 59, 182, 59, 182, 64), '#b03a4a'),
                    ('line', (183, 59, 184, 59, 185, 60), '#ef8587')])
    room.stamp('bookcase_tall', 248)
    room.stamp('wall_lamp', 230, bottom=57, warm=True)
    umbrella_stand(room)
    room.stamp('desk', 166)
    # The blotter is two pixels above the worktop. The phone's feet meet it at row 93.
    draw(room, [('line', (200, 84, 203, 86, 202, 89, 205, 91, 204, 93), 2),
                ('poly', [(189, 92), (191, 86), (197, 85), (200, 91), (200, 93), (188, 93)], 1),
                ('oval', (191, 86, 197, 91), 7), ('oval', (193, 87, 195, 89), 2),
                ('line', (190, 92, 198, 92), 4),
                ('poly', [(186, 84), (187, 81), (190, 80), (197, 80), (201, 82), (201, 85),
                          (198, 85), (196, 83), (191, 83), (189, 86), (186, 86)], 1),
                ('line', (188, 82, 190, 81, 197, 81), 6)])
    room.stamp('chair_r', 204)
    # The empty torch lies across a desk drawer pulled partway out.
    draw(room, [('rect', (218, 90, 233, 95), 2), ('rect', (220, 91, 231, 93), 4),
                ('rect', (222, 90, 229, 91), 8), ('rect', (229, 89, 231, 92), 6),
                ('rect', (217, 94, 233, 97), 5), ('line', (223, 95, 227, 95), 8)])
    with room.foreground('duck') as front:
        front.stamp('armchair', 54, flip=True)
    return room


def dresser(room, x0, x1):
    """Rose's kitchen dresser: closed cupboard, worktop and the plate rack above it."""
    d = room.draw
    # Rack: back board, two uprights, two rails of standing plates.
    d.rectangle((x0 + 2, 58, x1 - 2, 86), fill=room.tone(3))
    for px in (x0 + 2, x1 - 4):
        d.rectangle((px, 56, px + 2, 86), fill=room.tone(6))
    d.rectangle((x0, 54, x1, 57), fill=room.tone(7))
    for rail in (70, 84):
        d.rectangle((x0 + 4, rail, x1 - 4, rail + 1), fill=room.tone(7))
        for k, px in enumerate(range(x0 + 7, x1 - 8, 8)):
            d.ellipse((px, rail - 10, px + 6, rail), fill=room.tone(10 if k % 2 else 9))
            d.ellipse((px + 2, rail - 7, px + 4, rail - 3), fill=room.tone(7))
    # Worktop and cupboard doors.
    d.rectangle((x0 - 2, 87, x1 + 2, 90), fill=room.tone(8))
    d.rectangle((x0, 91, x1, FLOOR - 1), fill=room.tone(5))
    mid = (x0 + x1) // 2
    for a, b in ((x0 + 3, mid - 1), (mid + 1, x1 - 3)):
        d.rectangle((a, 94, b, FLOOR - 4), outline=room.tone(3))
    for kx in (mid - 4, mid + 3):
        d.rectangle((kx, 100, kx + 1, 102), fill=room.tone(10))
    d.line((x0, FLOOR - 1, x1, FLOOR - 1), fill=room.tone(3))


def kitchen():
    room = interior(352, 'tiles', 6)
    back_door(room, 28, 'door')
    dresser(room, 52, 100)
    room.stamp('stove', 104)
    room.stamp('sideboard', 140, bottom=FLOOR)
    room.stamp('window_curtains', 200, bottom=80)
    with room.foreground('crawl') as front:
        front.stamp('dining', 196)
    room.stamp('wall_clock', 276, bottom=62)
    # Key board with the room key.
    draw(room, [('rect', (118, 52, 130, 62), 3), ('line', (124, 54, 124, 59), 10), ('rect', (123, 59, 125, 60), 10)])
    # The calendar leaf curls up at one corner; its long edge and the timer's
    # feet both meet the cloth at row 94, before the chair to the right.
    draw(room, [('poly', [(209, 89), (221, 89), (225, 93), (224, 94), (210, 94)], 4),
                ('poly', [(209, 88), (221, 88), (224, 93), (210, 93)], 10),
                ('line', (210, 89, 220, 89), 7), ('line', (213, 91, 218, 91), 6),
                ('line', (221, 88, 221, 90, 223, 91), 8),
                ('oval', (231, 82, 242, 93), 2), ('oval', (232, 83, 241, 92), 8),
                ('oval', (233, 84, 240, 91), 10), ('line', (236, 90, 236, 88, 239, 87), 2),
                ('rect', (235, 81, 238, 82), 4), ('rect', (233, 92, 240, 94), 3),
                ('line', (234, 92, 239, 92), 7)])
    back_door(room, 320, 'door_plain')
    return room


def stairs_down(room, x0, x1):
    """A flight going down through the floor, seen in section, from x0 to x1."""
    d = room.draw
    d.rectangle((x0, FLOOR, x1, HEIGHT), fill=room.tone(1))
    steps = (x1 - x0) // 8
    for i in range(steps):
        x = x0 + i * 8
        y = FLOOR + i * 5
        d.rectangle((x, y, x1, y + 4), fill=room.tone(4))
        d.line((x, y, x1, y), fill=room.tone(7))
    # Banister.
    d.line((x0, FLOOR - 18, x1, FLOOR - 18 + steps * 5), fill=room.tone(7))
    for i in range(0, steps, 2):
        d.line((x0 + i * 8 + 2, FLOOR - 18 + i * 5, x0 + i * 8 + 2, FLOOR + i * 5), fill=room.tone(6))


def stairs_up(room, x0, x1):
    """A flight rising to the floor above along the back wall."""
    d = room.draw
    steps = (x1 - x0) // 8
    for i in range(steps):
        x = x0 + i * 8
        y = FLOOR - (i + 1) * 7
        d.rectangle((x, y, x + 8, FLOOR - 1), fill=room.tone(3))
        d.line((x, y, x + 8, y), fill=room.tone(7))
    d.rectangle((x1, 0, x1 + 4, FLOOR - steps * 7), fill=room.tone(1))


def bedroom(closed=False):
    room = interior(384, 'stripes', 4)
    back_door(room, 28, 'door_plain')
    with room.foreground('wardrobe') as front:
        front.stamp('wardrobe_wood', 52)
    room.stamp('desk', 104)
    # The portable UV lamp stands on the filing cabinet, as it appears in the bag.
    room.image.alpha_composite(uv_lamp(), (104, 65))
    room.stamp('window_small', 186, bottom=78)
    if closed:
        room.stamp('shutters', 178, bottom=82)
        # One blade lets through a sliver of daylight.
        draw(room, [('line', (200, 46, 200, 72), 7)])
    else:
        draw(room, [('rect', (193, 47, 211, 69), 10), ('rect', (201, 47, 203, 69), 5),
                    ('line', (193, 58, 211, 58), 5)])
        for left in (181, 215):
            draw(room, [('rect', (left, 44, left + 6, 73), 3)])
            for y in range(47, 73, 4):
                draw(room, [('line', (left + 1, y, left + 5, y), 6)])
    room.stamp('portrait', 236, bottom=70)
    with room.foreground('underBed') as front:
        front.stamp('bed_single', 262)
    room.stamp('rose_print', 288, bottom=61)
    # Rose retouched the last child in violet and signed beneath the front row.
    draw(room, [('line', (308, 53, 310, 55, 312, 53), '#a29bbd'),
                ('line', (299, 56, 303, 56), '#8b7896'), ('line', (305, 56, 308, 56), '#8b7896')])
    back_door(room, 356, 'door')
    if not closed:
        light = Image.new('RGBA', room.image.size)
        ImageDraw.Draw(light).polygon([(193, 70), (211, 70), (251, 114), (222, 114)], fill=(251, 230, 169, 40))
        room.image.alpha_composite(light)
    draw(room, [('poly', [(233, 109), (244, 109), (248, 113), (236, 114)], 8 if closed else 10)])
    if closed:
        shade = Image.new('RGBA', room.image.size, (14, 14, 33, 75))
        room.image.alpha_composite(shade)
        for x, y in ((237, 110), (241, 111), (246, 112), (251, 113)):
            draw(room, [('rect', (x, y, x + 1, y + 1), '#9dd2c8')])
    return room


def landing():
    room = interior(384, 'planks', 4)
    back_door(room, 28, 'door_plain')
    # Breaker box.
    draw(room, [('rect', (64, 50, 82, 74), 3), ('rect', (66, 52, 80, 72), 5), ('line', (70, 56, 70, 62), 9), ('line', (74, 56, 74, 62), 9), ('line', (78, 56, 78, 62), 9),
                ('line', (73, 74, 73, 100), 2)])
    room.stamp('bob_portrait', 120, bottom=64)
    room.stamp('parted_portrait', 157, bottom=53)
    room.stamp('sailor_portrait', 144, bottom=77)
    room.stamp('chandelier', 180, bottom=58, warm=True)
    back_door(room, 216, 'door_grey')
    room.stamp('shelf_low', 248)
    draw(room, [('rect', (254, 67, 275, 73), 2)])
    for frame in (256, 262, 268):
        draw(room, [('rect', (frame, 69, frame + 4, 71), 7), ('line', (frame + 1, 68, frame + 2, 68), 9)])
    stairs_down(room, 296, 380)
    return room


def bathroom():
    room = interior(288, 'tiles', 7)
    back_door(room, 28, 'door_plain')
    # The uniform on its hook, the badge catching the light.
    draw(room, [('rect', (96, 44, 99, 46), 2), ('poly', [(90, 48), (106, 48), (108, 82), (88, 82)], 2), ('poly', [(96, 48), (100, 48), (98, 60)], 8),
                ('rect', (101, 58, 103, 60), '#d8c48a'), ('line', (98, 62, 98, 80), 1)])
    room.stamp('mirror', 146, bottom=74)
    room.stamp('sink', 148, bottom=96)
    draw(room, [('rect', (157, 96, 159, FLOOR - 1), 6)])
    with room.foreground('duck') as front:
        front.stamp('tub', 206)
    room.stamp('toilet', 258)
    return room


def depot():
    room = interior(448, 'brick', 3)
    d = room.draw
    stairs_up(room, 8, 56)
    # High arched windows on the yard.
    for x in (96, 176, 360):
        d.rectangle((x, 40, x + 30, 78), fill=room.tone(5))
        d.ellipse((x, 30, x + 30, 52), fill=room.tone(5))
        d.rectangle((x + 3, 42, x + 27, 76), fill=room.tone(1))
        d.ellipse((x + 3, 33, x + 27, 50), fill=room.tone(1))
        d.line((x + 15, 33, x + 15, 76), fill=room.tone(5))
        d.line((x + 3, 58, x + 27, 58), fill=room.tone(5))
    back_door(room, 140, 'door')
    room.stamp('clock', 230, bottom=50)
    # The last tram on its chocks, with rails in the floor.
    d.rectangle((0, FLOOR + 2, room.width, FLOOR + 3), fill=room.tone(7))
    d.rounded_rectangle((210, 56, 352, 102), 6, fill=room.tone(5))
    d.rectangle((214, 52, 348, 58), fill=room.tone(4))
    d.rectangle((210, 84, 352, 86), fill=room.tone(8))
    for x in range(220, 320, 20):
        d.rectangle((x, 62, x + 14, 78), fill=room.tone(1))
        d.line((x, 62, x + 14, 62), fill=room.tone(7))
    d.rectangle((326, 62, 340, 100), fill=room.tone(2))
    d.line((280, 52, 300, 30), fill=room.tone(6))
    d.line((300, 30, 300, 26), fill=room.tone(6))
    for x in (228, 252, 310, 334):
        d.ellipse((x - 6, 98, x + 6, FLOOR + 1), fill=room.tone(2))
        d.ellipse((x - 2, 102, x + 2, 106), fill=room.tone(7))
    d.rectangle((208, 100, 354, 104), fill=room.tone(3))
    with room.foreground('duck') as front:
        front.stamp('crates', 372, bottom=FLOOR)
    # The way on to the junction is a dark arch on the right.
    d.rectangle((430, 60, 448, FLOOR - 1), fill=room.tone(0))
    return room


def darkroom():
    room = interior(288, 'planks', 2)
    d = room.draw
    back_door(room, 28, 'door')
    # Safelight.
    draw(room, [('rect', (130, 36, 140, 44), 2), ('rect', (132, 38, 138, 42), '#a02028')])
    # Shelf of chemistry jars.
    d.rectangle((70, 64, 112, 66), fill=room.tone(5))
    for x in (74, 84, 94, 104):
        d.rectangle((x, 54, x + 6, 63), fill=room.tone(7))
        d.rectangle((x + 1, 52, x + 5, 54), fill=room.tone(3))
    # Bench with three developing baths.
    with room.foreground('crawl') as front:
        front.draw.rectangle((140, 84, 210, 88), fill=front.tone(5))
        front.draw.rectangle((144, 88, 148, FLOOR - 1), fill=front.tone(3))
        front.draw.rectangle((202, 88, 206, FLOOR - 1), fill=front.tone(3))
        for x in (144, 166, 188):
            front.draw.rectangle((x, 80, x + 18, 84), fill=front.tone(8))
            front.draw.line((x + 2, 81, x + 16, 81), fill=front.tone(3))
    # Prints drying on a line.
    d.line((216, 46, 278, 50), fill=room.tone(7))
    for hx, hy in ((214, 44), (278, 48)):
        d.rectangle((hx, hy, hx + 2, hy + 3), fill=room.tone(8))
    for x in (222, 240, 258):
        d.rectangle((x, 48, x + 12, 62), fill=room.tone(9))
        d.rectangle((x + 2, 50, x + 10, 60), fill=room.tone(5))
    room.stamp('shelf_low', 240)
    return room


def junction():
    room = interior(352, 'planks', 5)
    d = room.draw
    d.rectangle((0, 60, 6, FLOOR - 1), fill=room.tone(0))
    # Wide window over the tracks.
    d.rectangle((150, 38, 280, 70), fill=room.tone(7))
    d.rectangle((153, 41, 277, 67), fill=room.tone(1))
    for x in range(184, 277, 31):
        d.line((x, 41, x, 67), fill=room.tone(7))
    # Signal bells on a board.
    d.rectangle((72, 44, 124, 70), fill=room.tone(3))
    for x in (80, 98, 116):
        d.ellipse((x - 6, 50, x + 6, 62), fill=room.tone(8))
        d.rectangle((x - 1, 46, x + 1, 50), fill=room.tone(6))
        d.line((x, 62, x, 66), fill=room.tone(9))
    # Lever frame.
    d.rectangle((168, 92, 262, FLOOR - 1), fill=room.tone(3))
    d.line((168, 92, 262, 92), fill=room.tone(7))
    for i, x in enumerate(range(176, 258, 20)):
        lean = (-4, 4, -4, 4, -4)[i]
        d.line((x, 92, x + lean, 74), fill=room.tone(8))
        d.rectangle((x + lean - 1, 72, x + lean + 1, 74), fill='#b03a4a' if i % 2 else room.tone(9))
    back_door(room, 320, 'door_red')
    return room


def studio():
    room = interior(320, 'damask', 5)
    d = room.draw
    back_door(room, 28, 'door_glass')
    # Painted backdrop on a roller.
    d.rectangle((130, 34, 236, 36), fill=room.tone(2))
    d.rectangle((134, 36, 232, FLOOR - 1), fill=room.tone(6))
    for y in range(40, FLOOR, 9):
        d.line((134, y, 232, y + 4), fill=room.tone(7))
    with room.foreground('duck') as front:
        front.stamp('chair', 172)
    # Easel holding the restored plate.
    d.line((84, 62, 76, FLOOR - 1), fill=room.tone(6))
    d.line((92, 62, 100, FLOOR - 1), fill=room.tone(6))
    d.rectangle((74, 70, 102, 92), fill=room.tone(8))
    for gx in range(77, 100, 7):
        for gy in range(73, 90, 6):
            d.rectangle((gx, gy, gx + 5, gy + 4), fill=room.tone(4))
    # View camera on its tripod.
    d.rectangle((252, 62, 278, 80), fill=room.tone(2))
    d.rectangle((244, 66, 252, 76), fill=room.tone(3))
    d.ellipse((238, 67, 246, 75), fill=room.tone(1))
    d.rectangle((276, 58, 286, 84), fill=room.tone(4))
    for x in (256, 265, 274):
        d.line((265, 80, x + (x - 265), FLOOR - 1), fill=room.tone(6))
    room.stamp('floor_lamp', 296, warm=True)
    return room


ROOMS = {'alley': alley, 'alley-without-ticket': lambda: alley(False), 'office': office, 'office-unclipped': lambda: office('unclipped'), 'office-empty-frame': lambda: office('removed'),
         'kitchen': kitchen, 'bedroom': bedroom, 'bedroom-closed': lambda: bedroom(True), 'landing': landing, 'bathroom': bathroom, 'depot': depot,
         'darkroom': darkroom, 'junction': junction, 'studio': studio}
