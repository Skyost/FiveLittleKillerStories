part of '../game_app.dart';

/// Shows one pose from a sprite sheet. Portraits use a single front-facing row.
class _Actor extends StatelessWidget {
  const _Actor.topDown(this.name, this.facing, this.frame) : prefix = 'assets/figures/', columns = 8, rows = 4;
  const _Actor.side(this.name, this.facing, this.frame) : prefix = 'assets/exploration/actors/', columns = 10, rows = 4;
  const _Actor.scenery(this.name, this.frame, {required this.columns}) : prefix = 'assets/exploration/motion/', facing = 0, rows = 1;
  const _Actor.gesture(this.facing, this.frame) : name = 'gestures', prefix = 'assets/exploration/motion/', columns = 20, rows = 6;
  const _Actor.vignette(this.facing, this.frame) : name = 'vignettes', prefix = 'assets/exploration/motion/', columns = 4, rows = 4;
  const _Actor.work(this.facing, this.frame) : name = 'work', prefix = 'assets/exploration/motion/', columns = 4, rows = 4;
  const _Actor.hiding(this.name, this.facing, this.frame, {required this.rows}) : prefix = 'assets/exploration/covers/', columns = 7;
  const _Actor.portrait(this.name, this.frame) : prefix = 'assets/portraits/', facing = 0, columns = 6, rows = 1;

  const _Actor.campStrip(this.name, this.frame, {required this.columns}) : prefix = 'assets/camp/', facing = 0, rows = 1;

  final String name;
  final String prefix;
  final int columns;
  final int rows;
  final int facing;
  final int frame;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (ctx, box) => ClipRect(
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            left: -frame * box.maxWidth,
            top: -facing * box.maxHeight,
            width: box.maxWidth * columns,
            height: box.maxHeight * rows,
            child: _Art('$prefix$name.png', fit: BoxFit.fill),
          ),
        ],
      ),
    ),
  );
}
