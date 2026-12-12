"""Draw the gesture, work and running strips in the side-view pixel grid.

All actors face right, reflected at runtime for left. The pivot of a 48 px
cell is (24, 45). Legs are planted on this row except during running flight.
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

from draw_people import finish
from draw_side_people import body, costume, head
from people_art import CAMPERS, HAND, INK, LEGS, PEOPLE, SHOES, SLEEVE, Figure, palette
from side.hiding import lowered

OUT = Path(__file__).resolve().parents[1] / 'assets' / 'exploration' / 'motion'
WORKERS = ['prompter', 'seam', 'rose', 'lieutenant']


def limb(f, root, elbow, hand):
    f.line([root, elbow, hand], SLEEVE, 3)
    x, y = hand
    f.oval((x - 1, y - 1, x + 1, y + 1), HAND)


def outlined(image):
    rim = Image.new('RGBA', image.size, INK)
    rim.putalpha(image.getchannel('A').filter(ImageFilter.MaxFilter(3)))
    rim.alpha_composite(image)
    return rim


def shadow():
    base = Image.new('RGBA', (48, 48))
    ImageDraw.Draw(base).ellipse((17, 45, 31, 47), fill=(8, 10, 18, 110))
    return base


def gesture(name, pose):
    look = costume(name)
    colors = palette(look)
    result = shadow()
    if 4 <= pose <= 6:
        result.alpha_composite(lowered(name, ('bend', 'kneel', 'low')[pose - 4]))
        return result

    running = 11 <= pose <= 14
    recoil = pose in (15, 16)
    stride = pose - 11
    lift = int(running and stride % 2 == 0)
    actor = Image.new('RGBA', result.size)
    coat = Figure(colors.copy(), size=(32, 48))
    body(coat, look, 1, 9, None, 'held')
    head_x, head_y = 0, 0
    arm = Figure(colors.copy(), size=result.size)
    extras = ImageDraw.Draw(actor)
    # Arms swing opposite the leading knee. The rear leg folds at toe-off.
    if running:
        legs = Figure(colors.copy(), size=result.size)
        poses = [
            ((30, 35), (34, 41), (19, 38), (14, 40)),
            ((26, 37), (24, 44), (22, 38), (15, 36)),
            ((19, 38), (14, 40), (30, 35), (34, 41)),
            ((22, 38), (15, 36), (26, 37), (24, 44)),
        ]
        for knee, heel in (poses[stride][:2], poses[stride][2:]):
            legs.line([(24, 32 - lift), knee, heel], LEGS, 3)
            x, y = heel
            legs.rect((x - 1, y - 1, x + 3, y + 1), SHOES)
        elbows = [(20, 26), (24, 28), (30, 26), (26, 27)]
        hands = [(16, 23), (28, 29), (34, 22), (31, 27)]
        far = (stride + 2) % 4
        limb(legs, (26, 22 - lift), elbows[far], hands[far])
        actor.alpha_composite(legs.pixels())
        # Keep the hem back at the hip as the shoulders pitch forward.
        torso = coat.pixels()
        for row in range(20, 37):
            actor.alpha_composite(torso.crop((0, row, 32, row + 1)), (8 + (35 - row) // 5, row - lift))
        head_x, head_y = 3, -lift
        limb(arm, (26, 22 - lift), elbows[stride], hands[stride])
    else:
        actor.alpha_composite(coat.pixels(), (8, 0))
        if recoil:
            head_x, head_y = (-2, -1) if pose == 16 else (-1, 0)
        if pose < 4:
            # Gestures hold their peak briefly, then return along the same arc.
            if name == 'stage':
                head_x, head_y = (0, 1, 3, 4)[pose], (0, 1, 2, 4)[pose]
            elif name == 'forest':
                head_x, head_y = pose // 2, -(pose // 2)
            elif name == 'radio':
                head_x, head_y = -int(pose == 3), pose // 2
            elif name in ('noir', 'seam', 'rose', 'prompter'):
                head_y = int(pose >= 2)

    face = Figure(colors.copy(), size=(32, 48))
    head(face, look, 1, 9, blink=(pose == 3 and name in ('stage', 'radio', 'noir')) or pose == 16, talk=recoil)
    actor.alpha_composite(face.pixels(), (8 + head_x, head_y))

    if not running:
        if pose < 4:
            # Fingertip paths for the hat brim, bow, listening ear, coin,
            # earphone, watch, notebook, needle, camera and police radio.
            hands = {
                'noir': [(30, 26), (33, 21), (33, 16), (32, 13)],
                'stage': [(31, 26), (33, 24), (31, 23), (29, 24)],
                'forest': [(30, 25), (29, 21), (25, 16), (23, 15)],
                'circus': [(30, 27), (32, 25), (32, 24), (32, 25)],
                'radio': [(29, 24), (26, 20), (23, 17), (22, 17)],
                'dawn': [(28, 27), (32, 26), (32, 24), (31, 23)],
                'prompter': [(30, 27), (33, 24), (32, 20), (30, 16)],
                'seam': [(30, 28), (32, 26), (33, 23), (34, 21)],
                'rose': [(29, 27), (32, 24), (32, 21), (32, 18)],
                'lieutenant': [(29, 27), (31, 24), (31, 21), (31, 20)],
            }
            x, y = hands[name][pose]
            elbow = (x - 4 if x >= 29 else 28, min(29, y + 5))
            if name == 'circus':
                cx, cy = [(30, 25), (32, 21), (33, 18), (34, 22)][pose]
                extras.rectangle((cx, cy, cx + int(pose != 1), cy + 1), fill='#ffda7c')
            elif name == 'dawn':
                extras.rectangle((x + 1, y - 2, x + 4, y), fill='#edd89e')
            elif name == 'prompter':
                extras.rectangle((29, 25, 36, 30), fill='#8a4c30')
                extras.line((30, 25, 35, 25), fill='#f0daac')
                extras.line((32, 26, 36 - pose * 2, 24 - pose % 2), fill='#f0daac', width=2)
            elif name == 'seam':
                extras.rectangle((28, 29, 38, 31), fill='#bb9c78')
                extras.line((30, 29, x, y), fill='#ffd8ac')
                extras.line((x, y, x + 2, y - 2), fill='#e9eef8')
            elif name == 'rose':
                extras.rectangle((x - 2, y - 3, x + 4, y), fill='#342b34')
                extras.rectangle((x + 4, y - 2, x + 5, y - 1), fill='#c1c2cd')
            elif name == 'lieutenant':
                extras.rectangle((x, y - 4, x + 2, y + 1), fill='#242331')
                extras.line((x + 2, y - 8, x + 2, y - 4), fill='#565468')
                extras.point((x + 1, y - 3), fill='#ea7a59')
        else:
            elbow, (x, y) = {
                7: ((26, 27), (30, 28)), 8: ((29, 25), (34, 24)),
                9: ((28, 25), (32, 23)), 10: ((29, 24), (32, 22)),
                15: ((28, 25), (31, 22)), 16: ((28, 22), (30, 17)),
                17: ((27, 27), (30, 25)), 18: ((28, 24), (32, 20)),
                19: ((29, 20), (32, 15)),
            }[pose]
            if pose in (9, 10):
                extras.line((x, y, x + 5, y), fill='#ffdb82')
                extras.point((x + 4, y + (1 if pose == 9 else -1)), fill='#ffca64')
                extras.ellipse((x - 1, y - 2, x + 1, y), outline='#ffdb82')
            if pose in (17, 18):
                extras.rectangle((x - 2, y + 1, x + 2, y + 6), outline='#665744')
                extras.rectangle((x - 1, y + 3, x + 1, y + 5), fill='#ffe693')
                extras.point((x, y + 4), fill='#fffce5')
        limb(arm, (24, 22), elbow, (x, y))
    actor.alpha_composite(arm.pixels())
    result.alpha_composite(outlined(actor))
    return result


def sheet(roles, columns):
    atlas = Image.new('RGBA', (48 * columns, 48 * len(roles)))
    for row, name in enumerate(roles):
        for pose in range(columns):
            atlas.paste(gesture(name, pose), (48 * pose, 48 * row))
    return atlas


def firewood():
    """Jason reaches down for a twig, lifts it and flicks it towards the fire."""
    look = PEOPLE['forest']
    atlas = Image.new('RGBA', (48 * 6, 56))
    for pose, (elbow, hand) in enumerate((
        ((24, 36), (30, 40)), ((27, 38), (34, 43)), ((28, 36), (33, 33)),
        ((29, 34), (36, 27)), ((31, 32), (38, 34)), ((27, 36), (32, 36)),
    )):
        person = Figure(palette(look), size=(32, 48))
        body(person, look, 1, 13, None, 'held', seated=True)
        head(person, look, 1, 13 + int(pose < 2), blink=pose == 1, talk=False)
        frame = Image.new('RGBA', (48, 56))
        frame.alpha_composite(person.pixels(), (8, 4))
        if pose in (1, 2, 3):
            x, y = hand
            draw = ImageDraw.Draw(frame)
            draw.line((x - 3, y + 1, x + 8, y - 3), fill='#c68a53', width=2)
            draw.line((x + 4, y - 2, x + 4, y - 5), fill='#e7ae6e')
        arm = Figure(palette(look), size=frame.size)
        limb(arm, (24, 30), elbow, hand)
        frame.alpha_composite(arm.pixels())
        frame = finish(frame, True, 1, world=True)
        atlas.paste(frame.transpose(Image.Transpose.FLIP_LEFT_RIGHT), (pose * 48, 0))
    return atlas


def vignettes():
    """Mask and Lise bow from the waist. The ranger turns to her son.
    Billy's two hands meet in front of his jacket for the opening claps.
    """
    looks = [
        PEOPLE['mask'],
        dict(PEOPLE['rose'], hair='#66344d', hairstyle='bun', hat_style=None,
             coat='#876eab', trim='#fcda91', shirt='#f8eed5'),
        dict(PEOPLE['forest'], hairstyle='tied', hat_style=None, hair='#643738',
             coat='#416252', shirt='#fff4c4', scarf='#d8954a'),
        PEOPLE['stage'],
    ]
    sheet = Image.new('RGBA', (4 * 48, 4 * 48))
    for role, look in enumerate(looks):
        for pose in range(4):
            facing = 1 if role == 2 else 0
            torso = Figure(palette(look), size=(32, 48))
            body(torso, look, facing, 9, None, 'held' if role == 3 else None)
            figure = Image.new('RGBA', (48, 48))
            figure.alpha_composite(torso.pixels(), (8, 0))
            arm = Figure(palette(look), size=(48, 48))
            if role == 3:
                spread = (10, 7, 4, 1)[pose]
                for sign in (-1, 1):
                    limb(arm, (24 + sign * 6, 22), (24 + sign * 8, 27), (24 + sign * spread, 22))
            if role == 2:
                limb(arm, (23, 23), (28, 27), (30 + pose, 29 - 2 * pose))
            figure.alpha_composite(arm.pixels())
            face = Figure(palette(look), size=(32, 48))
            head(face, look, facing, 9, blink=(role < 2 and pose == 3), talk=(role == 2 and pose == 1))
            dip = (0, 1, 3, 6)[pose] if role < 2 else 0
            figure.alpha_composite(face.pixels(), (8, dip))
            if role == 1:
                flower = ImageDraw.Draw(figure)
                flower.line((16, 29, 13, 21), fill='#81aa7a')
                flower.ellipse((10, 18, 15, 23), fill='#ffd4bd')
                flower.rectangle((12, 20, 13, 21), fill='#df8467')
            if role == 2:
                figure = figure.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
            sheet.paste(outlined(figure), (pose * 48, role * 48))
    return sheet


if __name__ == '__main__':
    OUT.mkdir(parents=True, exist_ok=True)
    sheet(CAMPERS, 20).save(OUT / 'gestures.png', optimize=True)
    sheet(WORKERS, 4).save(OUT / 'work.png', optimize=True)
    firewood().save(OUT / 'firewood.png', optimize=True)
    vignettes().save(OUT / 'vignettes.png', optimize=True)
