part of '../game_app.dart';

/// The notebook keeps the accessible account as well as the original prop.
Widget? _document(Session s, String id, ValueChanged<String> cue, {bool handle = false}) => switch ((s.story.id, id)) {
  ('noir', 'class' || 'frames' || 'camera') => _ClassPrint(
    complete: s.crafted.contains('wholeClassPhoto') || id == 'camera',
    assemble: handle
        ? () {
            if (s.bag.contains('holedClassPhoto') && s.bag.contains('cutOutFace')) {
              s.combine('holedClassPhoto', 'cutOutFace');
            }
          }
        : null,
    canFit: (id == 'frames' || s.seen.contains('frames')) && (id == 'class' || s.seen.contains('class')),
    faceOnly: id == 'frames' && !s.seen.contains('class'),
    cue: cue,
  ),
  ('noir', 'negatives') => _ContactSheet(cue),
  ('radio', 'wax') => _WaxDisc(cue),
  ('stage', 'steps') => _Rehearsal(cue),
  ('forest', 'tally') => _Notches(cue),
  ('circus', 'photo') => _Souvenir(cue),
  ('radio', 'voices') => _Reel(cue),
  ('radio', 'envelope') => _Letter(cue),
  ('noir', 'ticket') => const _Ticket(),
  ('noir', 'map') => const _TramLine(),
  ('stage', 'bill') => _Broadside(strings.explore.cast, const [Icons.wb_twilight, Icons.workspace_premium, Icons.nightlight], _wine),
  ('forest', 'sign') => _Broadside(strings.explore.trees, const [Icons.water, Icons.park, Icons.forest], _evergreen),
  ('circus', 'poster') => _Broadside(strings.explore.fares, const [Icons.star, Icons.nightlight_round, Icons.wb_sunny, Icons.confirmation_number], _wine),
  ('radio', 'plate') => _Broadside(strings.explore.channels, const [Icons.cloud, Icons.anchor, Icons.mic], _blueInk),
  ('dawn', 'page') => _Broadside(strings.explore.lights, const [Icons.lightbulb_outline, Icons.lightbulb, Icons.lightbulb_outline], _blueInk),
  _ => _page('${s.story.id}_$id'),
};

const _parchment = Color(0xffeed9af);
const _wine = Color(0xff822f2d);
const _blueInk = Color(0xff203848);
const _evergreen = Color(0xff264b3a);

class _Paper extends StatelessWidget {
  const _Paper(this.child, {this.color = _wine});
  final Widget child;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(5),
    color: _parchment,
    child: DecoratedBox(
      decoration: BoxDecoration(border: Border.all(width: 2, color: color)),
      child: Padding(padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6), child: child),
    ),
  );
}

/// Three punches on the face. The writing only appears overleaf.
class _Ticket extends StatefulWidget {
  const _Ticket();
  @override
  State<_Ticket> createState() => _TicketState();
}

class _TicketState extends State<_Ticket> {
  bool back = false;
  void _turn() => setState(() => back = !back);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      GestureDetector(
        excludeFromSemantics: true,
        onTap: _turn,
        child: TweenAnimationBuilder<double>(
          duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 380),
          tween: Tween<double>(end: back ? 1 : 0),
          builder: (context, value, child) => Transform.scale(
            scaleY: math.cos(value * math.pi).abs(),
            child: _Paper(
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 78),
                child: Center(
                  child: value < .5
                      ? Column(
                          children: [
                            Text(
                              strings.explore.tram,
                              style: _label(color: _wine, size: 16),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Icon(Icons.park, size: 32, color: _blueInk),
                                SizedBox(width: 38, height: 27, child: CustomPaint(painter: _BridgeStamp())),
                                Icon(Icons.notifications, size: 32, color: _blueInk),
                              ],
                            ),
                          ],
                        )
                      : Transform.rotate(
                          angle: -.04,
                          child: Text(
                            strings.explore.hand,
                            style: _prose(19, color: _blueInk).copyWith(fontStyle: FontStyle.italic, height: 1.2),
                            textAlign: TextAlign.center,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
      TextButton.icon(onPressed: _turn, icon: const Icon(Icons.flip_camera_android_outlined), label: Text(strings.explore.turn)),
    ],
  );
}

class _BridgeStamp extends CustomPainter {
  const _BridgeStamp();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..color = _blueInk;
    canvas.drawRect(const Rect.fromLTWH(1, 6, 36, 16), ink);
    for (final x in [10.0, 28.0]) {
      canvas.drawCircle(Offset(x, 22), 7, ink..color = _parchment);
    }
    canvas.drawRect(const Rect.fromLTWH(0, 3, 38, 2), ink..color = _blueInk);
  }

  @override
  bool shouldRepaint(_BridgeStamp oldDelegate) => false;
}

class _TramLine extends StatefulWidget {
  const _TramLine();
  @override
  State<_TramLine> createState() => _TramLineState();
}

class _TramLineState extends State<_TramLine> {
  int? stop;

