"""Bake the playable actor against the actual silhouette of each hiding place.

Only the actor and moving parts are exported. Light, weather and changed
backdrops can still be drawn normally. One row per entrance direction.
"""
from functools import lru_cache

from PIL import Image, ImageChops, ImageDraw, ImageEnhance, ImageFilter, ImageOps

from draw_side_people import GROUND, body, costume, frame, head
from people_art import HAND, INK, LEGS, SHOES, SLEEVE, Figure, palette
from .tiles import FLOOR

SIZE = 48
FRAMES = 7
NEAREST = Image.Resampling.NEAREST


def blank():
    return Image.new('RGBA', (SIZE, SIZE))


# Neck, torso lean, hip, bent knee, heel, leading elbow and hand.
# Soles and elbows meet the same floor as the walking sheet.
POSTURES = {
    'bend': ((25, 23), 12, (21, 33), (28, 37), (22, 44), (30, 30), (32, 34)),
    'kneel': ((27, 29), 22, (20, 38), (31, 40), (19, 44), (33, 35), (34, 39)),
    'low': ((28, 34), 42, (18, 40), (28, 43), (16, 44), (34, 39), (36, 43)),
    'prone': ((30, 39), 78, (16, 41), (12, 43), (5, 43), (34, 44), (39, 43)),
}


