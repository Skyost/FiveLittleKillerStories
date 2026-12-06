part of '../game_app.dart';

/// Align the soles and their shadow to the same map point used for depth sorting.
class _GroundFigure extends StatelessWidget {
  const _GroundFigure({super.key, required this.feet, required this.world, required this.px, required this.child});
  final Offset feet;
  final WorldMap world;
  final double px;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final Offset origin = feet - const Offset(24, 49);
    return Positioned(
      left: origin.dx * px,
      top: origin.dy * px,
      width: 48 * px,
      height: 56 * px,
      child: ClipPath(
        clipBehavior: Clip.hardEdge,
        clipper: _SceneryClip(world.scenery, feet.dy, origin, px),
        child: child,
      ),
    );
  }
}

/// Cut just the covered pixels out of the figure. Lighting, weather and pointer
/// targets on the original map stay intact on either side of the object.
class _SceneryClip extends CustomClipper<Path> {
  const _SceneryClip(this.scenery, this.depth, this.origin, this.px);
  final List<Scenery> scenery;
  final double depth;
  final Offset origin;
  final double px;

  @override
  Path getClip(Size size) {
    final Rect frame = Offset.zero & size;
    Path visible = Path()..addRect(frame);
    for (final Scenery prop in scenery) {
      if (depth >= prop.depth) {
        continue;
      }
      final List<int> points = prop.outline;
      final silhouette = Path()..moveTo((points[0] - origin.dx) * px, (points[1] - origin.dy) * px);
      for (int i = 2; i < points.length; i += 2) {
        silhouette.lineTo((points[i] - origin.dx) * px, (points[i + 1] - origin.dy) * px);
      }
      silhouette.close();
      if (frame.overlaps(silhouette.getBounds())) {
        visible = Path.combine(PathOperation.difference, visible, silhouette);
      }
    }
    return visible;
  }

  @override
  bool shouldReclip(_SceneryClip old) => scenery != old.scenery || depth != old.depth || origin != old.origin || px != old.px;
}
