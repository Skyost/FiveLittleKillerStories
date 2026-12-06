"""Build the animated clearing fire and use one of its frames for the app icons."""
import argparse
import json
import math
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
CAMP = ROOT / 'assets' / 'camp'
GRID = 64
CELL = 32
FRAMES = 8
NIGHT = (18, 38, 50)
# The lower centre of a flame cell sits at (402, 239) in the clearing.
HEARTH = (402, 239)
FLAME_FOOT = (16, 29)


def flame(frame, low=False):
    """One pose of the fire, including the shorter core late in the vigil."""
    image = Image.new('RGBA', (CELL, CELL))
    draw = ImageDraw.Draw(image)
    cx, base = FLAME_FOOT

    def row(left, y, width, colour):
        draw.rectangle((left, y, left + width - 1, y + 1), fill=colour)

    for offset in (-6, 6):
        height = 6 + (frame + (1 if offset < 0 else 4)) % 6
        for y in range(height):
            bend = math.floor(y / 4 + .5) * (-1 if offset < 0 else 1)
            row(cx + offset + bend, base - 2 - round(y * 1.6), 2 + (height - y) // 3, '#df6c26')
    flicker = (0, 1, 3, 2, 0, -1, 1, 2)
    for layer, (height, colour) in enumerate(((15, '#c95728'), (11, '#ff9e37'), (7, '#ffe28a'))):
        height += flicker[(frame + layer) % FRAMES] - (3 if low else 0)
        for y in range(height):
            u = y / height
            width = int((10 - layer * 2) * (1 - u) + 1)
            drift = round(math.sin(y * .30 + frame * .8) * u * 3)
            row(cx - width + drift, base - round(y * 1.7), 2 * width, colour)
    return image


def flame_strip():
    strip = Image.new('RGBA', (CELL * FRAMES * 2, CELL))
    for low in (False, True):
        for frame in range(FRAMES):
            strip.paste(flame(frame, low), ((int(low) * FRAMES + frame) * CELL, 0))
    return strip


def campfire(backdrop=True):
    """Lift the painted stones out of the clearing and place a game frame on them."""
    left, top = HEARTH[0] - GRID // 2, HEARTH[1] - 40
    with Image.open(CAMP / 'clearing.png') as clearing:
        stones = clearing.convert('RGB').crop((left, top, left + GRID, top + GRID))
    mask = Image.new('L', stones.size)
    rows = ImageDraw.Draw(mask)
    # The outer rim is blue-grey against ochre earth. Keep the warm highlights
    # inside the rim and discard every pixel of ground surrounding it.
    for y in range(223 - top, 259 - top):
        rim = [x for x in range(GRID) if stones.getpixel((x, y))[2] > stones.getpixel((x, y))[0] * .9]
        if rim:
            rows.line((rim[0], y, rim[-1], y), fill=255)
    stones.putalpha(mask)
    image = Image.new('RGBA', stones.size, NIGHT if backdrop else (0, 0, 0, 0))
    image.alpha_composite(stones)
    image.alpha_composite(flame(2), (HEARTH[0] - left - FLAME_FOOT[0], HEARTH[1] - top - FLAME_FOOT[1]))
    return image.convert('RGB') if backdrop else image


def scaled(icon, size):
    """The icon at a given size, with whole pixels wherever the size allows."""
    factor = max(1, math.ceil(size / GRID))
    big = icon.resize((GRID * factor, GRID * factor), Image.NEAREST)
    return big if big.width == size else big.resize((size, size), Image.LANCZOS)


def mac_tile(icon, size):
    """The icon as a macOS tile: a rounded square of 824/1024 with a soft shadow."""
    tile = round(size * 824 / 1024)
    offset = (size - tile) // 2
    art = scaled(icon, tile).convert('RGBA')
    mask = Image.new('L', (tile, tile))
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, tile - 1, tile - 1), radius=round(tile * 0.225), fill=255)
    out = Image.new('RGBA', (size, size))
    shadow = Image.new('RGBA', (size, size))
    shadow.paste((0, 0, 0, 70), (offset, offset + max(1, size // 128)), mask)
    out.alpha_composite(shadow)
    art.putalpha(mask)
    out.alpha_composite(art, (offset, offset))
    return out


def write(image, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)
    print(path.relative_to(ROOT))


def build():
    icon = campfire()
    write(flame_strip(), CAMP / 'flame.png')
    bare = campfire(backdrop=False)
    write(scaled(bare, 512), ROOT / 'docs' / 'icon.png')
    # The Web loading screen draws its own glow around the bare fire.
    write(bare, ROOT / 'web' / 'icons' / 'campfire.png')
    # Web: favicon and installable icons, full bleed so they also work masked.
    write(scaled(icon, 32), ROOT / 'web' / 'favicon.png')
    for size in (192, 512):
        write(scaled(icon, size), ROOT / 'web' / 'icons' / f'Icon-{size}.png')
    # Android launcher densities.
    for density, size in (('mdpi', 48), ('hdpi', 72), ('xhdpi', 96), ('xxhdpi', 144), ('xxxhdpi', 192)):
        write(scaled(icon, size), ROOT / 'android' / 'app' / 'src' / 'main' / 'res' / f'mipmap-{density}' / 'ic_launcher.png')
    # iOS and macOS read their sizes from the asset catalogue.
    ios = ROOT / 'ios' / 'Runner' / 'Assets.xcassets' / 'AppIcon.appiconset'
    for entry in json.loads((ios / 'Contents.json').read_text())['images']:
        size = round(float(entry['size'].split('x')[0]) * int(entry['scale'][0]))
        write(scaled(icon, size), ios / entry['filename'])
    mac = ROOT / 'macos' / 'Runner' / 'Assets.xcassets' / 'AppIcon.appiconset'
    for entry in json.loads((mac / 'Contents.json').read_text())['images']:
        size = round(float(entry['size'].split('x')[0]) * int(entry['scale'][0]))
        write(mac_tile(icon, size), mac / entry['filename'])
    # Windows: one file holding every size the shell asks for.
    ico = ROOT / 'windows' / 'runner' / 'resources' / 'app_icon.ico'
    scaled(icon, 256).save(ico, sizes=[(s, s) for s in (16, 24, 32, 48, 64, 128, 256)])
    print(ico.relative_to(ROOT))
    # Linux: the window icon, also shipped beside the executable.
    write(scaled(icon, 256), ROOT / 'linux' / 'runner' / 'resources' / 'app_icon.png')


def preview(path):
    """A sheet of the icon at a few sizes, to check it by eye."""
    icon = campfire()
    sizes = (16, 32, 48, 96, 256)
    sheet = Image.new('RGB', (sum(sizes) + 20 * (len(sizes) + 1) + 300, 320), (120, 120, 120))
    x = 20
    for size in sizes:
        sheet.paste(scaled(icon, size), (x, 20))
        x += size + 20
    sheet.paste(mac_tile(icon, 256), (x, 20), mac_tile(icon, 256))
    sheet.save(path)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--preview', type=Path, help='only write a preview sheet to this path')
    arguments = parser.parse_args()
    if arguments.preview:
        preview(arguments.preview)
    else:
        build()
