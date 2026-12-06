"""Build the application icon for every platform. Run with Python and Pillow from the project root.

The icon is a 32 × 32 campfire: the flame is drawn row by row, the logs,
stones and glow are placed around it. Each platform receives it
at its own sizes: sizes that are a multiple of 32 keep sharp pixels, smaller or
fractional ones are reduced from the next multiple. macOS gets a rounded tile
with the usual margin; the other platforms crop or mask the square themselves.
"""
import argparse
import json
import math
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
GRID = 32

NIGHT = (18, 38, 50)
GLOW = ((25, 47, 56), (34, 58, 62), (46, 66, 64))
EMBER = (196, 72, 52)
FLAME = (237, 117, 69)
GOLD = (255, 181, 95)
CORE = (255, 240, 174)
SPARK = (255, 205, 120)
LOG = ((228, 174, 120), (184, 137, 98), (120, 82, 58))
STONE = ((138, 150, 156), (96, 108, 116), (62, 74, 82))

# The flame, row by row: dark edge (R), flame (O), gold (Y) and white core (W).
FLAME_ROWS = (
    '........R.......',
    '.......RO.......',
    '.......RO.....R.',
    '......ROOR...RO.',
    '..R...ROYOR..RO.',
    '..RO..ROYOR.ROOR',
    '.ROO.ROYYOR.ROOR',
    '.ROOR.ROYYOROOOR',
    '.ROYOROYYYOROYOR',
    'ROOYOROYWYYOOYOR',
    'ROYYOOYYWYYOYYOR',
    'ROYYYOYWWWYYYYOR',
    'ROYYYYYWWWYYYYOR',
    '.ROYYYWWWWWYYYOR',
    '.ROYYYWWWWWYYOR.',
    '..ROYYYWWWYYYOR.',
    '...ROOYYYYYOOR..',
    '....RROOOOORR...',
)
FLAME_ORIGIN = (8, 4)
SPARKS = ((9, 5), (22, 3), (6, 10), (25, 7), (19, 1))


def campfire(backdrop=True):
    """The 32 × 32 icon on its night background, or the fire alone on transparency."""
    image = Image.new('RGBA', (GRID, GRID), NIGHT + (255,) if backdrop else (0, 0, 0, 0))
    px = image.load()
    # Concentric light around the fire.
    for y in range(GRID if backdrop else 0):
        for x in range(GRID):
            d = math.hypot(x + 0.5 - 16, (y + 0.5 - 17) * 1.08)
            for radius, colour in zip((14.5, 11.5, 8.5), GLOW):
                if d <= radius:
                    px[x, y] = colour
    # Two crossed logs, each with a light top, a dark underside and a cut end.
    for (x0, y0, x1, y1) in ((8, 27, 23, 20), (9, 20, 24, 27)):
        log(px, x0, y0, x1, y1)
    # The flame, from its dark edge to its white core.
    colours = {'R': EMBER, 'O': FLAME, 'Y': GOLD, 'W': CORE}
    assert all(len(row) == 16 for row in FLAME_ROWS)
    for dy, row in enumerate(FLAME_ROWS):
        for dx, key in enumerate(row):
            if key != '.':
                px[FLAME_ORIGIN[0] + dx, FLAME_ORIGIN[1] + dy] = colours[key]
    # Stones in front of the logs.
    for sx, sy in ((6, 26), (25, 26), (12, 28), (19, 28)):
        stone(px, sx, sy)
    for x, y in SPARKS:
        px[x, y] = SPARK
    return image if not backdrop else image.convert('RGB')


def stone(px, cx, cy):
    """A stone three pixels wide, lit from above."""
    for dx, dy, shade in ((-1, 0, 1), (0, 0, 1), (1, 0, 2), (0, -1, 0), (-1, -1, 0), (1, -1, 1), (-1, 1, 2), (0, 1, 2), (1, 1, 2)):
        px[cx + dx, cy + dy] = STONE[shade]


def log(px, x0, y0, x1, y1):
    """A log two pixels thick between two points, with a cut ring at its lower end."""
    steps = max(abs(x1 - x0), abs(y1 - y0))
    for i in range(steps + 1):
        x = round(x0 + (x1 - x0) * i / steps)
        y = round(y0 + (y1 - y0) * i / steps)
        px[x, y] = LOG[0]
        px[x, y + 1] = LOG[1]
        px[x, y + 2] = LOG[2]
    end = (x0, y0) if y0 > y1 else (x1, y1)
    px[end[0], end[1]] = LOG[1]
    px[end[0], end[1] + 1] = LOG[0]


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
    write(scaled(icon, 512), ROOT / 'docs' / 'icon.png')
    # The Web loading screen draws its own glow around the bare fire.
    write(campfire(backdrop=False), ROOT / 'web' / 'icons' / 'campfire.png')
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
