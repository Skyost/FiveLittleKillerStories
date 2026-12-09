"""Character designs and the part-based pixel shading used in every view."""
from PIL import Image, ImageDraw
from PIL.ImageColor import getrgb as rgb

INK = (24, 22, 40)
DARK = (27, 25, 52)
WARM = (255, 240, 210)

# Parts. Each one keeps its own colour and is shaded on its own.
SKIN, HAIR, COAT, SLEEVE, LEGS, SHOES, SHIRT, TRIM, HAT, BAND, METAL, PROP, PROP2, HAND, CLOAK, BUN = range(1, 17)


def mix(a, b, t):
    return tuple(round(x + (y - x) * t) for x, y in zip(a, b, strict=True))


class Figure:
    """One frame being drawn: a part index per pixel plus unshaded details."""

    def __init__(self, colors, size=(48, 56)):
        self.w, self.h = size
        self.parts = Image.new('L', size)
        self.draw = ImageDraw.Draw(self.parts)
        self.details = []
        self.colors = colors
        self.flat = set()

    def rect(self, box, part):
        self.draw.rectangle(box, fill=part)

    def oval(self, box, part):
        self.draw.ellipse(box, fill=part)

    def poly(self, points, part):
        self.draw.polygon(points, fill=part)

    def line(self, points, part, width=1):
        self.draw.line(points, fill=part, width=width)

    def dot(self, x, y, color):
        self.details.append((x, y, color))

    def clear(self, box):
        self.draw.rectangle(box, fill=0)

    def only(self, box, keep, part):
        """Repaint the pixels of box that already belong to one of keep."""
        for y in range(max(0, box[1]), min(self.h, box[3] + 1)):
            for x in range(max(0, box[0]), min(self.w, box[2] + 1)):
                if self.parts.getpixel((x, y)) in keep:
                    self.parts.putpixel((x, y), part)

    def pixels(self):
        image = Image.new('RGBA', (self.w, self.h))
        px = self.parts.load()
        for y in range(self.h):
            for x in range(self.w):
                part = px[x, y]
                if not part:
                    continue
                base = self.colors[part]
                same = lambda dx, dy: 0 <= x + dx < self.w and 0 <= y + dy < self.h and px[x + dx, y + dy] == part
                color = base
                if part not in self.flat:
                    if not same(0, 1) or not same(1, 0) and not same(2, 0):
                        color = mix(base, DARK, .34)
                    elif not same(0, -1) and same(0, 1) and not same(-1, 0) or not same(0, -1) and part in (HAIR, HAT, METAL, PROP):
                        color = mix(base, WARM, .22)
                    elif not same(-1, 0) and part in (SKIN, HAND):
                        color = mix(base, WARM, .1)
                image.putpixel((x, y), color + (255,))
        for x, y, color in self.details:
            if 0 <= x < self.w and 0 <= y < self.h:
                image.putpixel((x, y), (color if len(color) == 4 else color + (255,)))
        return image