@lru_cache(maxsize=None)
def lowered(name, posture):
    look = costume(name)
    colors = palette(look)
    neck, lean, hip, knee, heel, elbow, hand = POSTURES[posture]
    f = Figure(colors.copy(), size=(SIZE, SIZE))
    # The far boot trails while the near knee takes the weight.
    f.line([hip, (hip[0] - 4, 43), (heel[0] - 3, 43)], LEGS, 3)
    f.line([hip, knee, heel], LEGS, 4)
    f.rect((heel[0] - 2, heel[1] - 1, heel[0] + 3, heel[1]), SHOES)
    result = f.pixels()

    coat = Figure(colors.copy(), size=(32, 48))
    body(coat, look, 1, 9, None, 'held')
    torso = coat.pixels().crop((8, 21, 24, 36)).rotate(-lean, resample=NEAREST, expand=True)
    mid = ((neck[0] + hip[0]) // 2, (neck[1] + hip[1]) // 2)
    result.alpha_composite(torso, (mid[0] - torso.width // 2, mid[1] - torso.height // 2))
    arm = Figure(coat.colors, size=(SIZE, SIZE))
    arm.line([neck, elbow, hand], SLEEVE, 3)
    arm.oval((hand[0] - 1, hand[1] - 1, hand[0] + 1, hand[1] + 1), HAND)
    result.alpha_composite(arm.pixels())
    face = Figure(colors, size=(32, 48))
    head(face, look, 1, 9, blink=False, talk=False)
    if posture == 'prone':
        cheek = face.pixels().crop((0, 0, 32, 24)).rotate(-32, NEAREST, expand=True)
        result.alpha_composite(cheek, (neck[0] - 17, GROUND - cheek.height + 5))
    else:
        result.alpha_composite(face.pixels(), (neck[0] - 16, neck[1] - 21))
    # Same one-pixel outline as the walking sprites.
    outline = Image.new('RGBA', result.size, INK)
    outline.putalpha(result.getchannel('A').filter(ImageFilter.MaxFilter(3)))
    outline.alpha_composite(result)
    return outline


# Each entry gives the posture, step into the set and amount of foreground
# between the player and camera. Reverse the strip to emerge from the prop.
MOVES = {
    'duck': [('stand', 0, 0), ('bend', 0, 0), ('bend', 1, .32), ('kneel', 1, .62), ('kneel', 2, .86), ('low', 2, 1), ('low', 2, 1)],
    'crawl': [('stand', 0, 0), ('bend', -1, 0), ('kneel', -2, .15), ('low', -1, .65), ('prone', 0, .9), ('prone', 3, 1), ('prone', 5, 1)],
    'underBed': [('stand', 0, 0), ('bend', -1, 0), ('kneel', -2, 0), ('low', -1, 0), ('prone', 0, .54), ('prone', 3, .84), ('prone', 5, 1)],
    'brush': [('stand', 0, 0), ('reach', 0, .1), ('bend', 1, .35), ('kneel', 2, .65), ('kneel', 3, .9), ('low', 4, 1), ('low', 4, 1)],
    'fabric': [('stand', 0, 0), ('reach', 0, 0), ('reach', 1, .2), ('step', 2, .48), ('back', 3, .72), ('back', 4, .94), ('back', 4, 1)],
    'sidestep': [('stand', 0, 0), ('turn', 0, .1), ('step', 1, .28), ('turn', 3, .55), ('step', 5, .76), ('back', 6, .93), ('back', 6, 1)],
    'wardrobe': [('stand', 0, 0), ('reach', 0, 0), ('turn', 0, 0), ('bend', 0, .45), ('back', 0, 1), ('back', 0, 1), ('back', 0, 1)],
    'shadow': [('stand', 0, 0), ('turn', 0, .12), ('backStep', 0, .35), ('back', 0, .52), ('backStep', 0, .72), ('back', 0, .92), ('back', 0, 1)],
}


@lru_cache(maxsize=None)
def pose(name, which):
    if which in POSTURES:
        return lowered(name, which)
    facing, index = {'stand': (1, 0), 'reach': (1, 4), 'turn': (1, 6), 'step': (1, 8), 'back': (2, 0), 'backStep': (2, 7)}[which]
    actor = blank()
    actor.alpha_composite(frame(name, facing, index, empty_hand=True), (8, 0))
    return actor


def cupboard(front, name, tick):
    """Fold the right leaf towards its hinge, using the door's real panels."""
    box = (17, 1, 31, 36) if name == 'radio' else (18, 2, 34, 34)
    door = front.crop(box)
    opening = (0, 0, 8, 11, 9, 4, 0)[tick]
    leaf = blank()
    gap = blank()
    if opening:
        x, y, right, bottom = box
        gap.paste((18, 17, 24, 255), box)
        leaf.paste(door.resize((door.width - opening, door.height), NEAREST), (x + opening, y))
    return gap, leaf, box


def part_fabric(front, mask, result, tick, direction):
    """A fold opens from the hand down to the hem, then falls back in place."""
    spread = (0, 0, 3, 5, 4, 2, 0)[tick]
    for y in range(9, GROUND):
        width = round(spread * min(1, (y - 9) / 17))
        for i in range(width):
            x = 25 + direction * i
            r, g, b, a = front.getpixel((x, y))
            if a:
                # The inside of the parted fold is in shadow.
                result.putpixel((x, y), (r // 2, g // 2, b // 2, a))
                mask.putpixel((x, y), 0)


def slide_under_bed(actor, mask, direction, behind):
    """Keep the part that has passed the rail in the shadow of the mattress."""
    width = round(actor.width * behind)
    if not width:
        return actor
    left = actor.width - width if direction > 0 else 0
    for x in range(left, left + width):
        rail = mask.crop((x, 0, x + 1, actor.height)).getbbox()
        if rail:
            # Only the gap below the lowest solid pixel opens onto the room.
            actor.paste((0, 0, 0, 0), (x, 0, x + 1, rail[3]))
    entered = (left, 0, left + width, actor.height)
    actor.paste(ImageEnhance.Brightness(actor.crop(entered)).enhance(.55), entered)
    return actor


def hiding_strip(name, motion, front, direction):
    strip = Image.new('RGBA', (FRAMES * SIZE, SIZE))
    for tick, (which, step, behind) in enumerate(MOVES[motion]):
        figure = pose(name, which)
        if direction == -1:
            figure = ImageOps.mirror(figure)
        actor = blank()
        depth = round(3 * behind) if motion not in ('crawl', 'shadow') else 0
        actor.alpha_composite(figure, (direction * step, -depth))
        result = blank()
        mask = front.getchannel('A')
        if motion == 'underBed':
            strip.paste(slide_under_bed(actor, mask, direction, behind), (tick * SIZE, 0))
            continue
        if motion == 'shadow':
            # Recede along the unlit alley, with smaller, darker steps.
            scale = round(SIZE - 11 * behind)
            color = Image.blend(actor, Image.new('RGBA', actor.size, (14, 17, 24)), .82 * behind)
            color.putalpha(actor.getchannel('A'))
            actor = blank()
            actor.alpha_composite(color.resize((scale, scale), NEAREST), ((SIZE - scale) // 2, round(4 * behind)))
        elif motion == 'wardrobe':
            gap, leaf, box = cupboard(front, name, tick)
            result.alpha_composite(gap)
            if tick < FRAMES - 1:
                mask.paste(0, box)
            if behind:
                actor.putalpha(ImageChops.subtract(actor.getchannel('A'), mask))
            if tick < 3:
                result.alpha_composite(leaf)
            result.alpha_composite(actor)
            if tick >= 3:
                result.alpha_composite(leaf)
            strip.paste(result, (tick * SIZE, 0))
            continue
        else:
            # Solid pixels cover the actor progressively; holes between chair
            # legs, hanging coats and reeds retain their original silhouette.
            if motion == 'fabric':
                part_fabric(front, mask, result, tick, direction)
            reveal = Image.new('L', actor.size)
            d = ImageDraw.Draw(reveal)
            if motion in ('sidestep', 'fabric'):
                edge = round(24 + direction * (20 - 40 * behind))
                d.rectangle((edge, 0, SIZE, SIZE) if direction > 0 else (0, 0, edge, SIZE), fill=255)
            else:
                edge = round(SIZE * (1 - behind))
                d.rectangle((0, edge, SIZE, SIZE), fill=255)
            mask = ImageChops.multiply(mask, reveal)
        actor.putalpha(ImageChops.subtract(actor.getchannel('A'), mask))
        result.alpha_composite(actor)
        strip.paste(result, (tick * SIZE, 0))
    return strip


def write_sheet(chapter, rooms, path):
    strips = []
    top = FLOOR - GROUND
    for room, hides in rooms:
        for (x, _, _), (motion, image) in zip(hides, room.foregrounds, strict=True):
            front = image.crop((x - SIZE // 2, top, x + SIZE // 2, top + SIZE))
            for direction in (1, -1):
                strips.append(hiding_strip(chapter, motion, front, direction))
    sheet = Image.new('RGBA', (SIZE * FRAMES, SIZE * len(strips)))
    for i, strip in enumerate(strips):
        sheet.paste(strip, (0, i * SIZE))
    path.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(path, optimize=True)
