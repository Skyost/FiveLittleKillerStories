/// Evidence the player can put to a friend. Only the successful gesture
/// advances the existing return checkpoint. Pointers and guesses are local.
enum FireProof {
  /// The five positions in Rose's print.
  portrait(5, 4),

  /// Thirteen steps, with four still to climb when Billy fell.
  staircase(13, 8),

  /// The strip shows the hand that Émile held in the dark.
  negative(3, 1),

  /// The sound on the wax after the station stopped transmitting.
  recording(3, 2);

  const FireProof(this.count, this.answer);

  /// Number of positions on this prop.
  final int count;

  /// Zero-based position corroborated by the story.
  final int answer;

  /// Indices refer to evidence in the tale, independent of bag consumption.
  static const List<String> circusEvidence = ['corkNose', 'emileNegative', 'blueThread'];

  /// The two other returns use direct manipulation.
  static FireProof? atReturn(int chapter) => switch (chapter) {
    0 => portrait,
    1 => staircase,
    3 => negative,
    _ => null,
  };

  /// A different hint for each kind of mistake, or null on success.
  int? objection(int index) {
    RangeError.checkValidIndex(index, this, 'index', count);
    if (index == answer) {
      return null;
    }
    return switch (this) {
      portrait || recording => index,
      staircase || negative => index < answer ? 0 : 1,
    };
  }
}

/// Conversations heard in this vigil. A chapter replay cannot give a friend
/// advance knowledge of a later tale, even if its question is still saved.
class FireCircle {
  /// Read directly from the same questions as the journal.
  FireCircle(int chapter, Set<String> asked)
    : wary = chapter >= 1 && asked.contains('noir.photo'),
      shaken = chapter >= 2 && (asked.contains('stage.stairs') || asked.contains('stage.applause')),
      remembers = chapter >= 3 && (asked.contains('forest.mother') || asked.contains('forest.boat')),
      empty = chapter >= 4 && asked.contains('circus.emile');

  /// Freddy keeps checking Adrian against the portrait.
  final bool wary;

  /// Billy has stopped playing his fall for laughs.
  final bool shaken;

  /// Jason remembers there was another passenger.
  final bool remembers;

  /// Michael has tried to perform the trick without his coin.
  final bool empty;

  /// Adrian moves towards the one person who still listens to him.
  bool get isolated => wary && shaken || remembers;

  /// A follow-up when approaching a friend again.
  bool changed(int seat) => switch (seat) {
    0 => wary,
    1 => shaken,
    2 => remembers,
    3 => empty,
    4 => isolated,
    _ => false,
  };
}
