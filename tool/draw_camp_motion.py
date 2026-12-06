"""Mark the pines and the open water of the clearing for the camp's wind shader.

The shader in shaders/clearing.frag moves only the pixels marked here: red
for the pines, green for the lake. Rerun this script after repainting
assets/camp/clearing.png.
"""
import argparse
from collections import deque
from pathlib import Path

from PIL import Image, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
CAMP = ROOT / 'assets' / 'camp'
# A point of open water, and the corner of the picture the lake stays in.
LAKE_SEED = (520, 10)
LAKE_LEFT = 436
LAKE_BOTTOM = 160


def pine_blue(colour):
    """The night ramp of the pines and the water: almost no red, blue over green."""
    red, green, blue = colour
    return red <= 3 and blue >= green * 1.3


def build(source, target):
    image = Image.open(source).convert('RGB')
    width, height = image.size
    pixels = image.load()
    blue = Image.new('L', image.size)
    marks = blue.load()
    for y in range(height):
        for x in range(width):
            marks[x, y] = 255 if pine_blue(pixels[x, y]) else 0
    # Outlines and grass tufts in the clearing share the ramp, but only the
    # forest and the lake form large masses of it.
    mass = blue.filter(ImageFilter.BoxBlur(4)).point(lambda v: 255 if v > 200 else 0).filter(ImageFilter.MaxFilter(7))
    solid = mass.load()

    lake = set()
    queue = deque([LAKE_SEED])
    while queue:
        x, y = queue.popleft()
        if (x, y) in lake or not (LAKE_LEFT <= x < width and 0 <= y < LAKE_BOTTOM) or not solid[x, y]:
            continue
        lake.add((x, y))
        queue.extend(((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)))

    motion = Image.new('RGB', image.size)
    out = motion.load()
    for y in range(height):
        for x in range(width):
            red, green, blue_level = pixels[x, y]
            if (x, y) in lake:
                # Light streaks on the water move with it; the jetty and the reeds do not.
                if blue_level > red + 20 and blue_level > green:
                    out[x, y] = (0, 255, 0)
            elif solid[x, y] and marks[x, y]:
                out[x, y] = (255, 0, 0)
    motion.save(target, optimize=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    build(CAMP / 'clearing.png', CAMP / 'clearing-motion.png')


if __name__ == '__main__':
    main()
