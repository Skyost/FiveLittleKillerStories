"""Build the backdrops and authored chapter layouts used by the side-view game."""
import argparse
import json

from side import circus, dawn, forest, hiding, noir, radio, stage, tiles
from side.scenery import cut_sides

STAGED_CHAPTERS = {
    'stage': stage,
    'forest': forest,
    'circus': circus,
    'radio': radio,
    'dawn': dawn,
}


def build_chapter(chapter):
    tiles.OUT.mkdir(parents=True, exist_ok=True)
    assets = tiles.ROOT / 'assets'
    layouts = assets / 'exploration' / 'stages'
    cover_sheet = assets / 'exploration' / 'covers' / f'{chapter}.png'
    if chapter == 'noir':
        tiles.use_palette(tiles.NOIR_RAMP, tiles.NOIR_ACCENT)
        rooms = {}
        for location, build in noir.ROOMS.items():
            name = f'noir-{location}'
            rooms[name] = build()
            rooms[name].image.save(tiles.OUT / f'{name}.png', optimize=True)
        layout = json.loads((layouts / 'noir.json').read_text(encoding='utf-8'))
        hiding.write_sheet(chapter, [(rooms[r['backdrop']], r.get('hides', [])) for r in layout['rooms']], cover_sheet)
        return

    layouts.mkdir(parents=True, exist_ok=True)
    story = json.loads((assets / 'stories' / f'{chapter}.json').read_text(encoding='utf-8'))
    locations = [room['id'] for room in story['rooms']]
    chapter_art = STAGED_CHAPTERS[chapter]
    builders = chapter_art.ROOMS
    if set(builders) != set(locations) or len(locations) != len(builders):
        raise ValueError(f'Room builders and story locations disagree for {chapter}')

    tiles.use_palette(*chapter_art.PALETTE)
    if chapter == 'forest':
        forest.forest_floor()
    if chapter == 'circus':
        (assets / 'puzzles').mkdir(parents=True, exist_ok=True)
        circus.contact_prints()

    placements = []
    cover_rooms = []
    for location in locations:
        room = builders[location]()
        cover_rooms.append((room, room.meta['hides']))
        if not room.outdoor:
            cut_sides(room)
        backdrop = f'{chapter}-{location}'
        room.image.save(tiles.OUT / f'{backdrop}.png', optimize=True)
        room.meta['backdrop'] = backdrop
        if 'pickup' in room.meta:
            action, empty_set = room.meta['pickup']
            alternate = f'{backdrop}-without-{action}'
            empty_set.save(tiles.OUT / f'{alternate}.png', optimize=True)
            room.meta['backdropsAfter'] = {action: alternate}
        room.meta['ambience'] = chapter_art.AMBIENCE.get(location, [])
        fields = ('width', 'backdrop', 'backdropsAfter', 'spawn', 'weather', 'ambience', 'dark', 'litBy',
                  'doors', 'spots', 'residents', 'hides', 'lights')
        placements.append({k: room.meta[k] for k in fields if k in room.meta and room.meta[k] not in ({}, [])})
    hiding.write_sheet(chapter, cover_rooms, cover_sheet)
    # One room per line, like the hand-authored noir layout.
    rows = ',\n'.join('    ' + json.dumps(room, ensure_ascii=False) for room in placements)
    (layouts / f'{chapter}.json').write_text('{\n  "rooms": [\n' + rows + '\n  ]\n}\n', encoding='utf-8', newline='\n')


def main(default=('noir',)):
    chapters = ('noir', *STAGED_CHAPTERS)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('chapters', metavar='CHAPTER', nargs='*',
                        help=f'Available: {", ".join(chapters)}. Default: {", ".join(default)}.')
    parser.add_argument('--all', action='store_true', help='Build every chapter in story order.')
    args = parser.parse_args()
    if args.all and args.chapters:
        parser.error('Choose either --all or specific chapters.')
    selected = chapters if args.all else args.chapters or default
    for chapter in selected:
        if chapter not in chapters:
            parser.error(f'Unknown chapter {chapter!r}. Choose from {", ".join(chapters)}.')
    try:
        for chapter in selected:
            build_chapter(chapter)
    except FileNotFoundError as error:
        parser.exit(1, f'Missing input: {error.filename}. Run from a full checkout; see tool/README.md.\n')


if __name__ == '__main__':
    main()