# Look of every character: palette, then build options.
#   hair: short, swept, bob, long, bun, curly, bald, tied
#   hat: fedora, kepi, peaked, beret, bandana, phones, hood, tophat, cone, pillbox, flatcap, beanie, bowler
#   body: jacket, trench, dress, cloak, overalls, apron, stripes, vest, uniform
#   prop: notebook, script, lantern, balls, mic, torch, camera, ticket, scissors, mask, tape, wrench, keys, whistle, pole
PEOPLE = {
    # The five storytellers and the newcomer.
    'noir': dict(skin='#e8b48c', hair='#3c2c2a', coat='#8a7a62', legs='#3b3a48', shoes='#2a2430', shirt='#e9e1cc', trim='#6b2a2e', hat='#4a4652', band='#22202c',
                 hairstyle='short', hat_style='fedora', body='trench', prop='notebook'),
    'stage': dict(skin='#f0c29c', hair='#b0502e', coat='#5c4683', legs='#2e2b45', shoes='#3a2a2a', shirt='#f1e3c0', trim='#e9b949',
                  hairstyle='curly', body='jacket', scarf='#d9b443', prop='script'),
    'forest': dict(skin='#d79a6e', hair='#5a3a26', coat='#3f6a4e', legs='#6a5640', shoes='#3a2a22', shirt='#e7d8a8', trim='#c9853c', hat='#c94f3c', band='#c94f3c',
                   hairstyle='swept', hat_style='bandana', body='jacket', pack='#8a6a42', prop='lantern'),
    'circus': dict(skin='#b97c56', hair='#2a2230', coat='#3c7a80', legs='#3a3348', shoes='#2c2230', shirt='#efe5cf', trim='#d84f45',
                   hairstyle='curly', body='stripes', prop='balls'),
    'radio': dict(skin='#eab498', hair='#262c46', coat='#7c4a5a', legs='#2c3044', shoes='#22222e', shirt='#ddd3c0', trim='#d8b07a', hat='#9aa6aa', band='#2a2e3c',
                  hairstyle='swept', hat_style='phones', body='jacket', prop='mic'),
    'dawn': dict(skin='#e3a982', hair='#3a2e3e', coat='#3d5c86', legs='#384052', shoes='#2a2632', shirt='#e8dcc4', trim='#e3a14e', hat='#e3a14e', band='#c4813a',
                 hairstyle='short', hat_style='beanie', body='jacket', scarf='#e3a14e', prop='torch'),
    # Witnesses.
    'blanc': dict(skin='#e9d5c4', hair='#d8d0c8', coat='#3a4a6a', legs='#2c344c', shoes='#1e1e28', shirt='#e4e0dc', trim='#d8c48a', hat='#2e3a56', band='#d8c48a',
                  hairstyle='short', hat_style='kepi', body='uniform', cape='#2a3450', prop='notebook'),
    'lieutenant': dict(skin='#dcb39c', hair='#4a4048', coat='#4e5466', legs='#30323e', shoes='#1e1e28', shirt='#dedad0', trim='#d9b44a', hat='#3e4252', band='#d9b44a',
                       hairstyle='short', hat_style='peaked', body='uniform', moustache=True, prop='whistle'),
    'rose': dict(skin='#f0d0c0', hair='#2e2630', coat='#6a6c88', legs='#3a3848', shoes='#3a2430', shirt='#efe6da', trim='#c84a5a', hat='#c84a5a', band='#9a3444',
                 hairstyle='bob', hat_style='beret', body='dress', prop='camera'),
    'usher': dict(skin='#e8b493', hair='#5a2f2a', coat='#9a3040', legs='#2e2430', shoes='#2a1a22', shirt='#f0dcc0', trim='#efbe5a', hat='#9a3040', band='#efbe5a',
                  hairstyle='bun', hat_style='pillbox', body='uniform', prop='ticket'),
    'seam': dict(skin='#ebbc92', hair='#6b3a46', coat='#6a5a7a', legs='#3a3040', shoes='#33242c', shirt='#efe0c8', trim='#e6bb86', apron='#e6dccb',
                 hairstyle='bun', body='apron', pins=True, prop='scissors'),
    'mask': dict(skin='#f3ead8', hair='#1e1a26', coat='#2a2236', legs='#1e1a26', shoes='#16141c', shirt='#e8dcc8', trim='#b03a4a', hat='#1c1824', band='#b03a4a',
                 hairstyle='short', hat_style='tophat', body='cloak', cloak_lining='#7a2a3e', face='mask', prop='hatbrim'),
    'ferry': dict(skin='#d9a678', hair='#5a5048', coat='#d6a33a', legs='#3a4650', shoes='#2a2a2a', shirt='#d6d0c0', trim='#8a6a32', hat='#d6a33a', band='#a87c2a',
                  hairstyle='tied', hat_style='souwester', body='trench', prop='pole'),
    'shadow': dict(skin='#1a2430', hair='#1a2430', coat='#22303c', legs='#1a2430', shoes='#141a22', shirt='#22303c', trim='#3a5060', hat='#2e4252', band='#3a5060',
                   hairstyle='short', hat_style='hood', body='cloak', cloak_lining='#16202a', face='void', prop='lantern'),
    'clown': dict(skin='#f6ece0', hair='#4a8ac0', coat='#c8423e', legs='#e6c75a', shoes='#c8423e', shirt='#f6ece0', trim='#efd36a', hat='#efd36a', band='#c8423e',
                  hairstyle='curly', hat_style='cone', body='clown', face='clown', prop='balls'),
    'photographer': dict(skin='#e0b28c', hair='#4b3b34', coat='#5c6a7a', legs='#3a3a44', shoes='#2a2228', shirt='#e8dcc4', trim='#9a6a44', hat='#7a5a44', band='#5a3e30',
                         hairstyle='short', hat_style='flatcap', body='vest', moustache=True, prop='camera'),
    'tailor': dict(skin='#e3bca1', hair='#b8b0b4', coat='#6b5d87', legs='#3a3446', shoes='#2a2230', shirt='#ece4d6', trim='#d5a66f',
                   hairstyle='bald', body='vest', glasses=True, tape='#d5a66f', prop='tape'),
    'engineer': dict(skin='#dfb69d', hair='#8a4a32', coat='#4e6a72', legs='#4e6a72', shoes='#2a2a30', shirt='#d8cfbf', trim='#d8a35f', hat='#8a96a0', band='#2a2e3a',
                     hairstyle='tied', hat_style='phones', body='overalls', prop='wrench'),
    'driver': dict(skin='#dcb39b', hair='#3a3a44', coat='#2f4e66', legs='#2a3242', shoes='#1a1a22', shirt='#e8e0d0', trim='#e9c45a', hat='#2a3a4e', band='#1a2230',
                   hairstyle='short', hat_style='peaked', body='uniform', gloves='#ece6da', prop='keys'),
    # The Prompter steps into every tale in the same bowler hat and waistcoat.
    'prompter': dict(skin='#e6c3a8', hair='#a49e9a', coat='#2e2c38', legs='#3a3846', shoes='#1e1c24', shirt='#efe8da', trim='#b8423a', hat='#26242e', band='#b8423a',
                     hairstyle='short', hat_style='bowler', body='vest', glasses=True, prop='notebook'),
}
PEOPLE['blanc-camera'] = dict(PEOPLE['blanc'], prop='camera')
CAMPERS = ['noir', 'stage', 'forest', 'circus', 'radio', 'dawn']


def palette(look):
    colors = {SKIN: look['skin'], HAIR: look['hair'], COAT: look['coat'], SLEEVE: look['coat'], LEGS: look['legs'], SHOES: look['shoes'],
              SHIRT: look['shirt'], TRIM: look['trim'], HAT: look.get('hat', look['hair']), BAND: look.get('band', look['trim']),
              METAL: '#aab4b8', PROP: '#d8cfbe', PROP2: '#3a3444', HAND: look.get('gloves', look['skin']), CLOAK: look.get('cloak_lining', look['coat']), BUN: look['hair']}
    return {k: rgb(v) for k, v in colors.items()}
