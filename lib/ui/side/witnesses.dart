part of '../game_app.dart';

/// One actor may leave their usual mark in a room. Both the hit area and
/// proximity checks use the moving feet. The route belongs to this visit.
class _WitnessWalk {
  _WitnessWalk(this.actor, this.x, this.end, {this.delay = 0, this.escort = false});
  final String actor;
  double x;
  final double end;
  int delay;
  final bool escort;
  int stride = 0;
  bool moving = false;
  bool get done => delay == 0 && x == end;
  int get direction => x < end ? 1 : 3;

  static _WitnessWalk? entrance(StageRoom room, Set<String> seen) {
    if (room.backdrop == 'noir-alley' && !seen.any(const {'blanc', 'lieutenant', 'ticket', 'phone'}.contains)) {
      return _WitnessWalk('blanc', room.residents['lieutenant']!.x - 37, room.residents['blanc']!.x, delay: 62);
    }
    if (room.backdrop == 'circus-photoTent' && !seen.contains('photographer')) {
      return _WitnessWalk('photographer', room.doors[7]!.x - 17, room.residents['photographer']!.x, delay: 11);
    }
    return null;
  }

  /// A guide walks a few paces, waits and looks back until we follow.
  static _WitnessWalk? guide(StageRoom room, String discovery, double from) {
    final (String, double)? route = switch ((room.backdrop, discovery)) {
      ('noir-depot', 'rose') => ('rose', room.doors[7]!.x + 30),
      ('stage-foyer', 'voice') => ('usher', room.spots['bell']!.x - 36),
      ('stage-seamstress', 'seam') => ('seam', room.doors[8]!.x - 64),
      ('forest-quay', 'ferry') => ('ferry', room.doors[7]!.x - 33),
      ('circus-photoTent', 'photographer') => ('photographer', room.doors[7]!.x - 32),
      ('radio-cuttingRoom', 'curfew') => ('engineer', room.doors[7]!.x - 38),
      _ => null,
    };
    return route == null ? null : _WitnessWalk(route.$1, from, route.$2, delay: 6, escort: true);
  }

  StageSpot at(StageSpot mark) => StageSpot([x, mark.y, mark.extra]);

  /// The lieutenant questions Blanc across the bins. They break off when
  /// Freddy approaches, even if he has not yet picked up the ticket.
  String? get speaker => actor != 'blanc' || delay <= 4 || delay > 40
      ? null
      : delay >= 23
      ? 'lieutenant'
      : delay < 20
      ? 'blanc'
      : null;
  double get curtain => actor == 'photographer' && !escort ? (delay / 9).clamp(0, 1) : 0;

  void advance(double player, bool addressed) {
    moving = false;
    if (actor == 'blanc' && (addressed || player > x - 36)) {
      delay = 0;
    }
    if (addressed || done) {
      return;
    }
    if (delay > 0) {
      delay--;
      return;
    }
    if (escort && (x - player).abs() > 59 && (end - x).sign == (x - player).sign) {
      return;
    }
    moving = true;
    stride++;
    x += (end - x).clamp(-5, 5);
  }
}

/// Speech that can be interrupted, overheard or missed. It never gives
/// the answer to an investigation or acquires a discovery.
class _Overheard extends StatelessWidget {
  const _Overheard(this.name, this.text, this.lens, this.at);
  final String name;
  final String text;
  final _Lens lens;
  final double at;

  @override
  Widget build(BuildContext context) => _Bubble(name: name, text: text, anchor: lens.at(at, _Bubble.head));
}

/// Words said aloud in a scene: by a witness, by a voice coming from [at]
/// in the room, or by the hero. A long speech is cut into pages that follow
/// one another.
class _Speech {
  _Speech(String text, {required this.name, this.speaker, this.at}) : pages = _Speech.paginate(text);

  /// The witness who talks, if any.
  final Resident? speaker;

  /// Where an unseen voice comes from, in room pixels.
  final Offset? at;

  /// The name shown above the words.
  final String name;

  /// The successive bubbles of the speech.
  final List<String> pages;

  /// The page on screen.
  int page = 0;

  /// Completes once the last page has been read or skipped.
  final Completer<void> done = Completer<void>();

  String get current => pages[page];

  /// Whether another bubble follows this one.
  bool get more => page < pages.length - 1;

  /// How long a page stays before the next one, at an unhurried reading pace.
  Duration get reading => Duration(milliseconds: math.max(3500, current.length * 75));

