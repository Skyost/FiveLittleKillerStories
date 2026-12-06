/// An opaque outline of scenery in map pixels, with its ground contact depth.
class Scenery {
  /// The first value is the depth, followed by (x, y) pairs around the silhouette.
  Scenery(List<int> polygon) : depth = polygon.first, outline = List.unmodifiable(polygon.skip(1));

  /// A figure with its feet behind this line can be hidden by the silhouette.
  final int depth;

  /// Alternating horizontal and vertical coordinates on the painted map.
  final List<int> outline;
}

/// Row-major grid for camp movement, shared doorways and story checkpoints.
class WorldMap {
  /// Loads author-checked collision rows, the doorway and interaction tiles.
  WorldMap(Map<String, dynamic> data)
    : rows = (data['rows'] as List<dynamic>).cast<String>(),
      spawn = data['spawn'] as int,
      passages = {
        for (final entry in (data['passages'] as Map<String, dynamic>? ?? {}).entries) int.parse(entry.key): entry.value is int ? [entry.value as int] : (entry.value as List<dynamic>).cast<int>(),
      },
      targets = (data['targets'] as Map<String, dynamic>).cast<String, int>(),
      scenery = [for (final p in (data['scenery'] as List<dynamic>? ?? [])) Scenery((p as List<dynamic>).cast<int>())];

  /// Painted objects that share the characters' depth order.
  final List<Scenery> scenery;

  /// A dot is open ground, a hash is an obstacle.
  final List<String> rows;

  /// The entry square on arriving from another location.
  final int spawn;

  /// Walking destination next to each inspectable object.
  final Map<String, int> targets;

  /// Walkable threshold tiles for each destination, ordered across its opening.
  /// A one-tile passage is also accepted as an integer in the story catalogue.
  final Map<int, List<int>> passages;

  /// The closest tile of an entrance when approaching from [from].
  int nearestThreshold(int destination, int from) => passages[destination]!.reduce((best, tile) => distance(from, tile) < distance(from, best) ? tile : best);

  /// Tiles across the map.
  int get width => rows.first.length;

  /// Tiles from north to south.
  int get height => rows.length;

  /// True for a tile the player may occupy.
  bool open(int cell) => cell >= 0 && cell < width * height && rows[cell ~/ width][cell % width] == '.';

  /// Adjacent tile for the four sprite facings south, east, north, west.
  int step(int cell, int facing) {
    final int nx = cell % width + [0, 1, 0, -1][facing];
    final int ny = cell ~/ width + [1, 0, -1, 0][facing];
    final int next = ny * width + nx;
    return nx >= 0 && nx < width && open(next) ? next : cell;
  }

  /// Computes a shortest route, excluding the starting tile.
  List<int> path(int from, int to) {
    if (!open(from) || !open(to) || to == from) {
      return [];
    }
    final List<int> queue = [from];
    final Map<int, int> previous = {from: from};
    for (int i = 0; i < queue.length; i++) {
      final int cell = queue[i];
      if (cell == to) {
        final List<int> route = [];
        int at = to;
        while (at != from) {
          route.add(at);
          at = previous[at]!;
        }
        return route.reversed.toList();
      }
      for (int dir = 0; dir < 4; dir++) {
        final int next = step(cell, dir);
        if (!previous.containsKey(next)) {
          previous[next] = cell;
          queue.add(next);
        }
      }
    }
    return [];
  }

  /// Manhattan distance without row wrapping.
  int distance(int a, int b) => (a % width - b % width).abs() + (a ~/ width - b ~/ width).abs();

  /// Sprite facing when moving between two adjacent tiles.
  int direction(int from, int to) => to == from + width
      ? 0
      : to == from + 1
      ? 1
      : to == from - width
      ? 2
      : 3;
}
