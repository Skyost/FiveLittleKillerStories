part of '../game_app.dart';

Future<void> _inventory(BuildContext context, Session s, ValueChanged<String> cue) => _sheet<void>(context, strings.bag.title, _Bag(s, cue));

class _Bag extends StatefulWidget {
  const _Bag(this.s, this.cue);
  final ValueChanged<String> cue;
  final Session s;
  @override
  State<_Bag> createState() => _BagState();
}

class _BagState extends State<_Bag> {
  bool combining = false;
  String? first;
  String message = '';
  void _select(String item) {
    final bool assembling = combining && first != null;
    setState(() {
      if (!combining) {
        widget.s.equip(item);
        message = strings.bag.equipped;
      } else if (first == null) {
        first = item;
      } else {
        message = widget.s.combine(first!, item);
        first = null;
        combining = false;
      }
    });
    if (assembling) {
      // The second ingredient can be several rows below the result message.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Scrollable.ensureVisible(context);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Session s = widget.s;
    final List<String> items = s.bag;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          combining
              ? first == null
                    ? strings.bag.chooseFirst
                    : strings.bag.choosePartner(item: s.story.itemName(first!))
              : s.held.isEmpty
              ? strings.bag.emptyHand
              : strings.bag.holding(item: s.story.itemName(s.held).toUpperCase()),
          style: combining ? _prose(16, color: _ember) : _label(),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            if (items.length >= 2)
              _Button(combining ? strings.common.cancel : strings.bag.combine, Icons.join_inner, () {
                setState(() {
                  combining = !combining;
                  first = null;
                  message = '';
                });
              }),
            _Button(strings.bag.returnToPlace, Icons.arrow_back, () => Navigator.pop(context), primary: true),
          ],
        ),
        if (message.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Semantics(liveRegion: true, child: Text(message, style: _prose(16))),
          ),
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Text(strings.bag.empty, style: _prose(17)),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final bool twoColumns = constraints.maxWidth >= 500 && MediaQuery.textScalerOf(context).scale(16) <= 19;
              final double width = twoColumns ? (constraints.maxWidth - 12) / 2 : constraints.maxWidth;
              return Wrap(
                spacing: 12,
                children: [
                  for (final item in items)
                    SizedBox(
                      width: width,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: _ItemIcon(item, lit: item == s.held || item == first),
                        title: Text(s.story.itemName(item)),
                        trailing: item == first
                            ? const Icon(Icons.looks_one_outlined, color: _ember)
                            : item == s.held
                            ? const Icon(Icons.front_hand_outlined, color: _ember)
                            : null,
                        onTap: () => _select(item),
                      ),
                    ),
                ],
              );
            },
          ),
        if (!combining && s.seen.any(_isEvidence)) ...[
          const Divider(),
          Text(strings.inquiry.pocket.toUpperCase(), style: _label()),
          for (final String id in s.seen.where(_isEvidence))
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(s.story.discoveries[id]!.name),
              onTap: () {
                final Discovery proof = s.story.discoveries[id]!;
                _note(context, proof.name, proof.text, document: _document(s, id, widget.cue));
              },
            ),
        ],
      ],
    );
  }

  bool _isEvidence(String id) => switch ((widget.s.story.id, id)) {
    ('noir', 'negatives' || 'ticket') || ('forest', 'tally') || ('radio', 'wax') => true,
    _ => false,
  };
}

/// Pixel icon of a bag item. The file in `assets/items/` is named after the
/// item key used in the tale files and in saves.
@visibleForTesting
String itemIcon(String item) => 'assets/items/$item.png';

/// An item drawn at a whole multiple of its 16-pixel grid, on a dark slot.
class _ItemIcon extends StatelessWidget {
  const _ItemIcon(this.item, {this.size = 32, this.lit = false});
  final String item;

  /// Side of the picture, a multiple of 16; the slot adds a small margin.
  final double size;

  /// Outlines the slot in ember for the held or chosen item.
  final bool lit;
  @override
  Widget build(BuildContext context) => Container(
    width: size + 8,
    height: size + 8,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: _night,
      border: Border.all(color: lit ? _ember : _line, width: lit ? 2 : 1),
      borderRadius: BorderRadius.circular(3),
    ),
    child: Image.asset(
      itemIcon(item),
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.none,
      excludeFromSemantics: true,
      errorBuilder: (context, error, stack) => Icon(Icons.inventory_2_outlined, size: size * .7, color: _quiet),
    ),
  );
}