  @override
  Widget build(BuildContext context) => _Paper(
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < 4; i++)
          Expanded(
            child: Semantics(
              selected: stop == i,
              child: InkWell(
                onTap: () => setState(() => stop = stop == i ? null : i),
                child: Column(
                  children: [
                    Text(
                      strings.explore.stops[i],
                      style: _display(17, color: _blueInk),
                      textAlign: TextAlign.center,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(child: Container(height: 4, color: i == 0 ? _parchment : _wine)),
                          Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: stop == i ? _blueInk : _parchment,
                              border: Border.all(width: 3, color: _wine),
                            ),
                          ),
                          Expanded(child: Container(height: 4, color: i == 3 ? _parchment : _wine)),
                        ],
                      ),
                    ),
                    if (i == 1 || i == 2)
                      Text(
                        strings.explore.landmarks[i - 1],
                        style: _display(15, color: _wine),
                        textAlign: TextAlign.center,
                      ),
                    if (stop == i)
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: i == 1
                            ? const SizedBox(width: 38, height: 27, child: CustomPaint(painter: _BridgeStamp()))
                            : Icon(const [Icons.park, Icons.account_balance, Icons.notifications, Icons.tram][i], size: 28, color: _blueInk),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// The pictures and localised inscriptions are in reading order.
class _Broadside extends StatefulWidget {
  const _Broadside(this.lines, this.symbols, this.color);
  final List<String> lines;
  final List<IconData> symbols;
  final Color color;
  @override
  State<_Broadside> createState() => _BroadsideState();
}

/// Slide the reading marker from one instruction to the next.
class _BroadsideState extends State<_Broadside> {
  int? lineIndex;
  @override
  Widget build(BuildContext context) => _Paper(
    Column(
      children: [
        for (final (i, line) in widget.lines.indexed)
          Semantics(
            selected: lineIndex == i,
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: widget.color,
                backgroundColor: lineIndex == i ? widget.color : Colors.transparent,
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
              ),
              onPressed: () => setState(() => lineIndex = lineIndex == i ? null : i),
              child: Row(
                children: [
                  Icon(widget.symbols[i], color: lineIndex == i ? _parchment : widget.color, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(line, style: _display(19, color: lineIndex == i ? _parchment : widget.color)),
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
    color: widget.color,
  );
}

Widget? _page(String key) {
  final List<String>? page = strings.inquiry.papers[key];
  return page == null ? null : _FoldedPage(page);
}

/// The player can uncover the bottom half without leaving the discovery.
/// The accessible account survives in the notebook regardless of the fold.
class _FoldedPage extends StatefulWidget {
  const _FoldedPage(this.lines);
  final List<String> lines;
  @override
  State<_FoldedPage> createState() => _FoldedPageState();
}

class _FoldedPageState extends State<_FoldedPage> {
  bool open = false;
  void _fold() => setState(() => open = !open);
  @override
  Widget build(BuildContext context) {
    final Widget margin = open
        ? Text(
            widget.lines.last,
            textAlign: TextAlign.center,
            style: _prose(19, color: _wine).copyWith(fontStyle: FontStyle.italic),
          )
        : const Icon(Icons.expand_more, color: _wine);
    return Column(
      children: [
        GestureDetector(
          onTap: _fold,
          excludeFromSemantics: true,
          child: _Paper(
            Column(
              children: [
                Text(
                  widget.lines.first,
                  textAlign: TextAlign.center,
                  style: _display(20, color: _blueInk),
                ),
                const Divider(color: _wine),
                if (MediaQuery.disableAnimationsOf(context)) margin else AnimatedSize(alignment: Alignment.topCenter, duration: const Duration(milliseconds: 220), child: margin),
              ],
            ),
          ),
        ),
        TextButton.icon(onPressed: _fold, icon: Icon(open ? Icons.unfold_less : Icons.unfold_more), label: Text(open ? strings.inquiry.fold : strings.inquiry.unfold)),
      ],
    );
  }
}