  /// Splits [text] into pages of about [limit] characters, between
  /// sentences where possible, otherwise after a comma, a semicolon or a
  /// colon, so that no bubble grows taller than three short lines.
  static List<String> paginate(String text, {int limit = _BubbleCard.page}) {
    final List<String> pieces = [
      for (final String sentence in text.trim().split(RegExp(r'(?<=[.!?…»”])\s+(?=[A-ZÀ-ÖØ-Þ«“"(])'))) ..._halve(sentence, limit),
    ];
    final List<String> pages = [];
    for (final String piece in pieces) {
      if (pages.isNotEmpty && pages.last.length + 1 + piece.length <= limit) {
        pages.last = '${pages.last} $piece';
      } else {
        pages.add(piece);
      }
    }
    return pages;
  }

  /// Cuts a sentence longer than [limit] at the pause nearest its middle,
  /// again and again until every part fits.
  static List<String> _halve(String sentence, int limit) {
    if (sentence.length <= limit) {
      return [sentence];
    }
    final List<RegExpMatch> pauses = RegExp(r'(?<=[,;:])\s+').allMatches(sentence).toList();
    if (pauses.isEmpty) {
      return [sentence];
    }
    final RegExpMatch middle = pauses.reduce((a, b) => (a.start - sentence.length / 2).abs() <= (b.start - sentence.length / 2).abs() ? a : b);
    return [..._halve(sentence.substring(0, middle.start), limit), ..._halve(sentence.substring(middle.end), limit)];
  }
}

/// The look shared by every speech bubble, on the set, at the fire and in
/// an interview: the speaker's name, their words and, when [more] is set,
/// an arrow saying that another bubble follows.
class _BubbleCard extends StatelessWidget {
  const _BubbleCard({required this.name, required this.text, this.more = false});

  /// Widest bubble, wherever it is drawn.
  static const double maxWidth = 340;

  /// Characters per bubble. Longer speeches are split with [_Speech.paginate].
  static const int page = 100;

  final String name;
  final String text;
  final bool more;

  @override
  Widget build(BuildContext context) => _Frame(
    fill: const Color(0xf5172530),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(9, 4, 9, 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name.toUpperCase(), style: _label(size: 13)),
          const SizedBox(height: 2),
          Text(text, style: _prose(16).copyWith(height: 1.3)),
          if (more)
            const Align(
              alignment: Alignment.centerRight,
              child: Icon(Icons.keyboard_arrow_down, size: 18, color: _ember),
            ),
        ],
      ),
    ),
  );
}

/// A speech bubble drawn above the head at [anchor], in screen pixels. When
/// [next] is set the bubble can be tapped to move on, and [more] shows that
/// another bubble follows.
class _Bubble extends StatelessWidget {
  const _Bubble({required this.name, required this.text, required this.anchor, this.more = false, this.next, super.key});

  /// Room row just above a standing figure's head.
  static const double head = Stage.floor - 56;

  final String name;
  final String text;
  final Offset anchor;
  final bool more;
  final VoidCallback? next;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final double width = math.min(_BubbleCard.maxWidth, box.maxWidth - 16);
      final double left = (anchor.dx - width / 2).clamp(8, math.max(8, box.maxWidth - width - 8));
      // Keep room for a few lines of text when the head is near the top.
      final double bottom = (box.maxHeight - anchor.dy).clamp(8, math.max(8, box.maxHeight - 150));
      final double tail = (anchor.dx - left).clamp(14, width - 14);
      final Widget bubble = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BubbleCard(name: name, text: text, more: more),
          Padding(
            padding: EdgeInsets.only(left: tail - 6),
            child: const SizedBox(width: 12, height: 8, child: CustomPaint(painter: _BubbleTail())),
          ),
        ],
      );
      return Stack(
        children: [
          Positioned(
            left: left,
            bottom: bottom,
            width: width,
            child: Semantics(
              liveRegion: true,
              button: next != null,
              label: '$name. $text',
              excludeSemantics: true,
              onTap: next,
              child: next == null
                  ? IgnorePointer(child: bubble)
                  : MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(key: const ValueKey('speech-bubble'), behavior: HitTestBehavior.opaque, onTap: next, child: bubble),
                    ),
            ),
          ),
        ],
      );
    },
  );
}

/// The point of a speech bubble, aimed at the speaker.
class _BubbleTail extends CustomPainter {
  const _BubbleTail();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    canvas.drawPath(Path()..addPolygon([Offset.zero, Offset(size.width, 0), Offset(size.width / 2, size.height)], true), ink..color = _rim);
    canvas.drawPath(Path()..addPolygon([const Offset(2, 0), Offset(size.width - 2, 0), Offset(size.width / 2, size.height - 3)], true), ink..color = const Color(0xf5172530));
  }

  @override
  bool shouldRepaint(_BubbleTail oldDelegate) => false;
}
