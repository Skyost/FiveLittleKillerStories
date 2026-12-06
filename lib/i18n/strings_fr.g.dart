///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsFr = Translations; // ignore: unused_element

class Translations with BaseTranslations<AppLocale, Translations> {
  /// Returns the current translations of the given [context].
  ///
  /// Usage:
  /// final strings = Translations.of(context);
  static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
    : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
      _meta =
          meta ??
          TranslationMetadata(
            locale: AppLocale.fr,
            overrides: overrides ?? {},
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver,
          );

  /// Metadata for the translations of <fr>.
  final TranslationMetadata<AppLocale, Translations> _meta;
  @override
  TranslationMetadata<AppLocale, Translations> get $meta => _meta;

  late final Translations _root = this; // ignore: unused_field

  Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

  // Translations
  late final Translations$bag$fr bag = Translations$bag$fr.internal(_root);
  late final Translations$broadcast$fr broadcast = Translations$broadcast$fr.internal(_root);
  late final Translations$camp$fr camp = Translations$camp$fr.internal(_root);
  late final Translations$chapters$fr chapters = Translations$chapters$fr.internal(_root);
  late final Translations$common$fr common = Translations$common$fr.internal(_root);
  late final Translations$credits$fr credits = Translations$credits$fr.internal(_root);
  late final Translations$device$fr device = Translations$device$fr.internal(_root);
  late final Translations$direction$fr direction = Translations$direction$fr.internal(_root);
  late final Translations$duel$fr duel = Translations$duel$fr.internal(_root);
  late final Translations$encounter$fr encounter = Translations$encounter$fr.internal(_root);
  late final Translations$endings$fr endings = Translations$endings$fr.internal(_root);
  late final Translations$errors$fr errors = Translations$errors$fr.internal(_root);
  late final Translations$explore$fr explore = Translations$explore$fr.internal(_root);
  late final Translations$guide$fr guide = Translations$guide$fr.internal(_root);
  late final Translations$journal$fr journal = Translations$journal$fr.internal(_root);
  late final Translations$juggling$fr juggling = Translations$juggling$fr.internal(_root);
  late final Translations$menu$fr menu = Translations$menu$fr.internal(_root);
  late final Translations$prologue$fr prologue = Translations$prologue$fr.internal(_root);
  late final Translations$rails$fr rails = Translations$rails$fr.internal(_root);
  late final Translations$response$fr response = Translations$response$fr.internal(_root);
  late final Translations$settings$fr settings = Translations$settings$fr.internal(_root);
  late final Translations$stories$fr stories = Translations$stories$fr.internal(_root);
  late final Translations$title$fr title = Translations$title$fr.internal(_root);
  late final Translations$travel$fr travel = Translations$travel$fr.internal(_root);
}

// Path: bag
class Translations$bag$fr {
  Translations$bag$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Combiner'
  String get combine => 'Combiner';

  /// fr: 'MAIN LIBRE'
  String get emptyHand => 'MAIN LIBRE';

  /// fr: 'Sac de terrain'
  String get title => 'Sac de terrain';

  /// fr: 'Retour au lieu'
  String get returnToPlace => 'Retour au lieu';

  /// fr: 'Choisis le premier objet.'
  String get chooseFirst => 'Choisis le premier objet.';

  /// fr: 'Tu tiens maintenant cet objet.'
  String get equipped => 'Tu tiens maintenant cet objet.';

  /// fr: 'EN MAIN · ${item}'
  String holding({required Object item}) => 'EN MAIN · ${item}';

  /// fr: 'Choisis la pièce à assembler avec « ${item} ».'
  String choosePartner({required Object item}) => 'Choisis la pièce à assembler avec « ${item} ».';

  /// fr: 'Le sac est vide. Examine les objets qui t’entourent.'
  String get empty => 'Le sac est vide. Examine les objets qui t’entourent.';

  /// fr: 'Ces deux objets ne s’assemblent pas.'
  String get cannotCombine => 'Ces deux objets ne s’assemblent pas.';

  /// fr: 'Prends « ${item} » en main dans le sac.'
  String equipFirst({required Object item}) => 'Prends « ${item} » en main dans le sac.';
}

// Path: broadcast
class Translations$broadcast$fr {
  Translations$broadcast$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quatre coups sur le bois'
  String get title => 'Quatre coups sur le bois';

  /// fr: 'Un coup sur le bois. Puis trois. Tu lèves les yeux de la table de gravure. Freddy est devant toi, le poing sur le rondin. Billy lui retient le poignet. « Refais-le », souffle Adrian.'
  String get interruption =>
      'Un coup sur le bois. Puis trois. Tu lèves les yeux de la table de gravure. Freddy est devant toi, le poing sur le rondin. Billy lui retient le poignet. « Refais-le », souffle Adrian.';

  /// fr: 'Demander à Freddy de recommencer'
  String get askFreddy => 'Demander à Freddy de recommencer';

  /// fr: 'Demander à Billy pourquoi il le retient'
  String get askBilly => 'Demander à Billy pourquoi il le retient';

  /// fr: 'Freddy frappe quatre fois. « Mon père travaillait de nuit au phare. On frappait sur le micro pour lui dire bonsoir, même après la fermeture. » Sous tes doigts, la table de gravure vibre au quatrième coup.'
  String get freddy =>
      'Freddy frappe quatre fois. « Mon père travaillait de nuit au phare. On frappait sur le micro pour lui dire bonsoir, même après la fermeture. » Sous tes doigts, la table de gravure vibre au quatrième coup.';

  /// fr: 'Billy soulève le poignet de Freddy. « La première fois, Adrian avait frappé aussi. Avec sa bague. Écoute le dernier coup. » Dans le bois du rondin, tu entends le petit tintement. Puis l’aiguille se relève.'
  String get billy =>
      'Billy soulève le poignet de Freddy. « La première fois, Adrian avait frappé aussi. Avec sa bague. Écoute le dernier coup. » Dans le bois du rondin, tu entends le petit tintement. Puis l’aiguille se relève.';

  /// fr: 'Revenir à la table de gravure'
  String get resume => 'Revenir à la table de gravure';
}

// Path: camp
class Translations$camp$fr {
  Translations$camp$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Épilogue'
  String get epilogue => 'Épilogue';

  /// fr: 'Retour au feu'
  String get returnToFire => 'Retour au feu';

  /// fr: 'Rallumer le feu'
  String get relight => 'Rallumer le feu';

  /// fr: 'La route du matin'
  String get morningRoad => 'La route du matin';

  /// fr: 'Revoir les récits'
  String get revisit => 'Revoir les récits';

  /// fr: 'La sixième histoire'
  String get sixthStory => 'La sixième histoire';

  /// fr: 'Raviver les braises'
  String get stirEmbers => 'Raviver les braises';

  /// fr: 'La voix au bout du fil'
  String get voiceOnLine => 'La voix au bout du fil';

  /// fr: 'Entrer dans l’histoire'
  String get enterStory => 'Entrer dans l’histoire';

  /// fr: 'Raconté par ${who}'
  String toldBy({required Object who}) => 'Raconté par ${who}';

  /// fr: 'Fin du récit ${chapter}'
  String taleEnding({required Object chapter}) => 'Fin du récit ${chapter}';

  /// fr: 'Souvenir gardé : ${memento}'
  String keptMemento({required Object memento}) => 'Souvenir gardé : ${memento}';

  /// fr: 'Un souvenir est resté dans ce récit.'
  String get missedMemento => 'Un souvenir est resté dans ce récit.';

  /// fr: 'La sixième histoire · ${time}'
  String sixthTime({required Object time}) => 'La sixième histoire · ${time}';

  /// fr: 'Écouter ${who}'
  String listen({required Object who}) => 'Écouter ${who}';

  /// fr: 'Récit ${chapter} · ${time}'
  String taleTime({required Object chapter, required Object time}) => 'Récit ${chapter} · ${time}';

  /// fr: 'Autour du feu'
  String get byTheFire => 'Autour du feu';

  /// fr: 'Prend la parole'
  String get speaking => 'Prend la parole';

  /// fr: 'Ta place au feu'
  String get yourSeat => 'Ta place au feu';

  /// fr: 'Interlocuteur suivant'
  String get next => 'Interlocuteur suivant';

  /// fr: 'Interlocuteur précédent'
  String get previous => 'Interlocuteur précédent';

  /// fr: 'Rejoindre ${who}'
  String join({required Object who}) => 'Rejoindre ${who}';

  /// fr: 'Parler à ${who}'
  String speak({required Object who}) => 'Parler à ${who}';

  /// fr: '${time} · récit ${chapter}'
  String storyProgress({required Object time, required Object chapter}) => '${time} · récit ${chapter}';

  List<String> get names => [
    'Freddy',
    'Billy',
    'Jason',
    'Michael',
    'Adrian',
    'Toi',
  ];
  List<List<String>> get asides => [
    [
      '« Je te prête le chapeau. Ce soir, c’est toi le détective. Tu connais l’arrêt où Rose prenait le tram ? »',
      '« On a une scène comme ça au théâtre. Deux rondins et tout le monde sait déjà où regarder. »',
      '« Les gardes ne venaient jamais sur cette rive après le dernier bac. »',
      'Michael fait sauter une pièce. Elle retombe toujours du côté du lac.',
      '« Moi, je parlerai en dernier. Comme ça je pourrai vous écouter tous. »',
      'Tu poses ton sac près du feu. La route du car passe derrière les pins.',
    ],
    [
      'Freddy essore le bord de son chapeau. « C’était sec dans ma poche. »',
      '« Si je tombe, vous attendez la fin du numéro pour m’aider, d’accord ? »',
      'Jason tourne la tête vers la rive. Il compte les secondes entre deux vagues.',
      '« J’aime bien quand les comédiens ratent leur révérence. On voit la personne une seconde. »',
      'Adrian dessine un rideau dans la terre du bout du pied.',
      'Un premier moustique s’est posé sur ta manche.',
    ],
    [
      '« Ma photo se développe encore », souffle Freddy.',
      'Billy passe un doigt sous son poignet, à l’endroit du plâtre de son enfance.',
      '« Quand on se perd, on a le droit de revenir sur ses pas. Ma mère me l’a répété toute ma vie. »',
      'Michael monte sa pièce en équilibre sur son genou.',
      '« Je me souviens du bac. » Jason s’interrompt. « Tu ne venais pas encore ici. »',
      'La nuit a coupé le lac en deux. Tu vois la rive mais plus son reflet.',
    ],
    [
      'Freddy regarde attentivement sous le banc. « C’est drôle, je croyais avoir entendu un train. »',
      'Billy applaudit tout bas pour se réchauffer les mains.',
      '« Demain je reviens à la pépinière. Il faut que je sache ce qui a poussé. »',
      '« Promettez-moi une chose. Si ce n’est pas drôle, vous ne riez pas. »',
      'Adrian garde ses mains dans ses manches. On entend tout de même une pièce tourner.',
      'Les braises ont pris la forme des petites pierres du gué.',
    ],
    [
      '« Si on partait avant sa dernière histoire ? » Freddy a déjà mis son chapeau.',
      'Billy regarde Adrian. « Tu faisais partie de la troupe, toi ? »',
      'Jason tend l’oreille. Un poste de radio grésille derrière la ligne des arbres.',
      'Michael a perdu sa pièce. Il ne cherche plus dans l’herbe.',
      '« Ne compte pas les gens qui parlent. Compte ceux qui écoutent. »',
      'Dans la vitre noire de ton téléphone, le feu se reflète deux fois.',
    ],
  ];

  /// fr: 'Noté dans le carnet.'
  String get noted => 'Noté dans le carnet.';

  Map<String, CampTalkText> get talks => {
    'noir_photo': Translations$camp$talks$noir_photo$fr.internal(_root),
    'noir_crockery': Translations$camp$talks$noir_crockery$fr.internal(_root),
    'noir_versions': Translations$camp$talks$noir_versions$fr.internal(_root),
    'noir_lake': Translations$camp$talks$noir_lake$fr.internal(_root),
    'noir_rain': Translations$camp$talks$noir_rain$fr.internal(_root),
    'noir_umbrella': Translations$camp$talks$noir_umbrella$fr.internal(_root),
    'noir_tram': Translations$camp$talks$noir_tram$fr.internal(_root),
    'noir_spool': Translations$camp$talks$noir_spool$fr.internal(_root),
    'stage_stairs': Translations$camp$talks$stage_stairs$fr.internal(_root),
    'stage_applause': Translations$camp$talks$stage_applause$fr.internal(_root),
    'stage_plaster': Translations$camp$talks$stage_plaster$fr.internal(_root),
    'stage_mask': Translations$camp$talks$stage_mask$fr.internal(_root),
    'stage_fall': Translations$camp$talks$stage_fall$fr.internal(_root),
    'stage_role': Translations$camp$talks$stage_role$fr.internal(_root),
    'stage_coat': Translations$camp$talks$stage_coat$fr.internal(_root),
    'forest_mother': Translations$camp$talks$forest_mother$fr.internal(_root),
    'forest_vest': Translations$camp$talks$forest_vest$fr.internal(_root),
    'forest_flood': Translations$camp$talks$forest_flood$fr.internal(_root),
    'forest_fish': Translations$camp$talks$forest_fish$fr.internal(_root),
    'forest_boat': Translations$camp$talks$forest_boat$fr.internal(_root),
    'forest_seedling': Translations$camp$talks$forest_seedling$fr.internal(_root),
    'circus_emile': Translations$camp$talks$circus_emile$fr.internal(_root),
    'circus_wagon': Translations$camp$talks$circus_wagon$fr.internal(_root),
    'circus_smile': Translations$camp$talks$circus_smile$fr.internal(_root),
    'circus_umbrella': Translations$camp$talks$circus_umbrella$fr.internal(_root),
    'circus_circus': Translations$camp$talks$circus_circus$fr.internal(_root),
    'circus_puppet': Translations$camp$talks$circus_puppet$fr.internal(_root),
    'circus_laugh': Translations$camp$talks$circus_laugh$fr.internal(_root),
  };

  /// fr: 'Détails troublants relevés : ${found} sur ${total}'
  String cluesFound({required Object found, required Object total}) => 'Détails troublants relevés : ${found} sur ${total}';

  /// fr: 'Prendre le chapeau'
  String get takeHat => 'Prendre le chapeau';
}

// Path: chapters
class Translations$chapters$fr {
  Translations$chapters$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: '${count} / 5 SOUVENIRS RETROUVÉS'
  String mementos({required Object count}) => '${count} / 5 SOUVENIRS RETROUVÉS';

  /// fr: '${time} · ${found} / ${total} détails troublants'
  String clues({required Object time, required Object found, required Object total}) => '${time} · ${found} / ${total} détails troublants';
}

// Path: common
class Translations$common$fr {
  Translations$common$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Five Little Killer Stories'
  String get app => 'Five Little Killer Stories';

  /// fr: 'Fermer'
  String get close => 'Fermer';

  /// fr: 'Annuler'
  String get cancel => 'Annuler';

  /// fr: 'Réglages'
  String get settings => 'Réglages';

  /// fr: 'Générique'
  String get credits => 'Générique';

  /// fr: 'Récits entendus'
  String get stories => 'Récits entendus';

  /// fr: 'Écran titre'
  String get titleScreen => 'Écran titre';

  /// fr: 'Comment jouer'
  String get guide => 'Comment jouer';

  /// fr: 'Lieux'
  String get locations => 'Lieux';

  /// fr: 'Carnet'
  String get journal => 'Carnet';

  /// fr: 'Retour'
  String get back => 'Retour';

  /// fr: 'Carnet de terrain'
  String get fieldNotes => 'Carnet de terrain';

  /// fr: '${done} sur ${total}'
  String countOf({required Object done, required Object total}) => '${done} sur ${total}';

  /// fr: 'Progression du récit'
  String get progress => 'Progression du récit';

  /// fr: 'Menu'
  String get menu => 'Menu';

  /// fr: 'Continuer'
  String get proceed => 'Continuer';
}

// Path: credits
class Translations$credits$fr {
  Translations$credits$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Typographies'
  String get fonts => 'Typographies';

  /// fr: 'Créées avec ImageGen'
  String get artSource => 'Créées avec ImageGen';

  /// fr: 'Illustrations pixel-art'
  String get art => 'Illustrations pixel-art';

  /// fr: 'Décors et objets du sac'
  String get sets => 'Décors et objets du sac';

  /// fr: 'Dessinés pour le jeu'
  String get setsSource => 'Dessinés pour le jeu';

  /// fr: 'Une aventure imaginée et écrite par'
  String get author => 'Une aventure imaginée et écrite par';

  /// fr: 'À celles et ceux qui attendaient leur tour pour raconter une histoire.'
  String get dedication => 'À celles et ceux qui attendaient leur tour pour raconter une histoire.';

  /// fr: 'Barlow Condensed de Jeremy Tribby Spectral de Production Type Sous licence SIL Open Font License'
  String get fontCredits => 'Barlow Condensed de Jeremy Tribby\nSpectral de Production Type\nSous licence SIL Open Font License';
}

// Path: device
class Translations$device$fr {
  Translations$device$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'vide'
  String get emptyTrack => 'vide';

  /// fr: 'Temps ${beat}, ${voice}'
  String beat({required Object beat, required Object voice}) => 'Temps ${beat}, ${voice}';

  /// fr: '${caption} : ${wagons}'
  String wagonList({required Object caption, required Object wagons}) => '${caption} : ${wagons}';

  /// fr: '${label}, vers le ${heading}, tourner d’un quart'
  String rotateVane({required Object label, required Object heading}) => '${label}, vers le ${heading}, tourner d’un quart';

  /// fr: 'Lune'
  String get moon => 'Lune';

  /// fr: 'Pluie'
  String get rain => 'Pluie';

  /// fr: 'Soleil'
  String get sun => 'Soleil';

  /// fr: 'TERMINUS'
  String get terminus => 'TERMINUS';

  /// fr: 'QUESTIONS'
  String get questions => 'QUESTIONS';

  /// fr: 'Recommencer'
  String get restart => 'Recommencer';

  /// fr: 'TA DÉDUCTION'
  String get deduction => 'TA DÉDUCTION';

  /// fr: 'PHOTO TÉMOIN'
  String get referencePhoto => 'PHOTO TÉMOIN';

  /// fr: 'Fragment ${tile}'
  String fragment({required Object tile}) => 'Fragment ${tile}';

  /// fr: 'Relire le carnet'
  String get readNotes => 'Relire le carnet';

  /// fr: 'Le mécanisme cède.'
  String get opens => 'Le mécanisme cède.';

  /// fr: 'Le convoi est formé.'
  String get trainReady => 'Le convoi est formé.';

  /// fr: 'L’image se recompose.'
  String get imageRestored => 'L’image se recompose.';

  /// fr: 'Le trajet est complet.'
  String get routeComplete => 'Le trajet est complet.';

  /// fr: 'Les réponses concordent.'
  String get responsesAgree => 'Les réponses concordent.';

  /// fr: 'Le rouleau joue d’un trait.'
  String get rollPlays => 'Le rouleau joue d’un trait.';

  /// fr: 'Tu as trouvé le bon passage.'
  String get pathFound => 'Tu as trouvé le bon passage.';

  /// fr: 'MESURE ${vessel}'
  String measureTitle({required Object vessel}) => 'MESURE ${vessel}';

  /// fr: 'Mesure ${vessel}'
  String measureLabel({required Object vessel}) => 'Mesure ${vessel}';

  /// fr: '${label}, ${value}, avancer d’un cran'
  String advanceDial({required Object label, required Object value}) => '${label}, ${value}, avancer d’un cran';

  /// fr: 'BALISES ${done} / ${total}'
  String checkpoints({required Object done, required Object total}) => 'BALISES ${done} / ${total}';

  /// fr: 'ENTRÉE · LE PREMIER WAGON EST AUX AIGUILLES'
  String get incoming => 'ENTRÉE · LE PREMIER WAGON EST AUX AIGUILLES';

  /// fr: 'Cette conclusion ne rend pas compte du témoignage.'
  String get wrongDeduction => 'Cette conclusion ne rend pas compte du témoignage.';

  /// fr: 'VOIE DE GARAGE · LE DERNIER GARÉ RESSORT EN PREMIER'
  String get siding => 'VOIE DE GARAGE · LE DERNIER GARÉ RESSORT EN PREMIER';

  /// fr: 'Le mécanisme résiste. Vérifie les indices, puis recommence.'
  String get wrong => 'Le mécanisme résiste. Vérifie les indices, puis recommence.';

  /// fr: 'Parcours, ${done} balises sur ${total}'
  String trail({required Object done, required Object total}) => 'Parcours, ${done} balises sur ${total}';

  /// fr: 'Le train est formé, mais pas dans l’ordre d’arrivée. Recommence.'
  String get wrongTrain => 'Le train est formé, mais pas dans l’ordre d’arrivée. Recommence.';

  /// fr: 'Le passage est coupé.'
  String get pathBlocked => 'Le passage est coupé.';

  /// fr: 'Balise ${mark} reconnue.'
  String landmark({required Object mark}) => 'Balise ${mark} reconnue.';

  /// fr: 'La voie de garage est vide.'
  String get emptySiding => 'La voie de garage est vide.';

  /// fr: 'Plus aucun wagon n’attend à l’entrée.'
  String get emptyEntrance => 'Plus aucun wagon n’attend à l’entrée.';

  /// fr: 'Il manque une balise avant la sortie.'
  String get missingLandmark => 'Il manque une balise avant la sortie.';

  /// fr: 'Seuls les morceaux qui touchent la case vide peuvent glisser.'
  String get tileBlocked => 'Seuls les morceaux qui touchent la case vide peuvent glisser.';

  /// fr: 'Cette marque appartient à la fausse piste. Tu reviens au départ.'
  String get falseTrail => 'Cette marque appartient à la fausse piste. Tu reviens au départ.';

  /// fr: 'Le trajet arrive, mais ne passe pas par les bons points dans le bon ordre.'
  String get wrongRoute => 'Le trajet arrive, mais ne passe pas par les bons points dans le bon ordre.';

  /// fr: 'Du souffle. Essaie un autre poste.'
  String get noReply => 'Du souffle. Essaie un autre poste.';

  /// fr: 'La porteuse tient. Quelqu’un répond.'
  String get heardCall => 'La porteuse tient. Quelqu’un répond.';
}

// Path: direction
class Translations$direction$fr {
  Translations$direction$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Est'
  String get east => 'Est';

  /// fr: 'Sud'
  String get south => 'Sud';

  /// fr: 'Nord'
  String get north => 'Nord';

  /// fr: 'Ouest'
  String get west => 'Ouest';
}

// Path: duel
class Translations$duel$fr {
  Translations$duel$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cour'
  String get stageRight => 'Cour';

  /// fr: 'Tenir'
  String get holdFrequency => 'Tenir';

  /// fr: 'Jardin'
  String get stageLeft => 'Jardin';

  /// fr: 'Saluer'
  String get bow => 'Saluer';

  /// fr: 'Sonner'
  String get ring => 'Sonner';

  /// fr: 'Gauche'
  String get left => 'Gauche';

  /// fr: 'Milieu'
  String get middle => 'Milieu';

  /// fr: 'Droite'
  String get right => 'Droite';

  /// fr: 'Avancer'
  String get advance => 'Avancer';

  /// fr: 'Se figer'
  String get freeze => 'Se figer';

  /// fr: 'Le brouillage'
  String get radioTitle => 'Le brouillage';

  /// fr: 'Le pas du Masque'
  String get stageTitle => 'Le pas du Masque';

  /// fr: 'Les balles d’Émile'
  String get circusTitle => 'Les balles d’Émile';

  /// fr: 'Les flashes de Blanc'
  String get noirTitle => 'Les flashes de Blanc';

  /// fr: 'La marche de l’Ombre'
  String get forestTitle => 'La marche de l’Ombre';

  /// fr: 'Le Masque danse dans le miroir. Réponds à sa phrase geste par geste, en inversant jardin et cour. Garde le salut au centre.'
  String get stageRules => 'Le Masque danse dans le miroir. Réponds à sa phrase geste par geste, en inversant jardin et cour. Garde le salut au centre.';

  /// fr: 'Rejoins le septième porche. Blanc arme, vise, puis déclenche deux fois. Avance entre ses clichés. Quand le flash est prêt, reste immobile pour te fondre dans la photo.'
  String get noirRules => 'Rejoins le septième porche. Blanc arme, vise, puis déclenche deux fois. Avance entre ses clichés. Quand le flash est prêt, reste immobile pour te fondre dans la photo.';

  /// fr: 'Le signal sur le cadran suit les flèches du ruban. Corrige d’un cran dans la direction annoncée, ou maintiens le réglage pour un trait horizontal. Après 3 revient 0. Réussis six transmissions.'
  String get radioRules =>
      'Le signal sur le cadran suit les flèches du ruban. Corrige d’un cran dans la direction annoncée, ou maintiens le réglage pour un trait horizontal. Après 3 revient 0. Réussis six transmissions.';

  /// fr: 'Gagne la sortie après avoir pris la cloche. Tous les deux pas, l’Ombre se rapproche d’une case par le plus court chemin. La cloche permet de détourner son attention pendant quatre déplacements.'
  String get forestRules =>
      'Gagne la sortie après avoir pris la cloche. Tous les deux pas, l’Ombre se rapproche d’une case par le plus court chemin. La cloche permet de détourner son attention pendant quatre déplacements.';

  /// fr: 'Trois cercles sont tracés dans la sciure. Suis la traînée de la balle qui redescend et place-toi dans le cercle où elle va tomber. Tu as tout le temps de choisir. Enchaîne neuf prises pour terminer le numéro.'
  String get circusRules =>
      'Trois cercles sont tracés dans la sciure. Suis la traînée de la balle qui redescend et place-toi dans le cercle où elle va tomber. Tu as tout le temps de choisir. Enchaîne neuf prises pour terminer le numéro.';
}

// Path: encounter
class Translations$encounter$fr {
  Translations$encounter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'cour'
  String get stageRight => 'cour';

  /// fr: 'salut'
  String get bow => 'salut';

  /// fr: 'jardin'
  String get stageLeft => 'jardin';

  /// fr: 'Règles'
  String get rulesTitle => 'Règles';

  /// fr: 'Il arme'
  String get cocking => 'Il arme';

  /// fr: 'Il réarme'
  String get rearming => 'Il réarme';

  /// fr: 'Il observe'
  String get watching => 'Il observe';

  /// fr: 'Il vise · flash'
  String get aiming => 'Il vise · flash';

  /// fr: 'L’Ombre écoute.'
  String get listening => 'L’Ombre écoute.';

  /// fr: 'Écho · ${steps} pas'
  String echo({required Object steps}) => 'Écho · ${steps} pas';

  /// fr: 'Voir la fin du récit'
  String get finish => 'Voir la fin du récit';

  /// fr: 'Raté · la confrontation reprend au début'
  String get caught => 'Raté · la confrontation reprend au début';

  /// fr: 'Double cliché · flash'
  String get doubleFlash => 'Double cliché · flash';

  /// fr: 'Le passage est libre.'
  String get clear => 'Le passage est libre.';

  /// fr: 'Reprendre la confrontation'
  String get retry => 'Reprendre la confrontation';

  /// fr: 'Règles de la confrontation'
  String get rulesButton => 'Règles de la confrontation';

  /// fr: 'L’Ombre avance au prochain pas.'
  String get approaching => 'L’Ombre avance au prochain pas.';

  /// fr: 'CONFRONTATION · ${chapter}'
  String chapter({required Object chapter}) => 'CONFRONTATION · ${chapter}';

  /// fr: 'Rejoue la phrase en échangeant jardin et cour.'
  String get stageHint => 'Rejoue la phrase en échangeant jardin et cour.';

  /// fr: 'Suis la première flèche du ruban de transmission.'
  String get radioHint => 'Suis la première flèche du ruban de transmission.';

  /// fr: 'Avance entre les clichés. Fige-toi avant un flash.'
  String get noirHint => 'Avance entre les clichés. Fige-toi avant un flash.';

  /// fr: 'Rapporte la cloche à la sortie en évitant le capuchon.'
  String get forestHint => 'Rapporte la cloche à la sortie en évitant le capuchon.';

  /// fr: 'Suis la balle qui redescend. Choisis son cercle d’arrivée.'
  String get circusHint => 'Suis la balle qui redescend. Choisis son cercle d’arrivée.';

  /// fr: 'Reflet : ${phrase} · geste ${step}'
  String reflection({required Object phrase, required Object step}) => 'Reflet : ${phrase}   ·   geste ${step}';

  /// fr: 'Canal ${channel} ${ribbon}'
  String channel({required Object channel, required Object ribbon}) => 'Canal ${channel}    ${ribbon}';

  /// fr: 'D’ici tu distingues la petite cloche à deux pas vers l’est. La sortie au fanion est de l’autre côté des ronces, au nord-est. Quand tu marcheras, l’Ombre avancera aussi.'
  String get forestSurvey => 'D’ici tu distingues la petite cloche à deux pas vers l’est. La sortie au fanion est de l’autre côté des ronces, au nord-est. Quand tu marcheras, l’Ombre avancera aussi.';

  /// fr: 'Commencer'
  String get start => 'Commencer';
}

// Path: endings
class Translations$endings$fr {
  Translations$endings$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Revenir au poste'
  String get returnToRadio => 'Revenir au poste';

  /// fr: 'Suivre les phares'
  String get followHeadlights => 'Suivre les phares';

  /// fr: 'Raconter la fin au micro'
  String get answer => 'Raconter la fin au micro';

  /// fr: 'Tu racontes le trajet, les masques, la clairière. Quand tu arrives à la fin, le feu se rallume. Cinq amis se penchent vers toi. À la place de ta voix sort celle d’Adrian. Dehors, le car repart à vide.'
  String get trapped =>
      'Tu racontes le trajet, les masques, la clairière. Quand tu arrives à la fin, le feu se rallume. Cinq amis se penchent vers toi. À la place de ta voix sort celle d’Adrian. Dehors, le car repart à vide.';

  /// fr: 'Le récepteur appelle avec la voix de Freddy. « Reste. Raconte comment ça se termine. » Par la porte ouverte, tu vois deux phares descendre la route. Le micro attend sur son crochet.'
  String get radioCall =>
      'Le récepteur appelle avec la voix de Freddy. « Reste. Raconte comment ça se termine. » Par la porte ouverte, tu vois deux phares descendre la route. Le micro attend sur son crochet.';

  /// fr: ' Dans la vitre, cinq reflets. Émile tient sa photo par les coins. Rose a posé la sienne sur ses genoux.'
  String get reflections => '\n\nDans la vitre, cinq reflets. Émile tient sa photo par les coins. Rose a posé la sienne sur ses genoux.';

  /// fr: ' Tu reconnais la voix du garçon au parapluie jaune. « Je t’ai écouté, Adrian. » Le grésillement s’interrompt. Sous ton pouce, le bouton d’émission est encore levé.'
  String get understood => '\n\nTu reconnais la voix du garçon au parapluie jaune. « Je t’ai écouté, Adrian. » Le grésillement s’interrompt. Sous ton pouce, le bouton d’émission est encore levé.';

  /// fr: ' Sur le siège d’à côté, un parapluie jaune est retenu par un fil rouge. La radio du chauffeur prononce un seul prénom. Tu défais doucement le nœud.'
  String get farewell => '\n\nSur le siège d’à côté, un parapluie jaune est retenu par un fil rouge. La radio du chauffeur prononce un seul prénom. Tu défais doucement le nœud.';
}

// Path: errors
class Translations$errors$fr {
  Translations$errors$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Sauvegarde indisponible sur cet appareil.'
  String get saveUnavailable => 'Sauvegarde indisponible sur cet appareil.';

  /// fr: 'Le son est indisponible sur cet appareil.'
  String get soundtrack => 'Le son est indisponible sur cet appareil.';

  /// fr: 'Les bruitages sont indisponibles sur cet appareil.'
  String get effects => 'Les bruitages sont indisponibles sur cet appareil.';

  /// fr: 'La sauvegarde locale est illisible. Une nouvelle veillée est disponible.'
  String get unreadableSave => 'La sauvegarde locale est illisible. Une nouvelle veillée est disponible.';
}

// Path: explore
class Translations$explore$fr {
  Translations$explore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Passage vers ${destination}'
  String passage({required Object destination}) => 'Passage vers ${destination}';

  /// fr: 'Témoin'
  String get witness => 'Témoin';

  /// fr: 'Veillée'
  String get camp => 'Veillée';

  /// fr: '« ${speech} »'
  String quotation({required Object speech}) => '« ${speech} »';

  /// fr: 'Objet en main'
  String get heldObject => 'Objet en main';

  /// fr: 'Observer le lieu'
  String get observe => 'Observer le lieu';

  /// fr: 'Souvenir retrouvé'
  String get memento => 'Souvenir retrouvé';

  /// fr: 'En main · ${item}'
  String holding({required Object item}) => 'En main · ${item}';

  /// fr: 'Sac · ${count}'
  String bag({required Object count}) => 'Sac · ${count}';

  /// fr: 'Nouveau lieu ouvert : ${place}'
  String unlocked({required Object place}) => 'Nouveau lieu ouvert : ${place}';

  /// fr: '${chapter} · ${title}'
  String chapterTitle({required Object chapter, required Object title}) => '${chapter} · ${title}';

  /// fr: 'Retrouver le feu.'
  String get returnToFire => 'Retrouver le feu.';

  /// fr: 'Un détail manque encore dans le carnet.'
  String get missingClue => 'Un détail manque encore dans le carnet.';

  /// fr: 'Approche-toi de cet élément pour l’examiner.'
  String get getCloser => 'Approche-toi de cet élément pour l’examiner.';

  /// fr: 'Se cacher'
  String get hide => 'Se cacher';

  /// fr: 'Sortir de la cachette'
  String get leaveHiding => 'Sortir de la cachette';

  /// fr: 'Des pas approchent. Cache-toi.'
  String get footsteps => 'Des pas approchent. Cache-toi.';

  /// fr: 'Tu retiens ton souffle.'
  String get hidden => 'Tu retiens ton souffle.';

  /// fr: 'La silhouette a vu où tu te caches. Elle vient te chercher.'
  String get spotted => 'La silhouette a vu où tu te caches. Elle vient te chercher.';

  /// fr: 'La silhouette te saisit. Tu reprends tes esprits à l’écart.'
  String get caught => 'La silhouette te saisit. Tu reprends tes esprits à l’écart.';

  /// fr: 'La silhouette est repartie.'
  String get passedBy => 'La silhouette est repartie.';

  /// fr: 'Cette porte ne s’ouvre pas encore.'
  String get locked => 'Cette porte ne s’ouvre pas encore.';

  /// fr: 'Marche vers le billet dans le caniveau avec ← ou →.'
  String get sideKeyboardHint => 'Marche vers le billet dans le caniveau avec ← ou →.';

  /// fr: 'Touche le sol près du billet, dans le caniveau.'
  String get sideTouchHint => 'Touche le sol près du billet, dans le caniveau.';

  /// fr: 'Quelqu’un est entré. Cache-toi, ou quitte la pièce.'
  String get sideProwler => 'Quelqu’un est entré. Cache-toi, ou quitte la pièce.';

  /// fr: 'Allumer la lanterne'
  String get lanternOn => 'Allumer la lanterne';

  /// fr: 'Éteindre la lanterne'
  String get lanternOff => 'Éteindre la lanterne';

  /// fr: 'La lanterne s’éteint. Rejoins une lampe pour la remplir.'
  String get lanternOut => 'La lanterne s’éteint. Rejoins une lampe pour la remplir.';

  /// fr: 'Il fait noir : la lanterne s’use quand tu marches et se remplit sous une lampe · F pour l’éteindre, la silhouette ne te verra plus'
  String get darkKeyboardHint => 'Il fait noir : la lanterne s’use quand tu marches et se remplit sous une lampe · F pour l’éteindre, la silhouette ne te verra plus';

  /// fr: 'Il fait noir : la lanterne s’use quand tu marches et se remplit sous une lampe. Éteinte, elle te cache de la silhouette.'
  String get darkTouchHint => 'Il fait noir : la lanterne s’use quand tu marches et se remplit sous une lampe. Éteinte, elle te cache de la silhouette.';

  /// fr: '${percent} % d’huile'
  String lanternLeft({required Object percent}) => '${percent} % d’huile';

  /// fr: 'Une forme, dans le noir'
  String get inTheDark => 'Une forme, dans le noir';

  /// fr: 'Chercher plus à gauche'
  String get towardLeft => 'Chercher plus à gauche';

  /// fr: 'Chercher plus à droite'
  String get towardRight => 'Chercher plus à droite';

  /// fr: 'Détail troublant'
  String get clue => 'Détail troublant';

  /// fr: 'Objectifs accomplis · ${done}/${total}'
  String steps({required Object done, required Object total}) => 'Objectifs accomplis · ${done}/${total}';

  /// fr: 'Le billet est à tes pieds. Appuie sur E pour le lire.'
  String get readKeyboard => 'Le billet est à tes pieds. Appuie sur E pour le lire.';

  /// fr: 'Touche le billet à tes pieds pour le lire.'
  String get readTouch => 'Touche le billet à tes pieds pour le lire.';

  /// fr: 'Le billet de Rose est resté dans le caniveau de la ruelle.'
  String get returnForTicket => 'Le billet de Rose est resté dans le caniveau de la ruelle.';

  Map<String, String> get huntStart => {
    'noir': 'Blanc a remarqué que son insigne manquait. Il fouille ton bureau, l’immeuble de Rose et les lieux de la veille.',
    'stage': 'Au dernier rang, un fauteuil se relève. Le Masque cherche sa doublure sur le plateau et en coulisses.',
    'forest': 'Quand tu te retournes, l’îlot est vide. L’Ombre a passé la rivière : elle rôde dans les bois et les postes de la garde.',
    'circus': 'Un rire passe derrière la toile. Le grand clown a quitté son cadre : il arpente la piste, les ateliers et la cour des forains.',
    'radio': 'Les tubes chauffent. Dans les couloirs de la station, quelqu’un marche avec ton pas et s’arrête quand tu t’arrêtes.',
  };
  Map<String, String> get huntEnd => {
    'noir': 'Blanc ne fouille plus. Il t’attend dans la ruelle, sous son parapluie.',
    'stage': 'Les coulisses se taisent. Le Masque attend sur scène, pour le salut.',
    'forest': 'Les pas de l’Ombre s’éloignent vers la rivière. Le sentier est libre.',
    'circus': 'Le rire s’éteint dans les allées. Le grand clown t’attend au cercle du dernier rire.',
    'radio': 'Le souffle cesse dans les haut-parleurs. Les couloirs de la station se taisent.',
  };
}

// Path: guide
class Translations$guide$fr {
  Translations$guide$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'sac'
  String get bagKey => 'sac';

  /// fr: 'lieux'
  String get locationsKey => 'lieux';

  /// fr: 'Objets'
  String get itemsTitle => 'Objets';

  /// fr: 'carnet'
  String get journalKey => 'carnet';

  /// fr: 'Traque'
  String get chaseTitle => 'Traque';

  /// fr: 'gestes'
  String get gesturesKey => 'gestes';

  /// fr: 'Espace'
  String get spaceKey => 'Espace';

  /// fr: 'marcher'
  String get walkKey => 'marcher';

  /// fr: 'Examiner'
  String get inspectTitle => 'Examiner';

  /// fr: 'attendre'
  String get waitKey => 'attendre';

  /// fr: 'Sauvegarde'
  String get saveTitle => 'Sauvegarde';

  /// fr: 'Se déplacer'
  String get walkTitle => 'Se déplacer';

  /// fr: 'Confrontations'
  String get duelsTitle => 'Confrontations';

  /// fr: 'examiner, parler'
  String get inspectKey => 'examiner, parler';

  /// fr: 'se cacher'
  String get hideKey => 'se cacher';

  /// fr: 'lanterne'
  String get lanternKey => 'lanterne';

  /// fr: 'Lanterne'
  String get lanternTitle => 'Lanterne';

  /// fr: 'Certaines pièces sont plongées dans le noir. Tu n’y vois que sous les lampes et dans le halo de ta lanterne. Elle s’use quand tu marches et se remplit sous une lampe. Éteinte, elle te cache du monstre, mais tu ne trouves plus les objets qu’à tâtons.'
  String get lantern =>
      'Certaines pièces sont plongées dans le noir. Tu n’y vois que sous les lampes et dans le halo de ta lanterne. Elle s’use quand tu marches et se remplit sous une lampe. Éteinte, elle te cache du monstre, mais tu ne trouves plus les objets qu’à tâtons.';

  /// fr: 'rejoindre un repère'
  String get reachKey => 'rejoindre un repère';

  /// fr: 'Veillée au lac de Bluestock'
  String get lake => 'Veillée au lac de Bluestock';

  /// fr: 'Ta position et tes découvertes sont enregistrées en chemin. Après ton premier retour au feu, « Récits entendus » te permet de rejouer une histoire.'
  String get save => 'Ta position et tes découvertes sont enregistrées en chemin. Après ton premier retour au feu, « Récits entendus » te permet de rejouer une histoire.';

  /// fr: 'Une trouvaille se place dans ta main. Dans le sac, touche un objet pour le tenir, puis examine sa cible. « Combiner » assemble deux pièces.'
  String get items => 'Une trouvaille se place dans ta main. Dans le sac, touche un objet pour le tenir, puis examine sa cible. « Combiner » assemble deux pièces.';

  /// fr: 'Chaque conteur a son monstre. Le temps n’avance qu’à ton geste : lis les signes, puis agis. Si la confrontation tourne mal, elle reprend sur place.'
  String get duels => 'Chaque conteur a son monstre. Le temps n’avance qu’à ton geste : lis les signes, puis agis. Si la confrontation tourne mal, elle reprend sur place.';

  /// fr: 'Le carnet garde tes observations et ton objectif. Chaque mécanisme peut être repris autant que nécessaire. Un souvenir personnel se cache dans chaque récit.'
  String get journal => 'Le carnet garde tes observations et ton objectif. Chaque mécanisme peut être repris autant que nécessaire. Un souvenir personnel se cache dans chaque récit.';

  /// fr: 'Touche un objet ou un personnage pour le rejoindre. Les losanges ambrés t’aident à repérer les indices. Avec l’œil, tu peux examiner les alentours ou marcher vers un autre coin de la pièce.'
  String get inspect =>
      'Touche un objet ou un personnage pour le rejoindre. Les losanges ambrés t’aident à repérer les indices. Avec l’œil, tu peux examiner les alentours ou marcher vers un autre coin de la pièce.';

  /// fr: 'Touche le sol pour marcher. Au feu, touche un ami pour le rejoindre. Dans les récits, une porte ou le bord du décor mène au lieu voisin. Au calme, « Lieux » permet de revenir sur tes pas.'
  String get walk =>
      'Touche le sol pour marcher. Au feu, touche un ami pour le rejoindre. Dans les récits, une porte ou le bord du décor mène au lieu voisin. Au calme, « Lieux » permet de revenir sur tes pas.';

  /// fr: 'À un moment de chaque récit, le monstre se met à te chercher dans les lieux sans témoin. Le carnet indique où il rôde. Des pas derrière une porte l’annoncent, puis le bord de l’écran rougit. Glisse-toi dans une cachette, signalée par des coins clairs, ou quitte la pièce. S’il te voit t’y cacher, il t’en tire. Les réglages permettent de le tenir à l’écart.'
  String get chase =>
      'À un moment de chaque récit, le monstre se met à te chercher dans les lieux sans témoin. Le carnet indique où il rôde. Des pas derrière une porte l’annoncent, puis le bord de l’écran rougit. Glisse-toi dans une cachette, signalée par des coins clairs, ou quitte la pièce. S’il te voit t’y cacher, il t’en tire. Les réglages permettent de le tenir à l’écart.';

  /// fr: 'Q D'
  String get walkKeys => 'Q D';

  /// fr: 'Marche avec les flèches. Au feu, approche un ami pour lui parler. Dans les récits, les portes relient les pièces. Au calme, « Lieux » permet de revenir sur tes pas.'
  String get walkKeyboard => 'Marche avec les flèches. Au feu, approche un ami pour lui parler. Dans les récits, les portes relient les pièces. Au calme, « Lieux » permet de revenir sur tes pas.';

  /// fr: 'Approche un objet ou un personnage et appuie sur E. Les losanges ambrés signalent des indices. L’œil permet aussi d’examiner les alentours.'
  String get inspectKeyboard => 'Approche un objet ou un personnage et appuie sur E. Les losanges ambrés signalent des indices. L’œil permet aussi d’examiner les alentours.';

  /// fr: 'Le principe'
  String get principleTitle => 'Le principe';

  /// fr: 'Autour du feu, cinq amis racontent chacun une histoire de tueur. Chaque conteur te prête son rôle : tu explores son récit, résous ses énigmes et affrontes son monstre. Entre deux récits, parle aux autres. Les détails troublants relevés dans les histoires t’ouvrent de nouvelles questions.'
  String get principle =>
      'Autour du feu, cinq amis racontent chacun une histoire de tueur. Chaque conteur te prête son rôle : tu explores son récit, résous ses énigmes et affrontes son monstre. Entre deux récits, parle aux autres. Les détails troublants relevés dans les histoires t’ouvrent de nouvelles questions.';
}

// Path: journal
class Translations$journal$fr {
  Translations$journal$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'EN COURS'
  String get current => 'EN COURS';

  /// fr: 'SOUVENIRS DE LA VEILLÉE'
  String get keepsakes => 'SOUVENIRS DE LA VEILLÉE';

  /// fr: 'Tes premières observations seront consignées ici.'
  String get empty => 'Tes premières observations seront consignées ici.';

  /// fr: 'CE QUI NE COLLE PAS'
  String get remarks => 'CE QUI NE COLLE PAS';

  /// fr: 'ON TE CHERCHE'
  String get hunt => 'ON TE CHERCHE';
}

// Path: juggling
class Translations$juggling$fr {
  Translations$juggling$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'rose'
  String get pink => 'rose';

  /// fr: 'monte'
  String get rising => 'monte';

  /// fr: 'ambrée'
  String get amber => 'ambrée';

  /// fr: 'à gauche'
  String get fromLeft => 'à gauche';

  /// fr: 'à droite'
  String get fromRight => 'à droite';

  /// fr: 'au centre'
  String get fromCenter => 'au centre';

  /// fr: 'la gauche'
  String get toLeft => 'la gauche';

  /// fr: 'le centre'
  String get toCenter => 'le centre';

  /// fr: 'la droite'
  String get toRight => 'la droite';

  /// fr: 'turquoise'
  String get turquoise => 'turquoise';

  /// fr: 'redescend'
  String get falling => 'redescend';

  /// fr: 'passe au sommet'
  String get apex => 'passe au sommet';

  /// fr: 'Lancée ${origin}, la balle ${ball} ${motion} vers ${destination}.'
  String flight({required Object origin, required Object ball, required Object motion, required Object destination}) => 'Lancée ${origin}, la balle ${ball} ${motion} vers ${destination}.';
}

// Path: menu
class Translations$menu$fr {
  Translations$menu$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rejouer ce récit'
  String get replayStory => 'Rejouer ce récit';

  /// fr: 'Reprendre au début du récit ?'
  String get replayPrompt => 'Reprendre au début du récit ?';

  /// fr: 'Le point de reprise actuel sera remplacé. Les souvenirs recueillis et les récits ouverts restent dans ton carnet.'
  String get replaceCheckpoint => 'Le point de reprise actuel sera remplacé. Les souvenirs recueillis et les récits ouverts restent dans ton carnet.';
}

// Path: prologue
class Translations$prologue$fr {
  Translations$prologue$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Prologue · ${page} sur ${total}'
  String kicker({required Object page, required Object total}) => 'Prologue · ${page} sur ${total}';

  /// fr: 'Suite'
  String get next => 'Suite';

  /// fr: 'Passer le prologue'
  String get skip => 'Passer le prologue';

  /// fr: 'Rejoindre le feu'
  String get join => 'Rejoindre le feu';

  List<String> get titles => [
    'Le dernier car',
    'La règle du feu',
    'Comment se passe la veillée',
  ];
  List<String> get pages => [
    'Le car te laisse au bout de la route forestière. Le suivant ne repassera qu’à l’aube.\n\nChaque été, Freddy, Billy, Jason et Michael se retrouvent ici, au bord du lac de Bluestock. Ils étaient dans la même classe, enfants. Adrian aussi, paraît-il. Tout le monde le connaît, sans trop savoir depuis quand.\n\nToi, tu as rejoint leur école plus tard. C’est la première fois qu’on t’invite.',
    'Ici, la nuit se passe à se raconter des histoires de tueurs. Chacun la sienne, de la fin d’après-midi aux dernières braises.\n\nEt la règle veut que le nouveau ne se contente pas d’écouter. Quand un conteur prend la parole, il te prête son rôle. Dans son histoire, c’est toi qui fouilles les pièces, qui marches dans le noir et qui croises son monstre.\n\nCe sont des histoires d’horreur. Elles finissent rarement bien pour leur héros. Ce n’est pas grave : à la fin du récit, tu te retrouves au bord du feu.',
  ];
  List<String> get steps => [
    'Écoute un conteur, puis entre dans son récit.',
    'Explore les lieux. Examine ce qui t’entoure, ramasse et combine des objets, résous les mécanismes qui barrent la route.',
    'Quand des pas approchent, cache-toi. À la fin du récit, il faudra affronter son monstre.',
    'Entre deux récits, parle aux autres autour du feu. Les détails troublants relevés dans les histoires t’ouvrent de nouvelles questions, et ton carnet garde ce qui ne colle pas.',
  ];

  /// fr: 'Le car repasse à l’aube. Il reste une place près du feu.'
  String get farewell => 'Le car repasse à l’aube. Il reste une place près du feu.';
}

// Path: rails
class Translations$rails$fr {
  Translations$rails$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Départ'
  String get departure => 'Départ';

  /// fr: ' → arrivée'
  String get arrival => ' → arrivée';

  /// fr: ' · interrompu'
  String get interrupted => ' · interrompu';

  /// fr: 'branche montante'
  String get branchUp => 'branche montante';

  /// fr: 'branche descendante'
  String get branchDown => 'branche descendante';

  /// fr: 'Plan des voies. Trajet : ${trip}'
  String plan({required Object trip}) => 'Plan des voies. Trajet : ${trip}';

  /// fr: '${code} · ${name}'
  String station({required Object code, required Object name}) => '${code} · ${name}';

  /// fr: '${label}, ${branch}, basculer'
  String switchTrack({required Object label, required Object branch}) => '${label}, ${branch}, basculer';
}

// Path: response
class Translations$response$fr {
  Translations$response$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu portes la cloche.'
  String get haveBell => 'Tu portes la cloche.';

  /// fr: 'La cloche est au sud.'
  String get bellSouth => 'La cloche est au sud.';

  /// fr: 'Le reflet suit ton geste.'
  String get reflected => 'Le reflet suit ton geste.';

  /// fr: 'Blanc remonte son appareil.'
  String get cameraWinds => 'Blanc remonte son appareil.';

  /// fr: 'Tu dois rapporter la cloche.'
  String get needBell => 'Tu dois rapporter la cloche.';

  /// fr: 'L’écho dure encore ${steps} pas.'
  String echoSteps({required Object steps}) => 'L’écho dure encore ${steps} pas.';

  /// fr: 'Les ronces barrent le passage.'
  String get brambles => 'Les ronces barrent le passage.';

  /// fr: 'Vos silhouettes se superposent.'
  String get aligned => 'Vos silhouettes se superposent.';

  /// fr: 'Tu passes sous le porche suivant.'
  String get nextPorch => 'Tu passes sous le porche suivant.';

  /// fr: 'Tu entres dans l’ombre du capuchon.'
  String get intoShadow => 'Tu entres dans l’ombre du capuchon.';

  /// fr: 'Émile retire son chapeau. La piste est à toi.'
  String get circusComplete => 'Émile retire son chapeau. La piste est à toi.';

  /// fr: 'Tu relances la balle. Une autre redescend déjà.'
  String get juggled => 'Tu relances la balle. Une autre redescend déjà.';

  /// fr: 'Une syllabe d’Adrian disparaît dans le souffle.'
  String get transmitted => 'Une syllabe d’Adrian disparaît dans le souffle.';

  /// fr: 'L’obturateur claque. Ta silhouette reste invisible.'
  String get escapedFlash => 'L’obturateur claque. Ta silhouette reste invisible.';

  /// fr: 'L’écho de la cloche part dans la direction opposée.'
  String get bellEcho => 'L’écho de la cloche part dans la direction opposée.';

  /// fr: 'Le Masque prend ta place. Jardin répond à cour et cour répond à jardin.'
  String get maskCaught => 'Le Masque prend ta place. Jardin répond à cour et cour répond à jardin.';

  /// fr: 'L’Ombre a rejoint ta trace. Fais sonner la cloche pour creuser la distance.'
  String get shadowCaught => 'L’Ombre a rejoint ta trace. Fais sonner la cloche pour creuser la distance.';

  /// fr: 'La balle rebondit dans la sciure. Sa traînée indique de quel côté elle descend.'
  String get droppedBall => 'La balle rebondit dans la sciure. Sa traînée indique de quel côté elle descend.';

  /// fr: 'La voix couvre ton appel. La première flèche du ruban annonce le prochain décalage.'
  String get jammed => 'La voix couvre ton appel. La première flèche du ruban annonce le prochain décalage.';

  /// fr: 'L’éclair te fixe sur le papier. Au prochain essai, fige-toi quand Blanc vise ou double son cliché.'
  String get exposed => 'L’éclair te fixe sur le papier. Au prochain essai, fige-toi quand Blanc vise ou double son cliché.';
}

// Path: settings
class Translations$settings$fr {
  Translations$settings$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Licences'
  String get licenses => 'Licences';

  /// fr: 'Lecture des licences'
  String get loadingLicenses => 'Lecture des licences';

  /// fr: 'Ambiances et bruitages'
  String get audio => 'Ambiances et bruitages';

  /// fr: 'Repères dans les décors'
  String get markers => 'Repères dans les décors';

  /// fr: 'Traque pendant l’exploration'
  String get chase => 'Traque pendant l’exploration';

  /// fr: 'Le monstre te cherche à certains moments du récit.'
  String get chaseDescription => 'Le monstre te cherche à certains moments du récit.';

  /// fr: 'La lecture des licences a échoué. Ferme ce panneau pour réessayer.'
  String get licensesFailed => 'La lecture des licences a échoué. Ferme ce panneau pour réessayer.';

  /// fr: 'Langue'
  String get language => 'Langue';

  /// fr: 'Comme l’appareil (${language})'
  String deviceLanguage({required Object language}) => 'Comme l’appareil (${language})';
}

// Path: stories
class Translations$stories$fr {
  Translations$stories$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final Translations$stories$circus$fr circus = Translations$stories$circus$fr.internal(_root);
  late final Translations$stories$dawn$fr dawn = Translations$stories$dawn$fr.internal(_root);
  late final Translations$stories$forest$fr forest = Translations$stories$forest$fr.internal(_root);
  late final Translations$stories$noir$fr noir = Translations$stories$noir$fr.internal(_root);
  late final Translations$stories$radio$fr radio = Translations$stories$radio$fr.internal(_root);
  late final Translations$stories$stage$fr stage = Translations$stories$stage$fr.internal(_root);
}

// Path: title
class Translations$title$fr {
  Translations$title$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'LAC DE BLUESTOCK'
  String get lake => 'LAC DE BLUESTOCK';

  /// fr: 'Nouvelle partie'
  String get start => 'Nouvelle partie';

  /// fr: 'Reprendre la veillée'
  String get resume => 'Reprendre la veillée';

  /// fr: 'Recommencer la veillée ?'
  String get restartPrompt => 'Recommencer la veillée ?';

  /// fr: 'Tu repartiras du premier récit. Ta progression et les souvenirs recueillis seront effacés.'
  String get restartMessage => 'Tu repartiras du premier récit. Ta progression et les souvenirs recueillis seront effacés.';

  /// fr: 'Recommencer'
  String get restartAction => 'Recommencer';

  /// fr: 'FIVE LITTLE KILLER STORIES'
  String get cover => 'FIVE LITTLE\nKILLER STORIES';

  /// fr: '${time} · ${who}'
  String checkpoint({required Object time, required Object who}) => '${time} · ${who}';

  /// fr: 'Il reste une place près du feu.'
  String get tagline => 'Il reste une place près du feu.';
}

// Path: travel
class Translations$travel$fr {
  Translations$travel$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu es ici'
  String get youAreHere => 'Tu es ici';

  /// fr: 'De nouveaux passages s’ouvriront au fil de tes découvertes.'
  String get unlockHint => 'De nouveaux passages s’ouvriront au fil de tes découvertes.';

  /// fr: 'Les pas sont tout proches. Pour sortir, rejoins une porte à pied ou attends qu’ils s’éloignent.'
  String get danger => 'Les pas sont tout proches. Pour sortir, rejoins une porte à pied ou attends qu’ils s’éloignent.';
}

// Path: camp.talks.noir_photo
class Translations$camp$talks$noir_photo$fr with CampTalkText {
  Translations$camp$talks$noir_photo$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ta photo de classe, tu l’as encore ?'
  @override
  String get ask => 'Ta photo de classe, tu l’as encore ?';

  /// fr: '« Chez ma mère, au-dessus du buffet. » Freddy compte sur ses doigts. « On est cinq dessus. Toi, tu n’étais pas encore dans notre classe. »'
  @override
  String get reply => '« Chez ma mère, au-dessus du buffet. » Freddy compte sur ses doigts. « On est cinq dessus. Toi, tu n’étais pas encore dans notre classe. »';

  /// fr: 'Freddy dit que sa photo de classe montre cinq enfants. Dans son récit, elle portait six prénoms.'
  @override
  String? get note => 'Freddy dit que sa photo de classe montre cinq enfants. Dans son récit, elle portait six prénoms.';
}

// Path: camp.talks.noir_crockery
class Translations$camp$talks$noir_crockery$fr with CampTalkText {
  Translations$camp$talks$noir_crockery$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rose attendait un enfant à dîner ?'
  @override
  String get ask => 'Rose attendait un enfant à dîner ?';

  /// fr: '« Rose vivait seule. » Freddy hésite. « Elle mettait quand même un couvert de plus. Pour le petit qui ne venait jamais. »'
  @override
  String get reply => '« Rose vivait seule. » Freddy hésite. « Elle mettait quand même un couvert de plus. Pour le petit qui ne venait jamais. »';

  /// fr: 'Rose mettait un couvert « pour le petit qui ne venait jamais ».'
  @override
  String? get note => 'Rose mettait un couvert « pour le petit qui ne venait jamais ».';
}

// Path: camp.talks.noir_versions
class Translations$camp$talks$noir_versions$fr with CampTalkText {
  Translations$camp$talks$noir_versions$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Freddy raconte toujours cette histoire ?'
  @override
  String get ask => 'Freddy raconte toujours cette histoire ?';

  /// fr: '« Chaque été. » Jason fronce les sourcils. « D’habitude, il n’y a pas de garçon dans le tram. Blanc tue Rose, Freddy l’arrête, et c’est tout. »'
  @override
  String get reply => '« Chaque été. » Jason fronce les sourcils. « D’habitude, il n’y a pas de garçon dans le tram. Blanc tue Rose, Freddy l’arrête, et c’est tout. »';

  /// fr: 'Selon Jason, le garçon du tram n’apparaît dans aucune autre version de l’histoire de Freddy.'
  @override
  String? get note => 'Selon Jason, le garçon du tram n’apparaît dans aucune autre version de l’histoire de Freddy.';
}

// Path: camp.talks.noir_lake
class Translations$camp$talks$noir_lake$fr with CampTalkText {
  Translations$camp$talks$noir_lake$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Qu’est-ce que tu regardes, sur le lac ?'
  @override
  String get ask => 'Qu’est-ce que tu regardes, sur le lac ?';

  /// fr: '« Les vagues. Ma mère disait que la septième rapporte toujours quelque chose. » Jason compte en silence et s’arrête à six.'
  @override
  String get reply => '« Les vagues. Ma mère disait que la septième rapporte toujours quelque chose. » Jason compte en silence et s’arrête à six.';
}

// Path: camp.talks.noir_rain
class Translations$camp$talks$noir_rain$fr with CampTalkText {
  Translations$camp$talks$noir_rain$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu as eu peur ?'
  @override
  String get ask => 'Tu as eu peur ?';

  /// fr: '« Moi ? » Michael fait tourner sa pièce. « Les histoires de Freddy finissent toujours sous la pluie. C’est bien le seul à savoir faire pleuvoir quand il fait beau. »'
  @override
  String get reply => '« Moi ? » Michael fait tourner sa pièce. « Les histoires de Freddy finissent toujours sous la pluie. C’est bien le seul à savoir faire pleuvoir quand il fait beau. »';
}

// Path: camp.talks.noir_umbrella
class Translations$camp$talks$noir_umbrella$fr with CampTalkText {
  Translations$camp$talks$noir_umbrella$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quelqu’un avait un parapluie jaune, à l’école ?'
  @override
  String get ask => 'Quelqu’un avait un parapluie jaune, à l’école ?';

  /// fr: '« Adrian. » La pièce s’immobilise. « Il l’ouvrait en classe pour qu’on le laisse tranquille. Je croyais que personne d’autre ne s’en souvenait. »'
  @override
  String get reply => '« Adrian. » La pièce s’immobilise. « Il l’ouvrait en classe pour qu’on le laisse tranquille. Je croyais que personne d’autre ne s’en souvenait. »';

  /// fr: 'Michael se souvient du parapluie jaune d’Adrian, à l’école. Celui du bureau de Freddy était resté sec.'
  @override
  String? get note => 'Michael se souvient du parapluie jaune d’Adrian, à l’école. Celui du bureau de Freddy était resté sec.';
}

// Path: camp.talks.noir_tram
class Translations$camp$talks$noir_tram$fr with CampTalkText {
  Translations$camp$talks$noir_tram$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu as déjà pris ce tram ?'
  @override
  String get ask => 'Tu as déjà pris ce tram ?';

  /// fr: '« Il n’y a plus de tram à Bluestock depuis longtemps. » Adrian sourit. « Mais j’aime bien l’idée qu’on m’attende dans la dernière voiture. »'
  @override
  String get reply => '« Il n’y a plus de tram à Bluestock depuis longtemps. » Adrian sourit. « Mais j’aime bien l’idée qu’on m’attende dans la dernière voiture. »';
}

// Path: camp.talks.noir_spool
class Translations$camp$talks$noir_spool$fr with CampTalkText {
  Translations$camp$talks$noir_spool$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'D’où vient ta bobine de fil rouge ?'
  @override
  String get ask => 'D’où vient ta bobine de fil rouge ?';

  /// fr: 'Adrian referme la main. « Je l’ai trouvée dans l’herbe, ce soir. Elle était déjà coupée. »'
  @override
  String get reply => 'Adrian referme la main. « Je l’ai trouvée dans l’herbe, ce soir. Elle était déjà coupée. »';

  /// fr: 'Adrian dit avoir trouvé sa bobine dans l’herbe. Au dépôt, le fil avait été coupé au couteau, et l’étiquette disait « À rendre à A. »'
  @override
  String? get note => 'Adrian dit avoir trouvé sa bobine dans l’herbe. Au dépôt, le fil avait été coupé au couteau, et l’étiquette disait « À rendre à A. »';
}

// Path: camp.talks.stage_stairs
class Translations$camp$talks$stage_stairs$fr with CampTalkText {
  Translations$camp$talks$stage_stairs$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Comment tu t’es cassé la jambe ?'
  @override
  String get ask => 'Comment tu t’es cassé la jambe ?';

  /// fr: '« Dans l’escalier de scène, à la générale. » Billy compte sur ses doigts. « Neuf marches. Ou treize. Je n’ai jamais su combien il y en avait. »'
  @override
  String get reply => '« Dans l’escalier de scène, à la générale. » Billy compte sur ses doigts. « Neuf marches. Ou treize. Je n’ai jamais su combien il y en avait. »';

  /// fr: 'Billy ne sait pas combien de marches comptait l’escalier où il est tombé. Adrian, lui, s’en souvient.'
  @override
  String? get note => 'Billy ne sait pas combien de marches comptait l’escalier où il est tombé. Adrian, lui, s’en souvient.';
}

// Path: camp.talks.stage_applause
class Translations$camp$talks$stage_applause$fr with CampTalkText {
  Translations$camp$talks$stage_applause$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Qui a applaudi avant que tu commences ?'
  @override
  String get ask => 'Qui a applaudi avant que tu commences ?';

  /// fr: 'Billy hausse les épaules. « Un gamin, au dernier rang. Le seul spectateur de la générale. » Il regarde Adrian, puis détourne les yeux.'
  @override
  String get reply => 'Billy hausse les épaules. « Un gamin, au dernier rang. Le seul spectateur de la générale. » Il regarde Adrian, puis détourne les yeux.';

  /// fr: 'Le seul spectateur de la générale de Billy était un gamin du dernier rang, qui applaudissait avant le début.'
  @override
  String? get note => 'Le seul spectateur de la générale de Billy était un gamin du dernier rang, qui applaudissait avant le début.';
}

// Path: camp.talks.stage_plaster
class Translations$camp$talks$stage_plaster$fr with CampTalkText {
  Translations$camp$talks$stage_plaster$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu te souviens du plâtre de Billy ?'
  @override
  String get ask => 'Tu te souviens du plâtre de Billy ?';

  /// fr: '« On l’a tous signé. » Freddy fronce les sourcils. « Cinq signatures. Je me rappelle avoir pensé qu’il restait la place d’une sixième. »'
  @override
  String get reply => '« On l’a tous signé. » Freddy fronce les sourcils. « Cinq signatures. Je me rappelle avoir pensé qu’il restait la place d’une sixième. »';
}

// Path: camp.talks.stage_mask
class Translations$camp$talks$stage_mask$fr with CampTalkText {
  Translations$camp$talks$stage_mask$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le Masque, c’était qui ?'
  @override
  String get ask => 'Le Masque, c’était qui ?';

  /// fr: '« Un acteur qui n’a jamais eu de rôle. » Michael rit trop fort. « Tous les théâtres en ont un. »'
  @override
  String get reply => '« Un acteur qui n’a jamais eu de rôle. » Michael rit trop fort. « Tous les théâtres en ont un. »';
}

// Path: camp.talks.stage_fall
class Translations$camp$talks$stage_fall$fr with CampTalkText {
  Translations$camp$talks$stage_fall$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quelqu’un a vu Billy tomber ?'
  @override
  String get ask => 'Quelqu’un a vu Billy tomber ?';

  /// fr: '« Personne. On était tous en coulisse. » La pièce de Michael s’arrête sur son genou. « Enfin… presque tous. »'
  @override
  String get reply => '« Personne. On était tous en coulisse. » La pièce de Michael s’arrête sur son genou. « Enfin… presque tous. »';

  /// fr: 'Michael affirme que personne n’a vu Billy tomber, puis se reprend : presque personne.'
  @override
  String? get note => 'Michael affirme que personne n’a vu Billy tomber, puis se reprend : presque personne.';
}

// Path: camp.talks.stage_role
class Translations$camp$talks$stage_role$fr with CampTalkText {
  Translations$camp$talks$stage_role$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu jouais dans la troupe ?'
  @override
  String get ask => 'Tu jouais dans la troupe ?';

  /// fr: '« Je n’ai jamais eu de rôle. » Adrian sourit. « Mais je connaissais tous les textes. Il faut bien que quelqu’un écoute. »'
  @override
  String get reply => '« Je n’ai jamais eu de rôle. » Adrian sourit. « Mais je connaissais tous les textes. Il faut bien que quelqu’un écoute. »';
}

// Path: camp.talks.stage_coat
class Translations$camp$talks$stage_coat$fr with CampTalkText {
  Translations$camp$talks$stage_coat$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le manteau n° 6 du vestiaire, c’était le tien ?'
  @override
  String get ask => 'Le manteau n° 6 du vestiaire, c’était le tien ?';

  /// fr: '« Je n’ai jamais eu de manteau à ma taille. » Adrian tire sur ses manches trop courtes. « Tu dois confondre. »'
  @override
  String get reply => '« Je n’ai jamais eu de manteau à ma taille. » Adrian tire sur ses manches trop courtes. « Tu dois confondre. »';

  /// fr: 'Adrian nie avoir laissé un manteau au vestiaire. Le manteau d’enfant n° 6 cachait pourtant une bobine de fil rouge.'
  @override
  String? get note => 'Adrian nie avoir laissé un manteau au vestiaire. Le manteau d’enfant n° 6 cachait pourtant une bobine de fil rouge.';
}

// Path: camp.talks.forest_mother
class Translations$camp$talks$forest_mother$fr with CampTalkText {
  Translations$camp$talks$forest_mother$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ta mère a vraiment disparu pendant la crue ?'
  @override
  String get ask => 'Ta mère a vraiment disparu pendant la crue ?';

  /// fr: '« Elle a ramené deux enfants avant que l’eau monte. » Jason tisonne. « Moi. Et un autre. On ne m’a jamais dit qui. »'
  @override
  String get reply => '« Elle a ramené deux enfants avant que l’eau monte. » Jason tisonne. « Moi. Et un autre. On ne m’a jamais dit qui. »';

  /// fr: 'Jason dit ignorer qui était le second enfant de la barque. Son propre récit le nomme pourtant.'
  @override
  String? get note => 'Jason dit ignorer qui était le second enfant de la barque. Son propre récit le nomme pourtant.';
}

// Path: camp.talks.forest_vest
class Translations$camp$talks$forest_vest$fr with CampTalkText {
  Translations$camp$talks$forest_vest$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le petit gilet du quai, il était à qui ?'
  @override
  String get ask => 'Le petit gilet du quai, il était à qui ?';

  /// fr: '« À moi. » Jason hésite. « Non. Le mien était orange. Celui-là était jaune, comme un parapluie. »'
  @override
  String get reply => '« À moi. » Jason hésite. « Non. Le mien était orange. Celui-là était jaune, comme un parapluie. »';

  /// fr: 'Jason se souvient d’un second gilet, jaune « comme un parapluie ».'
  @override
  String? get note => 'Jason se souvient d’un second gilet, jaune « comme un parapluie ».';
}

// Path: camp.talks.forest_flood
class Translations$camp$talks$forest_flood$fr with CampTalkText {
  Translations$camp$talks$forest_flood$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu étais au lac, l’année de la crue ?'
  @override
  String get ask => 'Tu étais au lac, l’année de la crue ?';

  /// fr: '« On était tous là. Cinq gamins sur le ponton, à regarder l’eau monter. » Freddy réfléchit. « Ou six. Je ne sais plus. »'
  @override
  String get reply => '« On était tous là. Cinq gamins sur le ponton, à regarder l’eau monter. » Freddy réfléchit. « Ou six. Je ne sais plus. »';
}

// Path: camp.talks.forest_fish
class Translations$camp$talks$forest_fish$fr with CampTalkText {
  Translations$camp$talks$forest_fish$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Qui gravait des poissons sur les arbres ?'
  @override
  String get ask => 'Qui gravait des poissons sur les arbres ?';

  /// fr: '« Personne de chez nous. » Billy sourit. « Enfin, Adrian en dessinait partout. Il disait que c’étaient les seuls à ne jamais parler. »'
  @override
  String get reply => '« Personne de chez nous. » Billy sourit. « Enfin, Adrian en dessinait partout. Il disait que c’étaient les seuls à ne jamais parler. »';

  /// fr: 'Billy attribue les poissons gravés à Adrian. Les copeaux sous celui du sentier étaient frais.'
  @override
  String? get note => 'Billy attribue les poissons gravés à Adrian. Les copeaux sous celui du sentier étaient frais.';
}

// Path: camp.talks.forest_boat
class Translations$camp$talks$forest_boat$fr with CampTalkText {
  Translations$camp$talks$forest_boat$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu as déjà pris la barque de la passeuse ?'
  @override
  String get ask => 'Tu as déjà pris la barque de la passeuse ?';

  /// fr: '« Je n’aime pas l’eau. » Adrian regarde le lac. « Elle m’a gardé une fois. Après, plus personne. »'
  @override
  String get reply => '« Je n’aime pas l’eau. » Adrian regarde le lac. « Elle m’a gardé une fois. Après, plus personne. »';
}

// Path: camp.talks.forest_seedling
class Translations$camp$talks$forest_seedling$fr with CampTalkText {
  Translations$camp$talks$forest_seedling$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les pousses en forme d’enfant, à la pépinière…'
  @override
  String get ask => 'Les pousses en forme d’enfant, à la pépinière…';

  /// fr: '« C’est joli, non ? » Adrian ne cille pas. « Quelqu’un voulait qu’on se souvienne de lui. Les plantes, au moins, finissent par grandir. »'
  @override
  String get reply => '« C’est joli, non ? » Adrian ne cille pas. « Quelqu’un voulait qu’on se souvienne de lui. Les plantes, au moins, finissent par grandir. »';

  /// fr: 'Adrian connaît la silhouette en pousses de la pépinière, alors que ce n’est pas son histoire.'
  @override
  String? get note => 'Adrian connaît la silhouette en pousses de la pépinière, alors que ce n’est pas son histoire.';
}

// Path: camp.talks.circus_emile
class Translations$camp$talks$circus_emile$fr with CampTalkText {
  Translations$camp$talks$circus_emile$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Émile a existé ?'
  @override
  String get ask => 'Émile a existé ?';

  /// fr: '« Il faisait la parade, l’été où le cirque s’est arrêté au lac. » Michael fait rouler sa pièce. « Il m’a appris ce tour. Il disait qu’on garde toujours une pièce pour celui qui n’a rien payé. »'
  @override
  String get reply =>
      '« Il faisait la parade, l’été où le cirque s’est arrêté au lac. » Michael fait rouler sa pièce. « Il m’a appris ce tour. Il disait qu’on garde toujours une pièce pour celui qui n’a rien payé. »';
}

// Path: camp.talks.circus_wagon
class Translations$camp$talks$circus_wagon$fr with CampTalkText {
  Translations$camp$talks$circus_wagon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Qui dormait dans le dernier wagon ?'
  @override
  String get ask => 'Qui dormait dans le dernier wagon ?';

  /// fr: 'Michael s’arrête de jouer avec sa pièce. « Personne. » Puis, plus bas : « Émile y cachait un gamin du camp. Un gamin que personne ne venait chercher. »'
  @override
  String get reply => 'Michael s’arrête de jouer avec sa pièce. « Personne. » Puis, plus bas : « Émile y cachait un gamin du camp. Un gamin que personne ne venait chercher. »';

  /// fr: 'Michael dit d’abord que personne ne dormait dans le dernier wagon, puis parle d’un gamin du camp que personne ne venait chercher.'
  @override
  String? get note => 'Michael dit d’abord que personne ne dormait dans le dernier wagon, puis parle d’un gamin du camp que personne ne venait chercher.';
}

// Path: camp.talks.circus_smile
class Translations$camp$talks$circus_smile$fr with CampTalkText {
  Translations$camp$talks$circus_smile$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Michael sourit sur toutes les photos ?'
  @override
  String get ask => 'Michael sourit sur toutes les photos ?';

  /// fr: '« Sur toutes celles du camp. » Freddy réfléchit. « Sauf une, où il regarde quelqu’un hors du cadre. »'
  @override
  String get reply => '« Sur toutes celles du camp. » Freddy réfléchit. « Sauf une, où il regarde quelqu’un hors du cadre. »';
}

// Path: camp.talks.circus_umbrella
class Translations$camp$talks$circus_umbrella$fr with CampTalkText {
  Translations$camp$talks$circus_umbrella$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Encore un parapluie jaune, sous le chapiteau…'
  @override
  String get ask => 'Encore un parapluie jaune, sous le chapiteau…';

  /// fr: 'Freddy pâlit. « Dans l’histoire de Michael aussi ? » Il cherche Adrian du regard. « Moi, je ne l’avais pas mis dans la mienne. »'
  @override
  String get reply => 'Freddy pâlit. « Dans l’histoire de Michael aussi ? » Il cherche Adrian du regard. « Moi, je ne l’avais pas mis dans la mienne. »';

  /// fr: 'Freddy assure ne pas avoir placé de parapluie jaune dans son récit. Il y en avait pourtant un dans son bureau.'
  @override
  String? get note => 'Freddy assure ne pas avoir placé de parapluie jaune dans son récit. Il y en avait pourtant un dans son bureau.';
}

// Path: camp.talks.circus_circus
class Translations$camp$talks$circus_circus$fr with CampTalkText {
  Translations$camp$talks$circus_circus$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu es allé voir le cirque d’Émile ?'
  @override
  String get ask => 'Tu es allé voir le cirque d’Émile ?';

  /// fr: '« Une fois. J’ai pleuré pendant tout le numéro des clowns. » Billy sourit. « Le seul qui ne riait pas de moi, c’était un garçon assis à côté. »'
  @override
  String get reply => '« Une fois. J’ai pleuré pendant tout le numéro des clowns. » Billy sourit. « Le seul qui ne riait pas de moi, c’était un garçon assis à côté. »';
}

// Path: camp.talks.circus_puppet
class Translations$camp$talks$circus_puppet$fr with CampTalkText {
  Translations$camp$talks$circus_puppet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La marionnette du guichet parlait toute seule.'
  @override
  String get ask => 'La marionnette du guichet parlait toute seule.';

  /// fr: '« Comme le Masque. » Billy frissonne. « Celui qui ne parle jamais finit toujours par emprunter la voix de quelqu’un. »'
  @override
  String get reply => '« Comme le Masque. » Billy frissonne. « Celui qui ne parle jamais finit toujours par emprunter la voix de quelqu’un. »';

  /// fr: 'Pour Billy, la marionnette du guichet et le Masque empruntent tous deux la voix des autres.'
  @override
  String? get note => 'Pour Billy, la marionnette du guichet et le Masque empruntent tous deux la voix des autres.';
}

// Path: camp.talks.circus_laugh
class Translations$camp$talks$circus_laugh$fr with CampTalkText {
  Translations$camp$talks$circus_laugh$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Pourquoi le clown riait encore, à la fin ?'
  @override
  String get ask => 'Pourquoi le clown riait encore, à la fin ?';

  /// fr: '« Parce que quelqu’un d’autre riait à sa place. » Jason fixe le feu. « Comme une voix à la radio. »'
  @override
  String get reply => '« Parce que quelqu’un d’autre riait à sa place. » Jason fixe le feu. « Comme une voix à la radio. »';
}

// Path: stories.circus
class Translations$stories$circus$fr with StoryText {
  Translations$stories$circus$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'The Clown’s Smile'
  @override
  String get title => 'The Clown’s Smile';

  /// fr: 'Michael'
  @override
  String get who => 'Michael';

  /// fr: 'Nuit noire'
  @override
  String get time => 'Nuit noire';

  /// fr: 'Michael fait rouler une pièce sur ses jointures. « Un clown m’a appris ça. Ce qu’il savait le mieux faire, c’était rendre la monnaie à quelqu’un qui n’avait rien payé. » La pièce tombe dans l’herbe. Tu la ramasses dans la sciure. Dans son histoire, tu es Michael, engagé comme petit Auguste dans un cirque de passage. Le grand clown de la troupe sourit sur toutes les affiches, et personne n’a jamais vu son vrai visage. Ce soir, la piste est déserte, la roulotte du directeur est vide, et quelqu’un rit dans la caisse aux accessoires. Découvre ce que cache ce sourire.'
  @override
  String get opening =>
      'Michael fait rouler une pièce sur ses jointures. « Un clown m’a appris ça. Ce qu’il savait le mieux faire, c’était rendre la monnaie à quelqu’un qui n’avait rien payé. » La pièce tombe dans l’herbe. Tu la ramasses dans la sciure.\n\nDans son histoire, tu es Michael, engagé comme petit Auguste dans un cirque de passage. Le grand clown de la troupe sourit sur toutes les affiches, et personne n’a jamais vu son vrai visage. Ce soir, la piste est déserte, la roulotte du directeur est vide, et quelqu’un rit dans la caisse aux accessoires.\n\nDécouvre ce que cache ce sourire.';

  /// fr: 'Le dernier masque tombe. Le clown a ton visage, un jour de chagrin. Tu lui rends son vrai nez. Le rire continue, même quand le chapiteau se replie sur vous comme une boîte à musique. La pièce de Michael est tombée sur la tranche entre deux pierres. Adrian la ramasse avant toi. Dans sa paume, elle ne projette aucune ombre.'
  @override
  String get ending =>
      'Le dernier masque tombe. Le clown a ton visage, un jour de chagrin. Tu lui rends son vrai nez. Le rire continue, même quand le chapiteau se replie sur vous comme une boîte à musique.\n\nLa pièce de Michael est tombée sur la tranche entre deux pierres. Adrian la ramasse avant toi. Dans sa paume, elle ne projette aucune ombre.';

  /// fr: 'La photo sans sourire'
  @override
  String get memento => 'La photo sans sourire';

  @override
  Map<String, RoomText> get rooms => {
    'boxOffice': Translations$stories$circus$rooms$boxOffice$fr.internal(_root),
    'caravan': Translations$stories$circus$rooms$caravan$fr.internal(_root),
    'ring': Translations$stories$circus$rooms$ring$fr.internal(_root),
    'workshop': Translations$stories$circus$rooms$workshop$fr.internal(_root),
    'mirrors': Translations$stories$circus$rooms$mirrors$fr.internal(_root),
    'lastLaugh': Translations$stories$circus$rooms$lastLaugh$fr.internal(_root),
    'photoTent': Translations$stories$circus$rooms$photoTent$fr.internal(_root),
    'organ': Translations$stories$circus$rooms$organ$fr.internal(_root),
    'tailor': Translations$stories$circus$rooms$tailor$fr.internal(_root),
    'railway': Translations$stories$circus$rooms$railway$fr.internal(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'poster': Translations$stories$circus$discoveries$poster$fr.internal(_root),
    'coin': Translations$stories$circus$discoveries$coin$fr.internal(_root),
    'till': Translations$stories$circus$discoveries$till$fr.internal(_root),
    'puppet': Translations$stories$circus$discoveries$puppet$fr.internal(_root),
    'thread': Translations$stories$circus$discoveries$thread$fr.internal(_root),
    'diary': Translations$stories$circus$discoveries$diary$fr.internal(_root),
    'photo': Translations$stories$circus$discoveries$photo$fr.internal(_root),
    'palette': Translations$stories$circus$discoveries$palette$fr.internal(_root),
    'frame': Translations$stories$circus$discoveries$frame$fr.internal(_root),
    'pendulum': Translations$stories$circus$discoveries$pendulum$fr.internal(_root),
    'stools': Translations$stories$circus$discoveries$stools$fr.internal(_root),
    'rehearse': Translations$stories$circus$discoveries$rehearse$fr.internal(_root),
    'umbrella': Translations$stories$circus$discoveries$umbrella$fr.internal(_root),
    'strip': Translations$stories$circus$discoveries$strip$fr.internal(_root),
    'box': Translations$stories$circus$discoveries$box$fr.internal(_root),
    'nose': Translations$stories$circus$discoveries$nose$fr.internal(_root),
    'threshold': Translations$stories$circus$discoveries$threshold$fr.internal(_root),
    'glass': Translations$stories$circus$discoveries$glass$fr.internal(_root),
    'name': Translations$stories$circus$discoveries$name$fr.internal(_root),
    'final': Translations$stories$circus$discoveries$final$fr.internal(_root),
    'gift': Translations$stories$circus$discoveries$gift$fr.internal(_root),
    'photographer': Translations$stories$circus$discoveries$photographer$fr.internal(_root),
    'ticket': Translations$stories$circus$discoveries$ticket$fr.internal(_root),
    'pipes': Translations$stories$circus$discoveries$pipes$fr.internal(_root),
    'song': Translations$stories$circus$discoveries$song$fr.internal(_root),
    'silks': Translations$stories$circus$discoveries$silks$fr.internal(_root),
    'wagons': Translations$stories$circus$discoveries$wagons$fr.internal(_root),
    'tailor': Translations$stories$circus$discoveries$tailor$fr.internal(_root),
    'convoy': Translations$stories$circus$discoveries$convoy$fr.internal(_root),
    'restore': Translations$stories$circus$discoveries$restore$fr.internal(_root),
    'horse': Translations$stories$circus$discoveries$horse$fr.internal(_root),
    'wagon': Translations$stories$circus$discoveries$wagon$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': Translations$stories$circus$witnesses$final$fr.internal(_root),
    'photographer': Translations$stories$circus$witnesses$photographer$fr.internal(_root),
    'tailor': Translations$stories$circus$witnesses$tailor$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'till': Translations$stories$circus$puzzles$till$fr.internal(_root),
    'rehearse': Translations$stories$circus$puzzles$rehearse$fr.internal(_root),
    'box': Translations$stories$circus$puzzles$box$fr.internal(_root),
    'final': Translations$stories$circus$puzzles$final$fr.internal(_root),
    'photographer': Translations$stories$circus$puzzles$photographer$fr.internal(_root),
    'convoy': Translations$stories$circus$puzzles$convoy$fr.internal(_root),
    'song': Translations$stories$circus$puzzles$song$fr.internal(_root),
    'wagons': Translations$stories$circus$puzzles$wagons$fr.internal(_root),
    'restore': Translations$stories$circus$puzzles$restore$fr.internal(_root),
  };
  @override
  Map<String, String> get items => {
    'holedSou': 'Sou percé',
    'blueThread': 'Fil bleu',
    'corkNose': 'Nez de liège',
    'emileNegative': 'Négatif d’Émile',
    'hangingSou': 'Sou suspendu',
    'cardboardSleeve': 'Manchon de carton',
    'glassLens': 'Lentille de verre',
    'viewer': 'Visionneuse',
    'loadedViewer': 'Visionneuse chargée',
    'emptyFrame': 'Cadre vide',
    'emilePrint': 'Épreuve d’Émile',
    'emilePortrait': 'Portrait d’Émile',
  };
  @override
  Map<String, String> get recipes => {
    'hangingSou': 'Au bout du fil bleu, le sou devient le contrepoids d’un tout petit balancier.',
    'viewer': 'Le verre tient dans le rebord du carton. Par l’œilleton, tu vois ton pouce en grand quand tu le passes devant la fente.',
    'loadedViewer': 'La bande glisse dans la fente. Contre la lumière, tu distingues les mains d’Émile sur trois vues de suite.',
    'emilePortrait': 'L’épreuve glisse dans le cadre comme si elle avait été tirée à sa mesure. Émile, sourcils froncés, regarde enfin l’objectif. C’est la bonne.',
  };
  @override
  Map<String, String> get objectives => {
    'till': 'Trouver le tarif des artistes.',
    'rehearse': 'Placer les artistes pour la répétition.',
    'box': 'Faire jouer le carton perforé.',
    'name': 'Retrouver le nom du grand clown.',
    'photographer': 'Identifier la retouche des affiches.',
    'convoy': 'Comprendre ce que contenait la caisse de l’orgue.',
    'wagons': 'Reconstituer le trajet du convoi.',
    'restore': 'Tirer la photo qu’Émile voulait garder.',
    'gift': 'Rendre à Émile la photo qu’il réclamait.',
    'final': 'Rendre leur place aux trois reflets.',
  };
}

// Path: stories.dawn
class Translations$stories$dawn$fr with StoryText {
  Translations$stories$dawn$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'The Sixth Voice'
  @override
  String get title => 'The Sixth Voice';

  /// fr: 'Toi'
  @override
  String get who => 'Toi';

  /// fr: 'Avant l’aube'
  @override
  String get time => 'Avant l’aube';

  /// fr: 'Freddy, Billy, Jason et Michael ne respirent plus. À côté du récepteur, Adrian tient les cinq pages de son cahier. Sur la dernière, tu lis ton nom. L’écriture est encore humide. « Si tu racontes l’histoire jusqu’au bout, je peux rentrer avec vous. » La voix vient du poste, pas du garçon. Au-delà des pins, les phares du premier car glissent entre les troncs.'
  @override
  String get opening =>
      'Freddy, Billy, Jason et Michael ne respirent plus. À côté du récepteur, Adrian tient les cinq pages de son cahier. Sur la dernière, tu lis ton nom. L’écriture est encore humide.\n\n« Si tu racontes l’histoire jusqu’au bout, je peux rentrer avec vous. » La voix vient du poste, pas du garçon. Au-delà des pins, les phares du premier car glissent entre les troncs.';

  /// fr: 'Tu t’assieds juste derrière le chauffeur. « Oui, laissez-la allumée, s’il vous plaît. » Il bascule le petit interrupteur au-dessus du pare-brise. Sur ta manche, une tache de pluie commence à sécher.'
  @override
  String get ending =>
      'Tu t’assieds juste derrière le chauffeur. « Oui, laissez-la allumée, s’il vous plaît. » Il bascule le petit interrupteur au-dessus du pare-brise. Sur ta manche, une tache de pluie commence à sécher.';

  /// fr: ''
  @override
  String get memento => '';

  @override
  Map<String, RoomText> get rooms => {
    'ashes': Translations$stories$dawn$rooms$ashes$fr.internal(_root),
    'costumes': Translations$stories$dawn$rooms$costumes$fr.internal(_root),
    'trail': Translations$stories$dawn$rooms$trail$fr.internal(_root),
    'mirrors': Translations$stories$dawn$rooms$mirrors$fr.internal(_root),
    'rescue': Translations$stories$dawn$rooms$rescue$fr.internal(_root),
    'road': Translations$stories$dawn$rooms$road$fr.internal(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'lamp': Translations$stories$dawn$discoveries$lamp$fr.internal(_root),
    'cell': Translations$stories$dawn$discoveries$cell$fr.internal(_root),
    'page': Translations$stories$dawn$discoveries$page$fr.internal(_root),
    'embers': Translations$stories$dawn$discoveries$embers$fr.internal(_root),
    'play': Translations$stories$dawn$discoveries$play$fr.internal(_root),
    'map': Translations$stories$dawn$discoveries$map$fr.internal(_root),
    'cross': Translations$stories$dawn$discoveries$cross$fr.internal(_root),
    'reflection': Translations$stories$dawn$discoveries$reflection$fr.internal(_root),
    'wheel': Translations$stories$dawn$discoveries$wheel$fr.internal(_root),
    'label': Translations$stories$dawn$discoveries$label$fr.internal(_root),
    'radio': Translations$stories$dawn$discoveries$radio$fr.internal(_root),
    'exit': Translations$stories$dawn$discoveries$exit$fr.internal(_root),
    'driver': Translations$stories$dawn$discoveries$driver$fr.internal(_root),
    'bus': Translations$stories$dawn$discoveries$bus$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'driver': Translations$stories$dawn$witnesses$driver$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'play': Translations$stories$dawn$puzzles$play$fr.internal(_root),
    'cross': Translations$stories$dawn$puzzles$cross$fr.internal(_root),
    'wheel': Translations$stories$dawn$puzzles$wheel$fr.internal(_root),
    'radio': Translations$stories$dawn$puzzles$radio$fr.internal(_root),
  };
  @override
  Map<String, String> get items => {
    'emptyTorch': 'Torche vide',
    'battery': 'Pile',
    'litTorch': 'Torche allumée',
  };
  @override
  Map<String, String> get recipes => {
    'litTorch': 'Le faisceau passe au travers du papier comme la lampe de Freddy.',
  };
  @override
  Map<String, String> get objectives => {
    'page': 'Déchiffrer la page laissée près des cendres.',
    'play': 'Trouver le bon éclairage.',
    'cross': 'Traverser le bois.',
    'wheel': 'Ouvrir la roulotte de Michael.',
    'radio': 'Entendre une voix extérieure au camp.',
    'exit': 'Récupérer le casque des secours.',
    'bus': 'Rejoindre le car sur la route du matin.',
  };
}

// Path: stories.forest
class Translations$stories$forest$fr with StoryText {
  Translations$stories$forest$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'A Shadow in the Bluestock Forest'
  @override
  String get title => 'A Shadow in the Bluestock Forest';

  /// fr: 'Jason'
  @override
  String get who => 'Jason';

  /// fr: 'Première nuit'
  @override
  String get time => 'Première nuit';

  /// fr: 'Jason écoute un instant les arbres. « Ma mère balisait les sentiers. Quand elle rentrait en retard, on disait qu’elle prenait le chemin long. Il n’y a jamais eu de chemin long. » Dans son histoire, tu es Jason, le fils de la garde forestière de Bluestock. Un soir de crue, ta mère est partie relever la carte des sentiers et n’est jamais revenue. Depuis, une silhouette encapuchonnée rôde entre les arbres : l’Ombre. Au pied du sentier, ses chaussures t’attendent, bien rangées et sèches. De l’autre côté de la rivière, une voix qui ressemble à la sienne appelle le chien de votre enfance. Suis ses balises jusqu’à elle.'
  @override
  String get opening =>
      'Jason écoute un instant les arbres. « Ma mère balisait les sentiers. Quand elle rentrait en retard, on disait qu’elle prenait le chemin long. Il n’y a jamais eu de chemin long. »\n\nDans son histoire, tu es Jason, le fils de la garde forestière de Bluestock. Un soir de crue, ta mère est partie relever la carte des sentiers et n’est jamais revenue. Depuis, une silhouette encapuchonnée rôde entre les arbres : l’Ombre.\n\nAu pied du sentier, ses chaussures t’attendent, bien rangées et sèches. De l’autre côté de la rivière, une voix qui ressemble à la sienne appelle le chien de votre enfance. Suis ses balises jusqu’à elle.';

  /// fr: 'Au dernier bouleau, tu retrouves ta mère. Elle n’a pas vieilli. Tu veux toucher sa manche et ta main passe au travers. Depuis l’autre rive, un enfant qui porte tes chaussures crie « Maman ! » L’Ombre rabat son capuchon sur vous deux. Jason remet une bûche au feu. Le vent sent la vase. Quelqu’un a tracé sur le sac d’Adrian les trois balises du sentier, dans le bon ordre.'
  @override
  String get ending =>
      'Au dernier bouleau, tu retrouves ta mère. Elle n’a pas vieilli. Tu veux toucher sa manche et ta main passe au travers. Depuis l’autre rive, un enfant qui porte tes chaussures crie « Maman ! » L’Ombre rabat son capuchon sur vous deux.\n\nJason remet une bûche au feu. Le vent sent la vase. Quelqu’un a tracé sur le sac d’Adrian les trois balises du sentier, dans le bon ordre.';

  /// fr: 'La carte du chemin long'
  @override
  String get memento => 'La carte du chemin long';

  @override
  Map<String, RoomText> get rooms => {
    'trailhead': Translations$stories$forest$rooms$trailhead$fr.internal(_root),
    'cabin': Translations$stories$forest$rooms$cabin$fr.internal(_root),
    'ford': Translations$stories$forest$rooms$ford$fr.internal(_root),
    'grove': Translations$stories$forest$rooms$grove$fr.internal(_root),
    'lookout': Translations$stories$forest$rooms$lookout$fr.internal(_root),
    'hollowYew': Translations$stories$forest$rooms$hollowYew$fr.internal(_root),
    'quay': Translations$stories$forest$rooms$quay$fr.internal(_root),
    'windStation': Translations$stories$forest$rooms$windStation$fr.internal(_root),
    'nursery': Translations$stories$forest$rooms$nursery$fr.internal(_root),
    'refuge': Translations$stories$forest$rooms$refuge$fr.internal(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'sign': Translations$stories$forest$discoveries$sign$fr.internal(_root),
    'ribbon': Translations$stories$forest$discoveries$ribbon$fr.internal(_root),
    'boots': Translations$stories$forest$discoveries$boots$fr.internal(_root),
    'clapper': Translations$stories$forest$discoveries$clapper$fr.internal(_root),
    'fish': Translations$stories$forest$discoveries$fish$fr.internal(_root),
    'compass': Translations$stories$forest$discoveries$compass$fr.internal(_root),
    'ledger': Translations$stories$forest$discoveries$ledger$fr.internal(_root),
    'drawer': Translations$stories$forest$discoveries$drawer$fr.internal(_root),
    'keepsake': Translations$stories$forest$discoveries$keepsake$fr.internal(_root),
    'cross': Translations$stories$forest$discoveries$cross$fr.internal(_root),
    'whistle': Translations$stories$forest$discoveries$whistle$fr.internal(_root),
    'bark': Translations$stories$forest$discoveries$bark$fr.internal(_root),
    'call': Translations$stories$forest$discoveries$call$fr.internal(_root),
    'bearings': Translations$stories$forest$discoveries$bearings$fr.internal(_root),
    'threshold': Translations$stories$forest$discoveries$threshold$fr.internal(_root),
    'scope': Translations$stories$forest$discoveries$scope$fr.internal(_root),
    'tally': Translations$stories$forest$discoveries$tally$fr.internal(_root),
    'final': Translations$stories$forest$discoveries$final$fr.internal(_root),
    'lure': Translations$stories$forest$discoveries$lure$fr.internal(_root),
    'ferry': Translations$stories$forest$discoveries$ferry$fr.internal(_root),
    'passenger': Translations$stories$forest$discoveries$passenger$fr.internal(_root),
    'depth': Translations$stories$forest$discoveries$depth$fr.internal(_root),
    'vest': Translations$stories$forest$discoveries$vest$fr.internal(_root),
    'level': Translations$stories$forest$discoveries$level$fr.internal(_root),
    'wind': Translations$stories$forest$discoveries$wind$fr.internal(_root),
    'seed': Translations$stories$forest$discoveries$seed$fr.internal(_root),
    'seedling': Translations$stories$forest$discoveries$seedling$fr.internal(_root),
    'plant': Translations$stories$forest$discoveries$plant$fr.internal(_root),
    'restore': Translations$stories$forest$discoveries$restore$fr.internal(_root),
    'heights': Translations$stories$forest$discoveries$heights$fr.internal(_root),
    'strap': Translations$stories$forest$discoveries$strap$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': Translations$stories$forest$witnesses$final$fr.internal(_root),
    'ferry': Translations$stories$forest$witnesses$ferry$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'cross': Translations$stories$forest$puzzles$cross$fr.internal(_root),
    'bearings': Translations$stories$forest$puzzles$bearings$fr.internal(_root),
    'final': Translations$stories$forest$puzzles$final$fr.internal(_root),
    'ferry': Translations$stories$forest$puzzles$ferry$fr.internal(_root),
    'passenger': Translations$stories$forest$puzzles$passenger$fr.internal(_root),
    'level': Translations$stories$forest$puzzles$level$fr.internal(_root),
    'plant': Translations$stories$forest$puzzles$plant$fr.internal(_root),
  };
  @override
  Map<String, String> get items => {
    'redRibbon': 'Ruban rouge',
    'crackedCompass': 'Boussole fendue',
    'whistle': 'Sifflet',
    'carvedFloat': 'Flotteur gravé',
    'strappedCompass': 'Boussole sanglée',
    'bellClapper': 'Battant de cloche',
    'leatherStrap': 'Lanière de cuir',
    'strappedClapper': 'Battant lacé',
  };
  @override
  Map<String, String> get recipes => {
    'strappedCompass': 'Le ruban maintient le couvercle. Pour la première fois, l’aiguille cesse de trembler.',
    'strappedClapper': 'Tu passes la lanière dans l’anneau du battant et serres le nœud de ta mère. Le laiton heurte ta paume. Quelque part dans le bois, quelque chose tourne la tête.',
  };
  @override
  Map<String, String> get objectives => {
    'drawer': 'Orienter la carte au poste de garde.',
    'cross': 'Franchir le gué sur les pas de la garde.',
    'call': 'Dissiper la fausse voix.',
    'ferry': 'Retrouver le témoin de la crue.',
    'passenger': 'Rendre un nom au second enfant de la barque.',
    'level': 'Reconstituer la hauteur du lac.',
    'restore': 'Suivre le dernier relevé de ta mère.',
    'lure': 'Éloigner l’Ombre du sentier comme ta mère l’avait fait.',
    'final': 'Traverser la clairière de l’If.',
  };
}

// Path: stories.noir
class Translations$stories$noir$fr with StoryText {
  Translations$stories$noir$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Screams from the Past'
  @override
  String get title => 'Screams from the Past';

  /// fr: 'Freddy'
  @override
  String get who => 'Freddy';

  /// fr: 'Fin d’après-midi'
  @override
  String get time => 'Fin d’après-midi';

  /// fr: 'Freddy te tend son chapeau. Une goutte pend au bord, alors qu’il n’a pas plu au lac depuis des semaines. « Tiens. Il t’ira mieux qu’à moi. » Dans son histoire, tu deviens Freddy, détective dans une ville où il pleut sans arrêt. Rose, la photographe du quartier, a été tuée dans la ruelle des Ormes. Deux policiers gardent les lieux : un lieutenant pressé de partir, et l’officier Blanc, que tu connais depuis toujours. À toi de comprendre ce qui s’est passé. « Rose gardait toujours un ticket de tram dans sa poche. Même les jours où elle allait à pied. » Sous le bord du feutre, tu aperçois le billet qui colle au caniveau.'
  @override
  String get opening =>
      'Freddy te tend son chapeau. Une goutte pend au bord, alors qu’il n’a pas plu au lac depuis des semaines. « Tiens. Il t’ira mieux qu’à moi. »\n\nDans son histoire, tu deviens Freddy, détective dans une ville où il pleut sans arrêt. Rose, la photographe du quartier, a été tuée dans la ruelle des Ormes. Deux policiers gardent les lieux : un lieutenant pressé de partir, et l’officier Blanc, que tu connais depuis toujours. À toi de comprendre ce qui s’est passé.\n\n« Rose gardait toujours un ticket de tram dans sa poche. Même les jours où elle allait à pied. » Sous le bord du feutre, tu aperçois le billet qui colle au caniveau.';

  /// fr: 'Blanc remet son insigne. « Maintenant, regarde bien qui prend la photo. » Dans le viseur, tu te vois, étendu sous le parapluie. L’éclair du flash efface la rue. Au camp, Freddy reprend son chapeau. Un filet d’eau lui coule sur la joue. Adrian fait tourner entre ses doigts une bobine de fil rouge. « Tu as oublié le bruit que ça faisait », dit-il. Freddy cesse de sourire.'
  @override
  String get ending =>
      'Blanc remet son insigne. « Maintenant, regarde bien qui prend la photo. » Dans le viseur, tu te vois, étendu sous le parapluie. L’éclair du flash efface la rue.\n\nAu camp, Freddy reprend son chapeau. Un filet d’eau lui coule sur la joue. Adrian fait tourner entre ses doigts une bobine de fil rouge. « Tu as oublié le bruit que ça faisait », dit-il. Freddy cesse de sourire.';

  /// fr: 'La photo de Rose'
  @override
  String get memento => 'La photo de Rose';

  @override
  Map<String, RoomText> get rooms => {
    'alley': Translations$stories$noir$rooms$alley$fr.internal(_root),
    'office': Translations$stories$noir$rooms$office$fr.internal(_root),
    'kitchen': Translations$stories$noir$rooms$kitchen$fr.internal(_root),
    'bedroom': Translations$stories$noir$rooms$bedroom$fr.internal(_root),
    'landing': Translations$stories$noir$rooms$landing$fr.internal(_root),
    'bathroom': Translations$stories$noir$rooms$bathroom$fr.internal(_root),
    'depot': Translations$stories$noir$rooms$depot$fr.internal(_root),
    'darkroom': Translations$stories$noir$rooms$darkroom$fr.internal(_root),
    'junction': Translations$stories$noir$rooms$junction$fr.internal(_root),
    'studio': Translations$stories$noir$rooms$studio$fr.internal(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'blanc': Translations$stories$noir$discoveries$blanc$fr.internal(_root),
    'lieutenant': Translations$stories$noir$discoveries$lieutenant$fr.internal(_root),
    'ticket': Translations$stories$noir$discoveries$ticket$fr.internal(_root),
    'show': Translations$stories$noir$discoveries$show$fr.internal(_root),
    'alibi': Translations$stories$noir$discoveries$alibi$fr.internal(_root),
    'map': Translations$stories$noir$discoveries$map$fr.internal(_root),
    'phone': Translations$stories$noir$discoveries$phone$fr.internal(_root),
    'torch': Translations$stories$noir$discoveries$torch$fr.internal(_root),
    'clip': Translations$stories$noir$discoveries$clip$fr.internal(_root),
    'class': Translations$stories$noir$discoveries$class$fr.internal(_root),
    'umbrella': Translations$stories$noir$discoveries$umbrella$fr.internal(_root),
    'cell': Translations$stories$noir$discoveries$cell$fr.internal(_root),
    'key': Translations$stories$noir$discoveries$key$fr.internal(_root),
    'letter': Translations$stories$noir$discoveries$letter$fr.internal(_root),
    'crockery': Translations$stories$noir$discoveries$crockery$fr.internal(_root),
    'door': Translations$stories$noir$discoveries$door$fr.internal(_root),
    'uv': Translations$stories$noir$discoveries$uv$fr.internal(_root),
    'shutters': Translations$stories$noir$discoveries$shutters$fr.internal(_root),
    'foot': Translations$stories$noir$discoveries$foot$fr.internal(_root),
    'keepsake': Translations$stories$noir$discoveries$keepsake$fr.internal(_root),
    'breaker': Translations$stories$noir$discoveries$breaker$fr.internal(_root),
    'negatives': Translations$stories$noir$discoveries$negatives$fr.internal(_root),
    'latch': Translations$stories$noir$discoveries$latch$fr.internal(_root),
    'threshold': Translations$stories$noir$discoveries$threshold$fr.internal(_root),
    'frames': Translations$stories$noir$discoveries$frames$fr.internal(_root),
    'badge': Translations$stories$noir$discoveries$badge$fr.internal(_root),
    'mirror': Translations$stories$noir$discoveries$mirror$fr.internal(_root),
    'rose': Translations$stories$noir$discoveries$rose$fr.internal(_root),
    'clock': Translations$stories$noir$discoveries$clock$fr.internal(_root),
    'spool': Translations$stories$noir$discoveries$spool$fr.internal(_root),
    'jar': Translations$stories$noir$discoveries$jar$fr.internal(_root),
    'bath': Translations$stories$noir$discoveries$bath$fr.internal(_root),
    'caption': Translations$stories$noir$discoveries$caption$fr.internal(_root),
    'signals': Translations$stories$noir$discoveries$signals$fr.internal(_root),
    'dispatch': Translations$stories$noir$discoveries$dispatch$fr.internal(_root),
    'camera': Translations$stories$noir$discoveries$camera$fr.internal(_root),
    'restore': Translations$stories$noir$discoveries$restore$fr.internal(_root),
    'chair': Translations$stories$noir$discoveries$chair$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'blanc': Translations$stories$noir$witnesses$blanc$fr.internal(_root),
    'lieutenant': Translations$stories$noir$witnesses$lieutenant$fr.internal(_root),
    'rose': Translations$stories$noir$witnesses$rose$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'show': Translations$stories$noir$puzzles$show$fr.internal(_root),
    'alibi': Translations$stories$noir$puzzles$alibi$fr.internal(_root),
    'phone': Translations$stories$noir$puzzles$phone$fr.internal(_root),
    'rose': Translations$stories$noir$puzzles$rose$fr.internal(_root),
    'bath': Translations$stories$noir$puzzles$bath$fr.internal(_root),
    'dispatch': Translations$stories$noir$puzzles$dispatch$fr.internal(_root),
    'restore': Translations$stories$noir$puzzles$restore$fr.internal(_root),
  };
  @override
  Map<String, String> get items => {
    'emptyTorch': 'Torche vide',
    'redPaperClip': 'Trombone rouge',
    'battery': 'Pile',
    'bedroomKey': 'Clé de la chambre',
    'uvLamp': 'Lampe UV',
    'blancBadge': 'Insigne de Blanc',
    'contactPlate': 'Plaque de contact',
    'litTorch': 'Torche allumée',
    'holedClassPhoto': 'Photo de classe trouée',
    'cutOutFace': 'Visage découpé',
    'wholeClassPhoto': 'Photo de classe entière',
  };
  @override
  Map<String, String> get recipes => {
    'litTorch': 'La lumière tient. Le faisceau découpe un rond net sur le mur.',
    'wholeClassPhoto': 'Le petit visage retrouve sa place, tout à droite. Six enfants, maintenant. Le sixième a la raie sur le côté et regarde ailleurs, comme le garçon du tram.',
  };
  @override
  Map<String, String> get objectives => {
    'phone': 'Identifier le bon arrêt de tram pour le lieutenant.',
    'door': 'Ouvrir la chambre de Rose.',
    'foot': 'Lire la piste que le jour efface.',
    'breaker': 'Rétablir le courant sur le palier.',
    'badge': 'Identifier le propriétaire de l’uniforme.',
    'threshold': 'Rejoindre le dépôt, la veille du drame.',
    'bath': 'Développer la plaque de Rose.',
    'dispatch': 'Rétablir le dernier arrêt.',
    'camera': 'Cadrer le garçon dans la chambre photographique.',
    'restore': 'Ramener le garçon dans la photographie.',
    'alibi': 'Mettre en défaut la version de Blanc.',
    'show': 'Confronter Blanc avec les preuves.',
  };
}

// Path: stories.radio
class Translations$stories$radio$fr with StoryText {
  Translations$stories$radio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'The Voice on Channel Six'
  @override
  String get title => 'The Voice on Channel Six';

  /// fr: 'Adrian'
  @override
  String get who => 'Adrian';

  /// fr: 'Dernières braises'
  @override
  String get time => 'Dernières braises';

  /// fr: 'Adrian ne regarde personne quand il commence. « Parmi vous, qui sait à quoi ressemble sa propre voix quand il dort ? » Un grésillement parcourt les braises. Cette fois, personne ne te prête son rôle. Dans l’histoire d’Adrian, tu assures la dernière veille de Radio Bluestock, la station du lac. On ferme l’antenne à minuit, mais l’horloge affiche minuit moins une depuis presque une heure. Sur la voie de retour, un garçon demande à raconter une dernière histoire. Sa voix a ta respiration. Trouve qui est ce garçon, et pourquoi personne ne l’a jamais laissé parler.'
  @override
  String get opening =>
      'Adrian ne regarde personne quand il commence. « Parmi vous, qui sait à quoi ressemble sa propre voix quand il dort ? » Un grésillement parcourt les braises.\n\nCette fois, personne ne te prête son rôle. Dans l’histoire d’Adrian, tu assures la dernière veille de Radio Bluestock, la station du lac. On ferme l’antenne à minuit, mais l’horloge affiche minuit moins une depuis presque une heure. Sur la voie de retour, un garçon demande à raconter une dernière histoire. Sa voix a ta respiration.\n\nTrouve qui est ce garçon, et pourquoi personne ne l’a jamais laissé parler.';

  /// fr: 'L’enfant répond depuis le casque posé sur la table. « Merci de m’avoir prêté ta place. » Ta voix continue d’annoncer la météo à l’heure exacte où le lac monte au-dessus des vitres. Adrian se tait. Le feu s’éteint. Quand une branche éclate et que la lumière revient, quatre corps sont allongés sur la mousse. Adrian reste debout, le doigt sur le bouton d’émission. « C’est moi qui les ai fait taire. Je voulais qu’au moins une fois on m’écoute jusqu’au bout. » Il relâche le bouton. De la radio, sa voix continue et demande qui racontera la sixième histoire.'
  @override
  String get ending =>
      'L’enfant répond depuis le casque posé sur la table. « Merci de m’avoir prêté ta place. » Ta voix continue d’annoncer la météo à l’heure exacte où le lac monte au-dessus des vitres.\n\nAdrian se tait. Le feu s’éteint. Quand une branche éclate et que la lumière revient, quatre corps sont allongés sur la mousse. Adrian reste debout, le doigt sur le bouton d’émission. « C’est moi qui les ai fait taire. Je voulais qu’au moins une fois on m’écoute jusqu’au bout. » Il relâche le bouton. De la radio, sa voix continue et demande qui racontera la sixième histoire.';

  /// fr: 'La bande des prénoms'
  @override
  String get memento => 'La bande des prénoms';

  @override
  Map<String, RoomText> get rooms => {
    'pier': Translations$stories$radio$rooms$pier$fr.internal(_root),
    'booth': Translations$stories$radio$rooms$booth$fr.internal(_root),
    'archives': Translations$stories$radio$rooms$archives$fr.internal(_root),
    'transmitters': Translations$stories$radio$rooms$transmitters$fr.internal(_root),
    'studio': Translations$stories$radio$rooms$studio$fr.internal(_root),
    'mast': Translations$stories$radio$rooms$mast$fr.internal(_root),
    'cuttingRoom': Translations$stories$radio$rooms$cuttingRoom$fr.internal(_root),
    'switchboard': Translations$stories$radio$rooms$switchboard$fr.internal(_root),
    'hydrophone': Translations$stories$radio$rooms$hydrophone$fr.internal(_root),
    'messages': Translations$stories$radio$rooms$messages$fr.internal(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'plate': Translations$stories$radio$discoveries$plate$fr.internal(_root),
    'spool': Translations$stories$radio$discoveries$spool$fr.internal(_root),
    'buoy': Translations$stories$radio$discoveries$buoy$fr.internal(_root),
    'window': Translations$stories$radio$discoveries$window$fr.internal(_root),
    'tape': Translations$stories$radio$discoveries$tape$fr.internal(_root),
    'headset': Translations$stories$radio$discoveries$headset$fr.internal(_root),
    'switch': Translations$stories$radio$discoveries$switch$fr.internal(_root),
    'deck': Translations$stories$radio$discoveries$deck$fr.internal(_root),
    'catalog': Translations$stories$radio$discoveries$catalog$fr.internal(_root),
    'cabinet': Translations$stories$radio$discoveries$cabinet$fr.internal(_root),
    'voices': Translations$stories$radio$discoveries$voices$fr.internal(_root),
    'threshold': Translations$stories$radio$discoveries$threshold$fr.internal(_root),
    'manual': Translations$stories$radio$discoveries$manual$fr.internal(_root),
    'tune': Translations$stories$radio$discoveries$tune$fr.internal(_root),
    'weather': Translations$stories$radio$discoveries$weather$fr.internal(_root),
    'mic': Translations$stories$radio$discoveries$mic$fr.internal(_root),
    'chair': Translations$stories$radio$discoveries$chair$fr.internal(_root),
    'final': Translations$stories$radio$discoveries$final$fr.internal(_root),
    'engineer': Translations$stories$radio$discoveries$engineer$fr.internal(_root),
    'curfew': Translations$stories$radio$discoveries$curfew$fr.internal(_root),
    'wax': Translations$stories$radio$discoveries$wax$fr.internal(_root),
    'calls': Translations$stories$radio$discoveries$calls$fr.internal(_root),
    'jack': Translations$stories$radio$discoveries$jack$fr.internal(_root),
    'patch': Translations$stories$radio$discoveries$patch$fr.internal(_root),
    'pulse': Translations$stories$radio$discoveries$pulse$fr.internal(_root),
    'pulsecode': Translations$stories$radio$discoveries$pulsecode$fr.internal(_root),
    'envelope': Translations$stories$radio$discoveries$envelope$fr.internal(_root),
    'letters': Translations$stories$radio$discoveries$letters$fr.internal(_root),
    'restore': Translations$stories$radio$discoveries$restore$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'engineer': Translations$stories$radio$witnesses$engineer$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'switch': Translations$stories$radio$puzzles$switch$fr.internal(_root),
    'cabinet': Translations$stories$radio$puzzles$cabinet$fr.internal(_root),
    'tune': Translations$stories$radio$puzzles$tune$fr.internal(_root),
    'final': Translations$stories$radio$puzzles$final$fr.internal(_root),
    'engineer': Translations$stories$radio$puzzles$engineer$fr.internal(_root),
    'curfew': Translations$stories$radio$puzzles$curfew$fr.internal(_root),
    'patch': Translations$stories$radio$puzzles$patch$fr.internal(_root),
    'pulsecode': Translations$stories$radio$puzzles$pulsecode$fr.internal(_root),
    'restore': Translations$stories$radio$puzzles$restore$fr.internal(_root),
  };
  @override
  Map<String, String> get items => {
    'emptyReel': 'Bobine vide',
    'lakeTape': 'Bande du lac',
    'waxDisc': 'Disque de cire',
    'lakeReel': 'Bobine du lac',
    'shortCord': 'Cordon court',
    'plugAdapter': 'Adaptateur de prise',
    'patchCord': 'Cordon de renvoi',
    'mendedHeadset': 'Casque raccommodé',
    'switchboardPlug': 'Fiche de standard',
    'watchHeadset': 'Casque de veille',
  };
  @override
  Map<String, String> get recipes => {
    'lakeReel': 'Le trait de crayon passe entre les joues de la bobine. La voix peut être écoutée sur un magnétophone.',
    'patchCord': 'L’adaptateur s’emboîte sur une des fiches. Tu as maintenant une petite prise à un bout du cordon, une grosse à l’autre.',
    'watchHeadset': 'Tu dénudes le cordon et serres la fiche dessus. Dans les coussinets, un souffle arrive déjà, comme une respiration retenue.',
  };
  @override
  Map<String, String> get objectives => {
    'switch': 'Effectuer le tour d’appel de fermeture.',
    'deck': 'Reconstituer la bande du lac.',
    'tune': 'Accorder les trois molettes de veille.',
    'engineer': 'Comprendre d’où vient la sixième voix.',
    'curfew': 'Comprendre pourquoi Adrian n’a jamais parlé à l’antenne.',
    'patch': 'Rétablir la liaison avec le lac.',
    'pulsecode': 'Mesurer les silences de la bande.',
    'restore': 'Retrouver le destinataire de la première émission.',
    'final': 'Passer la station sur le canal de nuit.',
  };
}

// Path: stories.stage
class Translations$stories$stage$fr with StoryText {
  Translations$stories$stage$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'The Mask of Darkness'
  @override
  String get title => 'The Mask of Darkness';

  /// fr: 'Billy'
  @override
  String get who => 'Billy';

  /// fr: 'Crépuscule'
  @override
  String get time => 'Crépuscule';

  /// fr: 'Billy ôte une écharde du banc. « À douze ans, je savais pleurer sur commande. Un soir, quelqu’un a applaudi avant que je commence. » Il frappe deux fois dans ses mains. Le bruit du lac devient un froissement de programmes. Dans son histoire, tu es Billy, doublure du rôle de la Lune dans un vieux théâtre. Lise, qui jouait la Lune, a disparu un soir de première, juste avant son entrée. Depuis, on raconte qu’un spectateur masqué vole le rôle des comédiens qu’il a choisis. Ce soir, la salle est vide, et il salue déjà depuis le dernier rang. Découvre ce qui est arrivé à Lise avant que le Masque ne prenne ta place.'
  @override
  String get opening =>
      'Billy ôte une écharde du banc. « À douze ans, je savais pleurer sur commande. Un soir, quelqu’un a applaudi avant que je commence. » Il frappe deux fois dans ses mains. Le bruit du lac devient un froissement de programmes.\n\nDans son histoire, tu es Billy, doublure du rôle de la Lune dans un vieux théâtre. Lise, qui jouait la Lune, a disparu un soir de première, juste avant son entrée. Depuis, on raconte qu’un spectateur masqué vole le rôle des comédiens qu’il a choisis. Ce soir, la salle est vide, et il salue déjà depuis le dernier rang.\n\nDécouvre ce qui est arrivé à Lise avant que le Masque ne prenne ta place.';

  /// fr: 'Le masque te fait une révérence. De l’autre côté du rideau, une salle comble se lève. Tu veux descendre saluer. Tes souliers sont peints sur le plancher. Quand le rideau tombe, le peintre efface ta silhouette. Billy reste debout au bord du feu. « Vous étiez où, vous, quand j’ai cassé ma jambe ? » Freddy se souvient du plâtre. Adrian se souvient du nombre de marches. Billy ne le lui avait jamais dit.'
  @override
  String get ending =>
      'Le masque te fait une révérence. De l’autre côté du rideau, une salle comble se lève. Tu veux descendre saluer. Tes souliers sont peints sur le plancher. Quand le rideau tombe, le peintre efface ta silhouette.\n\nBilly reste debout au bord du feu. « Vous étiez où, vous, quand j’ai cassé ma jambe ? » Freddy se souvient du plâtre. Adrian se souvient du nombre de marches. Billy ne le lui avait jamais dit.';

  /// fr: 'La fleur de papier'
  @override
  String get memento => 'La fleur de papier';

  @override
  Map<String, RoomText> get rooms => {
    'foyer': Translations$stories$stage$rooms$foyer$fr.internal(_root),
    'dressingRoom': Translations$stories$stage$rooms$dressingRoom$fr.internal(_root),
    'stage': Translations$stories$stage$rooms$stage$fr.internal(_root),
    'flyLoft': Translations$stories$stage$rooms$flyLoft$fr.internal(_root),
    'pit': Translations$stories$stage$rooms$pit$fr.internal(_root),
    'curtainCall': Translations$stories$stage$rooms$curtainCall$fr.internal(_root),
    'modelShop': Translations$stories$stage$rooms$modelShop$fr.internal(_root),
    'seamstress': Translations$stories$stage$rooms$seamstress$fr.internal(_root),
    'soundBooth': Translations$stories$stage$rooms$soundBooth$fr.internal(_root),
    'rehearsal': Translations$stories$stage$rooms$rehearsal$fr.internal(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'bill': Translations$stories$stage$discoveries$bill$fr.internal(_root),
    'bouquet': Translations$stories$stage$discoveries$bouquet$fr.internal(_root),
    'stub': Translations$stories$stage$discoveries$stub$fr.internal(_root),
    'cloak': Translations$stories$stage$discoveries$cloak$fr.internal(_root),
    'voice': Translations$stories$stage$discoveries$voice$fr.internal(_root),
    'testimony': Translations$stories$stage$discoveries$testimony$fr.internal(_root),
    'bell': Translations$stories$stage$discoveries$bell$fr.internal(_root),
    'moon': Translations$stories$stage$discoveries$moon$fr.internal(_root),
    'chalk': Translations$stories$stage$discoveries$chalk$fr.internal(_root),
    'hem': Translations$stories$stage$discoveries$hem$fr.internal(_root),
    'mirror': Translations$stories$stage$discoveries$mirror$fr.internal(_root),
    'lift': Translations$stories$stage$discoveries$lift$fr.internal(_root),
    'marks': Translations$stories$stage$discoveries$marks$fr.internal(_root),
    'score': Translations$stories$stage$discoveries$score$fr.internal(_root),
    'threshold': Translations$stories$stage$discoveries$threshold$fr.internal(_root),
    'diagram': Translations$stories$stage$discoveries$diagram$fr.internal(_root),
    'practice': Translations$stories$stage$discoveries$practice$fr.internal(_root),
    'reed': Translations$stories$stage$discoveries$reed$fr.internal(_root),
    'piano': Translations$stories$stage$discoveries$piano$fr.internal(_root),
    'lise': Translations$stories$stage$discoveries$lise$fr.internal(_root),
    'bench': Translations$stories$stage$discoveries$bench$fr.internal(_root),
    'final': Translations$stories$stage$discoveries$final$fr.internal(_root),
    'tribute': Translations$stories$stage$discoveries$tribute$fr.internal(_root),
    'model': Translations$stories$stage$discoveries$model$fr.internal(_root),
    'cast': Translations$stories$stage$discoveries$cast$fr.internal(_root),
    'audience': Translations$stories$stage$discoveries$audience$fr.internal(_root),
    'seam': Translations$stories$stage$discoveries$seam$fr.internal(_root),
    'lining': Translations$stories$stage$discoveries$lining$fr.internal(_root),
    'coat': Translations$stories$stage$discoveries$coat$fr.internal(_root),
    'foley': Translations$stories$stage$discoveries$foley$fr.internal(_root),
    'cue': Translations$stories$stage$discoveries$cue$fr.internal(_root),
    'steps': Translations$stories$stage$discoveries$steps$fr.internal(_root),
    'restore': Translations$stories$stage$discoveries$restore$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'voice': Translations$stories$stage$witnesses$voice$fr.internal(_root),
    'final': Translations$stories$stage$witnesses$final$fr.internal(_root),
    'seam': Translations$stories$stage$witnesses$seam$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'bell': Translations$stories$stage$puzzles$bell$fr.internal(_root),
    'score': Translations$stories$stage$puzzles$score$fr.internal(_root),
    'practice': Translations$stories$stage$puzzles$practice$fr.internal(_root),
    'final': Translations$stories$stage$puzzles$final$fr.internal(_root),
    'model': Translations$stories$stage$puzzles$model$fr.internal(_root),
    'seam': Translations$stories$stage$puzzles$seam$fr.internal(_root),
    'testimony': Translations$stories$stage$puzzles$testimony$fr.internal(_root),
    'coat': Translations$stories$stage$puzzles$coat$fr.internal(_root),
    'cue': Translations$stories$stage$puzzles$cue$fr.internal(_root),
    'restore': Translations$stories$stage$puzzles$restore$fr.internal(_root),
  };
  @override
  Map<String, String> get items => {
    'sunHalfTicket': 'Demi-billet soleil',
    'moonHalfTicket': 'Demi-billet lune',
    'stageWhite': 'Blanc de scène',
    'mute': 'Sourdine',
    'rehearsalCoat': 'Manteau de répétition',
    'wholeTicket': 'Billet entier',
    'posterMagnet': 'Aimant d’affiche',
    'bootLace': 'Lacet de bottine',
    'magnetOnLace': 'Aimant au lacet',
    'bouquetWithoutCard': 'Bouquet sans carte',
    'bouquetCard': 'Carte du bouquet',
    'liseBouquet': 'Bouquet de Lise',
  };
  @override
  Map<String, String> get recipes => {
    'wholeTicket': 'Les fibres déchirées coïncident. Le nom de la régisseuse traverse la jointure.',
    'magnetOnLace': 'Tu noues le lacet dans l’anneau de l’aimant. Il descend au bout du cordon sans se mettre de travers.',
    'liseBouquet': 'Tu glisses la carte sous le ruban. « Pour Lise, qui n’a jamais eu son salut. » Cinq signatures de la troupe, et une sixième, effacée à la gomme.',
  };
  @override
  Map<String, String> get objectives => {
    'bell': 'Annoncer les trois entrées du spectacle.',
    'lift': 'Atteindre les cintres avec le billet de la doublure.',
    'practice': 'Faire le noir sur scène.',
    'piano': 'Faire taire les applaudissements.',
    'model': 'Trouver la porte cachée dans la maquette.',
    'coat': 'Retrouver les doublures du manteau.',
    'testimony': 'Confronter la guichetière à la déposition de la couturière.',
    'cue': 'Rejouer les bruits de la disparition.',
    'restore': 'Rendre son entrée à Lise.',
    'tribute': 'Offrir à Lise le salut qu’on lui a volé.',
    'final': 'Donner sa lumière au Masque.',
  };
}

// Path: stories.circus.rooms.boxOffice
class Translations$stories$circus$rooms$boxOffice$fr with RoomText {
  Translations$stories$circus$rooms$boxOffice$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Guichet des roulottes'
  @override
  String get name => 'Guichet des roulottes';

  /// fr: 'Des ampoules bleues bordent la caisse. Dans le guichet, une marionnette remue les lèvres en même temps que toi.'
  @override
  String get description => 'Des ampoules bleues bordent la caisse. Dans le guichet, une marionnette remue les lèvres en même temps que toi.';
}

// Path: stories.circus.rooms.caravan
class Translations$stories$circus$rooms$caravan$fr with RoomText {
  Translations$stories$circus$rooms$caravan$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Roulotte du clown'
  @override
  String get name => 'Roulotte du clown';

  /// fr: 'Des sourires peints sèchent sur la glace. Dans sa loge, le clown se maquillait toujours de dos.'
  @override
  String get description => 'Des sourires peints sèchent sur la glace. Dans sa loge, le clown se maquillait toujours de dos.';
}

// Path: stories.circus.rooms.ring
class Translations$stories$circus$rooms$ring$fr with RoomText {
  Translations$stories$circus$rooms$ring$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Piste aux trois tabourets'
  @override
  String get name => 'Piste aux trois tabourets';

  /// fr: 'La sciure tourne lentement avec la piste. Un pendule dessine des ronds au-dessus de trois tabourets.'
  @override
  String get description => 'La sciure tourne lentement avec la piste. Un pendule dessine des ronds au-dessus de trois tabourets.';
}

// Path: stories.circus.rooms.workshop
class Translations$stories$circus$rooms$workshop$fr with RoomText {
  Translations$stories$circus$rooms$workshop$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Atelier des automates'
  @override
  String get name => 'Atelier des automates';

  /// fr: 'Une boîte à musique tourne sur un établi. Son cylindre s’arrête chaque fois que tu expires.'
  @override
  String get description => 'Une boîte à musique tourne sur un établi. Son cylindre s’arrête chaque fois que tu expires.';
}

// Path: stories.circus.rooms.mirrors
class Translations$stories$circus$rooms$mirrors$fr with RoomText {
  Translations$stories$circus$rooms$mirrors$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Galerie des glaces'
  @override
  String get name => 'Galerie des glaces';

  /// fr: 'Des cadres vides réfléchissent les pas. Le seul miroir véritable renvoie les mouvements en sens inverse.'
  @override
  String get description => 'Des cadres vides réfléchissent les pas. Le seul miroir véritable renvoie les mouvements en sens inverse.';
}

// Path: stories.circus.rooms.lastLaugh
class Translations$stories$circus$rooms$lastLaugh$fr with RoomText {
  Translations$stories$circus$rooms$lastLaugh$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cercle du dernier rire'
  @override
  String get name => 'Cercle du dernier rire';

  /// fr: 'Le clown salue successivement trois chaises vides. Elles lui répondent en grinçant.'
  @override
  String get description => 'Le clown salue successivement trois chaises vides. Elles lui répondent en grinçant.';
}

// Path: stories.circus.rooms.photoTent
class Translations$stories$circus$rooms$photoTent$fr with RoomText {
  Translations$stories$circus$rooms$photoTent$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tente du photographe'
  @override
  String get name => 'Tente du photographe';

  /// fr: 'Le photographe porte en permanence une boîte vide autour du cou. Sur son tabouret, une veste de clown attend son propriétaire.'
  @override
  String get description => 'Le photographe porte en permanence une boîte vide autour du cou. Sur son tabouret, une veste de clown attend son propriétaire.';
}

// Path: stories.circus.rooms.organ
class Translations$stories$circus$rooms$organ$fr with RoomText {
  Translations$stories$circus$rooms$organ$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Orgue de parade'
  @override
  String get name => 'Orgue de parade';

  /// fr: 'Les tuyaux de cuivre renvoient le reflet des guirlandes éteintes. Dans le soufflet, un chat a laissé des traces de pattes.'
  @override
  String get description => 'Les tuyaux de cuivre renvoient le reflet des guirlandes éteintes. Dans le soufflet, un chat a laissé des traces de pattes.';
}

// Path: stories.circus.rooms.tailor
class Translations$stories$circus$rooms$tailor$fr with RoomText {
  Translations$stories$circus$rooms$tailor$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Échoppe du tailleur'
  @override
  String get name => 'Échoppe du tailleur';

  /// fr: 'Trois coupons pendent à la fenêtre. Un carré de doublure bleue sert de nappe à deux minuscules assiettes ébréchées.'
  @override
  String get description => 'Trois coupons pendent à la fenêtre. Un carré de doublure bleue sert de nappe à deux minuscules assiettes ébréchées.';
}

// Path: stories.circus.rooms.railway
class Translations$stories$circus$rooms$railway$fr with RoomText {
  Translations$stories$circus$rooms$railway$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Petit train du terminus'
  @override
  String get name => 'Petit train du terminus';

  /// fr: 'Chaque wagon transporte le décor d’un numéro. Le dernier est resté ouvert, comme si son occupant devait revenir à la hâte.'
  @override
  String get description => 'Chaque wagon transporte le décor d’un numéro. Le dernier est resté ouvert, comme si son occupant devait revenir à la hâte.';
}

// Path: stories.circus.discoveries.poster
class Translations$stories$circus$discoveries$poster$fr with DiscoveryText {
  Translations$stories$circus$discoveries$poster$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le programme délavé'
  @override
  String get name => 'Le programme délavé';

  /// fr: 'Le prix des places est indiqué par des figures. Une étoile vaut trois sous, une lune deux, un soleil cinq. L’entrée des artistes coûte exactement deux lunes et une étoile.'
  @override
  String get text => 'Le prix des places est indiqué par des figures. Une étoile vaut trois sous, une lune deux, un soleil cinq. L’entrée des artistes coûte exactement deux lunes et une étoile.';
}

// Path: stories.circus.discoveries.coin
class Translations$stories$circus$discoveries$coin$fr with DiscoveryText {
  Translations$stories$circus$discoveries$coin$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La monnaie trouée'
  @override
  String get name => 'La monnaie trouée';

  /// fr: 'Un vieux sou percé était caché sous la caisse. Les enfants y passaient un fil pour le faire danser.'
  @override
  String get text => 'Un vieux sou percé était caché sous la caisse. Les enfants y passaient un fil pour le faire danser.';
}

// Path: stories.circus.discoveries.till
class Translations$stories$circus$discoveries$till$fr with DiscoveryText {
  Translations$stories$circus$discoveries$till$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La caisse des artistes'
  @override
  String get name => 'La caisse des artistes';

  /// fr: 'Un ressort libère la porte de la piste. La marionnette murmure « Reste après la dernière ».'
  @override
  String get text => 'Un ressort libère la porte de la piste. La marionnette murmure « Reste après la dernière ».';

  /// fr: 'Additionne les places dessinées sur le programme.'
  @override
  String? get hint => 'Additionne les places dessinées sur le programme.';
}

// Path: stories.circus.discoveries.puppet
class Translations$stories$circus$discoveries$puppet$fr with DiscoveryText {
  Translations$stories$circus$discoveries$puppet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La marionnette du guichet'
  @override
  String get name => 'La marionnette du guichet';

  /// fr: 'Quand tu te tais, la marionnette continue de remuer les lèvres. Tu tends l’oreille. C’est la voix d’un garçon qui répète « À moi, à moi » sans que personne lui donne la parole.'
  @override
  String get text => 'Quand tu te tais, la marionnette continue de remuer les lèvres. Tu tends l’oreille. C’est la voix d’un garçon qui répète « À moi, à moi » sans que personne lui donne la parole.';
}

// Path: stories.circus.discoveries.thread
class Translations$stories$circus$discoveries$thread$fr with DiscoveryText {
  Translations$stories$circus$discoveries$thread$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le fil de marionnette'
  @override
  String get name => 'Le fil de marionnette';

  /// fr: 'Une longueur de fil bleu s’est dévidée sur le tapis. Elle est lestée à un seul bout.'
  @override
  String get text => 'Une longueur de fil bleu s’est dévidée sur le tapis. Elle est lestée à un seul bout.';
}

// Path: stories.circus.discoveries.diary
class Translations$stories$circus$discoveries$diary$fr with DiscoveryText {
  Translations$stories$circus$discoveries$diary$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le dos du miroir'
  @override
  String get name => 'Le dos du miroir';

  /// fr: '« Qu’on me laisse une photo où je fais la tête. Une seule. » Sur chaque cliché, le sourire de l’artiste a été ajouté au pinceau. Derrière les clichés, tu décroches un manchon de carton noir. Une fente le traverse juste au-dessus du fond.'
  @override
  String get text =>
      '« Qu’on me laisse une photo où je fais la tête. Une seule. » Sur chaque cliché, le sourire de l’artiste a été ajouté au pinceau. Derrière les clichés, tu décroches un manchon de carton noir. Une fente le traverse juste au-dessus du fond.';
}

// Path: stories.circus.discoveries.photo
class Translations$stories$circus$discoveries$photo$fr with DiscoveryText {
  Translations$stories$circus$discoveries$photo$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La boîte au sol'
  @override
  String get name => 'La boîte au sol';

  /// fr: 'Le sou pendu à ton fil tombe dans la fente. Le double fond libère un portrait intact. Le clown y lit le journal en fronçant les sourcils.'
  @override
  String get text => 'Le sou pendu à ton fil tombe dans la fente. Le double fond libère un portrait intact. Le clown y lit le journal en fronçant les sourcils.';

  /// fr: 'La fente est juste assez large pour ton sou.'
  @override
  String? get hint => 'La fente est juste assez large pour ton sou.';
}

// Path: stories.circus.discoveries.palette
class Translations$stories$circus$discoveries$palette$fr with DiscoveryText {
  Translations$stories$circus$discoveries$palette$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les boîtes de fard'
  @override
  String get name => 'Les boîtes de fard';

  /// fr: 'Les couvercles nomment les trois maquillages. Lune porte une larme, Soleil une couronne et Pluie une spirale.'
  @override
  String get text => 'Les couvercles nomment les trois maquillages. Lune porte une larme, Soleil une couronne et Pluie une spirale.';
}

// Path: stories.circus.discoveries.frame
class Translations$stories$circus$discoveries$frame$fr with DiscoveryText {
  Translations$stories$circus$discoveries$frame$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cadre doré'
  @override
  String get name => 'Le cadre doré';

  /// fr: 'Un petit cadre doré, vide, accroché près de la glace. Au dos, Émile a écrit : « Pour la bonne. » Tu le décroches.'
  @override
  String get text => 'Un petit cadre doré, vide, accroché près de la glace. Au dos, Émile a écrit : « Pour la bonne. » Tu le décroches.';
}

// Path: stories.circus.discoveries.pendulum
class Translations$stories$circus$discoveries$pendulum$fr with DiscoveryText {
  Translations$stories$circus$discoveries$pendulum$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le petit balancier'
  @override
  String get name => 'Le petit balancier';

  /// fr: 'Le sou suspendu redresse le balancier du carrousel. Les tabourets se mettent à tourner.'
  @override
  String get text => 'Le sou suspendu redresse le balancier du carrousel. Les tabourets se mettent à tourner.';

  /// fr: 'Le vieux sou a un trou du diamètre du fil de la roulotte.'
  @override
  String? get hint => 'Le vieux sou a un trou du diamètre du fil de la roulotte.';
}

// Path: stories.circus.discoveries.stools
class Translations$stories$circus$discoveries$stools$fr with DiscoveryText {
  Translations$stories$circus$discoveries$stools$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le refrain des places'
  @override
  String get name => 'Le refrain des places';

  /// fr: 'Le tambour peint trois places de gauche à droite. « À la couronne la première révérence, à la spirale la deuxième, à la larme la dernière. »'
  @override
  String get text => 'Le tambour peint trois places de gauche à droite. « À la couronne la première révérence, à la spirale la deuxième, à la larme la dernière. »';
}

// Path: stories.circus.discoveries.rehearse
class Translations$stories$circus$discoveries$rehearse$fr with DiscoveryText {
  Translations$stories$circus$discoveries$rehearse$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Répétition du carrousel'
  @override
  String get name => 'Répétition du carrousel';

  /// fr: 'Les trois interprètes sont en place. Une trappe s’ouvre sur l’atelier des automates.'
  @override
  String get text => 'Les trois interprètes sont en place. Une trappe s’ouvre sur l’atelier des automates.';

  /// fr: 'Rapproche le refrain du tambour et les noms sur les boîtes de fard.'
  @override
  String? get hint => 'Rapproche le refrain du tambour et les noms sur les boîtes de fard.';
}

// Path: stories.circus.discoveries.umbrella
class Translations$stories$circus$discoveries$umbrella$fr with DiscoveryText {
  Translations$stories$circus$discoveries$umbrella$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Contre la caisse aux accessoires'
  @override
  String get name => 'Contre la caisse aux accessoires';

  /// fr: 'Un parapluie jaune, à la taille d’un enfant, est replié contre la caisse. Ce n’est pas un accessoire de clown. Le manche est poli à force d’avoir été serré.'
  @override
  String get text => 'Un parapluie jaune, à la taille d’un enfant, est replié contre la caisse. Ce n’est pas un accessoire de clown. Le manche est poli à force d’avoir été serré.';
}

// Path: stories.circus.discoveries.strip
class Translations$stories$circus$discoveries$strip$fr with DiscoveryText {
  Translations$stories$circus$discoveries$strip$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le ruban perforé'
  @override
  String get name => 'Le ruban perforé';

  /// fr: 'Sous la manivelle, quatre trous sont marqués d’un dessin. Une larme, une larme, une spirale, une couronne. Le carton se lit depuis l’encoche à gauche.'
  @override
  String get text => 'Sous la manivelle, quatre trous sont marqués d’un dessin. Une larme, une larme, une spirale, une couronne. Le carton se lit depuis l’encoche à gauche.';
}

// Path: stories.circus.discoveries.box
class Translations$stories$circus$discoveries$box$fr with DiscoveryText {
  Translations$stories$circus$discoveries$box$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Remonter la boîte'
  @override
  String get name => 'Remonter la boîte';

  /// fr: 'Le petit orchestre joue sa berceuse. Dans la galerie des glaces, le reflet du grand clown quitte son cadre.'
  @override
  String get text => 'Le petit orchestre joue sa berceuse. Dans la galerie des glaces, le reflet du grand clown quitte son cadre.';

  /// fr: 'Les couvercles des boîtes de fard disent quel artiste porte chaque dessin.'
  @override
  String? get hint => 'Les couvercles des boîtes de fard disent quel artiste porte chaque dessin.';
}

// Path: stories.circus.discoveries.nose
class Translations$stories$circus$discoveries$nose$fr with DiscoveryText {
  Translations$stories$circus$discoveries$nose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le nez de liège'
  @override
  String get name => 'Le nez de liège';

  /// fr: 'Un nez rouge porte des traces de dents. À l’intérieur, une étiquette indique le vrai nom du clown. Émile.'
  @override
  String get text => 'Un nez rouge porte des traces de dents. À l’intérieur, une étiquette indique le vrai nom du clown. Émile.';
}

// Path: stories.circus.discoveries.threshold
class Translations$stories$circus$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$circus$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le wagon dessiné'
  @override
  String get name => 'Le wagon dessiné';

  /// fr: 'Au bout du carton perforé, le dessin d’une tente a été repassé à l’encre bleue. L’encre sent encore la lessive du camp. Une toile au fond de l’atelier s’écarte sur la cour des forains.'
  @override
  String get text =>
      'Au bout du carton perforé, le dessin d’une tente a été repassé à l’encre bleue. L’encre sent encore la lessive du camp. Une toile au fond de l’atelier s’écarte sur la cour des forains.';

  /// fr: 'Lis les marques du ruban perforé.'
  @override
  String? get hint => 'Lis les marques du ruban perforé.';
}

// Path: stories.circus.discoveries.glass
class Translations$stories$circus$discoveries$glass$fr with DiscoveryText {
  Translations$stories$circus$discoveries$glass$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les trois reflets'
  @override
  String get name => 'Les trois reflets';

  /// fr: 'Dans le dernier miroir, de gauche à droite, tu lis Soleil, Lune, Pluie. De l’autre côté du verre, ils seront dans l’ordre inverse.'
  @override
  String get text => 'Dans le dernier miroir, de gauche à droite, tu lis Soleil, Lune, Pluie. De l’autre côté du verre, ils seront dans l’ordre inverse.';
}

// Path: stories.circus.discoveries.name
class Translations$stories$circus$discoveries$name$fr with DiscoveryText {
  Translations$stories$circus$discoveries$name$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Appeler Émile'
  @override
  String get name => 'Appeler Émile';

  /// fr: 'Quand tu prononces le nom inscrit dans le nez, une voix d’homme te répond « Je termine mon numéro ». Le chapiteau s’ouvre.'
  @override
  String get text => 'Quand tu prononces le nom inscrit dans le nez, une voix d’homme te répond « Je termine mon numéro ». Le chapiteau s’ouvre.';

  /// fr: 'Émile conservait son premier accessoire dans son atelier.'
  @override
  String? get hint => 'Émile conservait son premier accessoire dans son atelier.';
}

// Path: stories.circus.discoveries.final
class Translations$stories$circus$discoveries$final$fr with DiscoveryText {
  Translations$stories$circus$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tourner la piste'
  @override
  String get name => 'Tourner la piste';

  /// fr: 'Les masques tournent dans le bon sens. Derrière le dernier, quelqu’un cesse enfin de rire.'
  @override
  String get text => 'Les masques tournent dans le bon sens. Derrière le dernier, quelqu’un cesse enfin de rire.';

  /// fr: 'Le miroir de la galerie inverse les places.'
  @override
  String? get hint => 'Le miroir de la galerie inverse les places.';
}

// Path: stories.circus.discoveries.gift
class Translations$stories$circus$discoveries$gift$fr with DiscoveryText {
  Translations$stories$circus$discoveries$gift$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Poser le portrait'
  @override
  String get name => 'Poser le portrait';

  /// fr: 'Tu poses le portrait sur la première chaise. Émile cesse de saluer. Il regarde longtemps l’homme qui fronce les sourcils sous le verre. « C’est la bonne », dit-il. Puis il reprend ses balles, sans sourire.'
  @override
  String get text =>
      'Tu poses le portrait sur la première chaise. Émile cesse de saluer. Il regarde longtemps l’homme qui fronce les sourcils sous le verre. « C’est la bonne », dit-il. Puis il reprend ses balles, sans sourire.';

  /// fr: 'Émile salue des chaises vides. Il lui manque une photo de lui, dans un cadre fait pour elle.'
  @override
  String? get hint => 'Émile salue des chaises vides. Il lui manque une photo de lui, dans un cadre fait pour elle.';
}

// Path: stories.circus.discoveries.photographer
class Translations$stories$circus$discoveries$photographer$fr with DiscoveryText {
  Translations$stories$circus$discoveries$photographer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Interroger le photographe'
  @override
  String get name => 'Interroger le photographe';

  /// fr: 'Le directeur faisait repeindre les sourires après le tirage. Le photographe te confie le verre rond qu’il garde dans une peau de chamois. Émile avait emporté le reste dans sa roulotte. Son négatif, lui, a voyagé dans la caisse de l’orgue.'
  @override
  String get text =>
      'Le directeur faisait repeindre les sourires après le tirage. Le photographe te confie le verre rond qu’il garde dans une peau de chamois. Émile avait emporté le reste dans sa roulotte. Son négatif, lui, a voyagé dans la caisse de l’orgue.';
}

// Path: stories.circus.discoveries.ticket
class Translations$stories$circus$discoveries$ticket$fr with DiscoveryText {
  Translations$stories$circus$discoveries$ticket$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les bons de chargement'
  @override
  String get name => 'Les bons de chargement';

  /// fr: 'Le wagon bleu transportait le tissu. Le wagon jaune portait le bois. Le wagon rouge était réservé à la musique. Les roues du train s’arrêtent devant les wagons dans l’ordre inverse du départ.'
  @override
  String get text =>
      'Le wagon bleu transportait le tissu. Le wagon jaune portait le bois. Le wagon rouge était réservé à la musique. Les roues du train s’arrêtent devant les wagons dans l’ordre inverse du départ.';
}

// Path: stories.circus.discoveries.pipes
class Translations$stories$circus$discoveries$pipes$fr with DiscoveryText {
  Translations$stories$circus$discoveries$pipes$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les bagues de cuivre'
  @override
  String get name => 'Les bagues de cuivre';

  /// fr: 'Le long tuyau chante grave, le court chante aigu. Le tuyau du milieu porte une bague en forme de lune. La mélodie d’ouverture descend par les trois tuyaux puis remonte d’un seul degré.'
  @override
  String get text =>
      'Le long tuyau chante grave, le court chante aigu. Le tuyau du milieu porte une bague en forme de lune. La mélodie d’ouverture descend par les trois tuyaux puis remonte d’un seul degré.';
}

// Path: stories.circus.discoveries.song
class Translations$stories$circus$discoveries$song$fr with DiscoveryText {
  Translations$stories$circus$discoveries$song$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Jouer le départ du convoi'
  @override
  String get name => 'Jouer le départ du convoi';

  /// fr: 'Le soufflet se replie et libère une boîte à charnières. Dans la fiche du tailleur pliée en quatre, tu trouves une bande de négatif. Les silhouettes sont petites comme des fourmis.'
  @override
  String get text =>
      'Le soufflet se replie et libère une boîte à charnières. Dans la fiche du tailleur pliée en quatre, tu trouves une bande de négatif. Les silhouettes sont petites comme des fourmis.';

  /// fr: 'Le registre des tuyaux et le sens de la mélodie se lisent sur les bagues.'
  @override
  String? get hint => 'Le registre des tuyaux et le sens de la mélodie se lisent sur les bagues.';
}

// Path: stories.circus.discoveries.silks
class Translations$stories$circus$discoveries$silks$fr with DiscoveryText {
  Translations$stories$circus$discoveries$silks$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les coupons du départ'
  @override
  String get name => 'Les coupons du départ';

  /// fr: 'Le tailleur note les départs du convoi dans l’ordre du chargement. Ce matin-là, la caisse de l’orgue est partie d’abord, puis les portants des costumes, puis les gradins en bois.'
  @override
  String get text =>
      'Le tailleur note les départs du convoi dans l’ordre du chargement. Ce matin-là, la caisse de l’orgue est partie d’abord, puis les portants des costumes, puis les gradins en bois.';
}

// Path: stories.circus.discoveries.wagons
class Translations$stories$circus$discoveries$wagons$fr with DiscoveryText {
  Translations$stories$circus$discoveries$wagons$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Reformer le convoi'
  @override
  String get name => 'Reformer le convoi';

  /// fr: 'Les fanions montent en haut de la toile. La maquette du petit train se met en route au fond de l’échoppe.'
  @override
  String get text => 'Les fanions montent en haut de la toile. La maquette du petit train se met en route au fond de l’échoppe.';

  /// fr: 'Associe chaque chargement à la couleur de son bon, puis inverse le départ pour trouver l’arrivée.'
  @override
  String? get hint => 'Associe chaque chargement à la couleur de son bon, puis inverse le départ pour trouver l’arrivée.';
}

// Path: stories.circus.discoveries.tailor
class Translations$stories$circus$discoveries$tailor$fr with DiscoveryText {
  Translations$stories$circus$discoveries$tailor$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au tailleur'
  @override
  String get name => 'Parler au tailleur';

  /// fr: '« Du plus lourd au plus léger. Si on charge les gradins avant l’orgue, on casse les roues. » Le tailleur enroule le mètre autour de ses doigts.'
  @override
  String get text => '« Du plus lourd au plus léger. Si on charge les gradins avant l’orgue, on casse les roues. » Le tailleur enroule le mètre autour de ses doigts.';
}

// Path: stories.circus.discoveries.convoy
class Translations$stories$circus$discoveries$convoy$fr with DiscoveryText {
  Translations$stories$circus$discoveries$convoy$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le chargement du dernier matin'
  @override
  String get name => 'Le chargement du dernier matin';

  /// fr: 'Le tailleur cesse d’enrouler son mètre. « Un enfant dans la caisse de l’orgue… C’est pour ça qu’Émile ne voulait personne. » Il regarde la maquette du train. « Et c’est pour ça que le wagon rouge est parti ouvert. »'
  @override
  String get text =>
      'Le tailleur cesse d’enrouler son mètre. « Un enfant dans la caisse de l’orgue… C’est pour ça qu’Émile ne voulait personne. » Il regarde la maquette du train. « Et c’est pour ça que le wagon rouge est parti ouvert. »';

  /// fr: 'Avant d’interroger le tailleur sur le départ, il faut avoir ouvert la caisse de l’orgue et lu les bons de chargement.'
  @override
  String? get hint => 'Avant d’interroger le tailleur sur le départ, il faut avoir ouvert la caisse de l’orgue et lu les bons de chargement.';
}

// Path: stories.circus.discoveries.restore
class Translations$stories$circus$discoveries$restore$fr with DiscoveryText {
  Translations$stories$circus$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Choisir une vue sur le négatif'
  @override
  String get name => 'Choisir une vue sur le négatif';

  /// fr: 'Sous la loupe, tu reconnais les doigts d’un enfant dans la main d’Émile. Son autre main retient la porte de la roulotte. Tu tires l’épreuve. Sur le papier qui sèche, personne ne lui a repeint son sourire.'
  @override
  String get text =>
      'Sous la loupe, tu reconnais les doigts d’un enfant dans la main d’Émile. Son autre main retient la porte de la roulotte. Tu tires l’épreuve. Sur le papier qui sèche, personne ne lui a repeint son sourire.';

  /// fr: 'La lampe de tirage fonctionne. Il te manque de quoi regarder la bande de près. Le photographe et Émile se partageaient le matériel.'
  @override
  String? get hint => 'La lampe de tirage fonctionne. Il te manque de quoi regarder la bande de près. Le photographe et Émile se partageaient le matériel.';
}

// Path: stories.circus.discoveries.horse
class Translations$stories$circus$discoveries$horse$fr with DiscoveryText {
  Translations$stories$circus$discoveries$horse$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cheval plié'
  @override
  String get name => 'Le cheval plié';

  /// fr: 'Un cheval de papier est tombé du train. Le garçon qui le ramasse ressemble à Adrian, mais il rit avec la bouche pleine de sucre.'
  @override
  String get text => 'Un cheval de papier est tombé du train. Le garçon qui le ramasse ressemble à Adrian, mais il rit avec la bouche pleine de sucre.';
}

// Path: stories.circus.discoveries.wagon
class Translations$stories$circus$discoveries$wagon$fr with DiscoveryText {
  Translations$stories$circus$discoveries$wagon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le wagon ouvert'
  @override
  String get name => 'Le wagon ouvert';

  /// fr: 'Dans le dernier wagon, une couverture d’enfant, encore tiède, et une bobine de fil rouge entamée. Celui qui dormait là est parti sans rien emporter.'
  @override
  String get text => 'Dans le dernier wagon, une couverture d’enfant, encore tiède, et une bobine de fil rouge entamée. Celui qui dormait là est parti sans rien emporter.';
}

// Path: stories.circus.witnesses.final
class Translations$stories$circus$witnesses$final$fr with WitnessText {
  Translations$stories$circus$witnesses$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Émile'
  @override
  String get name => 'Émile';

  /// fr: 'Écoute le bruit du bois. C’est le tabouret qui donne la mesure.'
  @override
  String get aside => 'Écoute le bruit du bois. C’est le tabouret qui donne la mesure.';

  /// fr: 'Michael, regarde bien mes mains. Tant qu’une balle est en l’air, ils croient que je souris.'
  @override
  String get greeting => 'Michael, regarde bien mes mains. Tant qu’une balle est en l’air, ils croient que je souris.';
}

// Path: stories.circus.witnesses.photographer
class Translations$stories$circus$witnesses$photographer$fr with WitnessText {
  Translations$stories$circus$witnesses$photographer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le photographe'
  @override
  String get name => 'Le photographe';

  /// fr: 'Sur la planche entière, il y a une seconde entre deux sourires. C’est celle-là que je cherche.'
  @override
  String get aside => 'Sur la planche entière, il y a une seconde entre deux sourires. C’est celle-là que je cherche.';

  /// fr: 'Tiens le verre par le bord, Michael. Émile gardait le carton dans sa roulotte, mais il me confiait la lentille. J’ai caché son négatif dans la caisse de l’orgue.'
  @override
  String get greeting => 'Tiens le verre par le bord, Michael. Émile gardait le carton dans sa roulotte, mais il me confiait la lentille. J’ai caché son négatif dans la caisse de l’orgue.';
}

// Path: stories.circus.witnesses.tailor
class Translations$stories$circus$witnesses$tailor$fr with WitnessText {
  Translations$stories$circus$witnesses$tailor$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tailleur'
  @override
  String get name => 'Le tailleur';

  /// fr: 'J’ai recousu le costume d’Émile tant de fois que je pourrais le faire dans le noir.'
  @override
  String get aside => 'J’ai recousu le costume d’Émile tant de fois que je pourrais le faire dans le noir.';

  /// fr: 'L’orgue d’abord. Ensuite les costumes. Si tu mets les gradins tout au fond, le timon se lève et personne ne part.'
  @override
  String get greeting => 'L’orgue d’abord. Ensuite les costumes. Si tu mets les gradins tout au fond, le timon se lève et personne ne part.';
}

// Path: stories.circus.puzzles.till
class Translations$stories$circus$puzzles$till$fr with PuzzleText {
  Translations$stories$circus$puzzles$till$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Affiche le prix d’une entrée des artistes.'
  @override
  String get prompt => 'Affiche le prix d’une entrée des artistes.';

  @override
  List<String> get labels => [
    'Dizaines',
    'Unités',
  ];
  @override
  List<String>? get positions => [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
  ];
}

// Path: stories.circus.puzzles.rehearse
class Translations$stories$circus$puzzles$rehearse$fr with PuzzleText {
  Translations$stories$circus$puzzles$rehearse$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tourne les trois masques vers la gauche ou échange ceux des deux premières places. Dispose les interprètes dans l’ordre du tambour.'
  @override
  String get prompt => 'Tourne les trois masques vers la gauche ou échange ceux des deux premières places. Dispose les interprètes dans l’ordre du tambour.';

  @override
  List<String> get labels => [
    'Tourner le plateau',
    'Échanger les deux premières',
  ];
}

// Path: stories.circus.puzzles.box
class Translations$stories$circus$puzzles$box$fr with PuzzleText {
  Translations$stories$circus$puzzles$box$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Perce le carton : une note par colonne, sur la ligne de l’artiste.'
  @override
  String get prompt => 'Perce le carton : une note par colonne, sur la ligne de l’artiste.';

  @override
  List<String> get labels => [
    'Pluie',
    'Lune',
    'Soleil',
  ];
}

// Path: stories.circus.puzzles.final
class Translations$stories$circus$puzzles$final$fr with PuzzleText {
  Translations$stories$circus$puzzles$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Émile veut la disposition réelle des artistes que tu as vus dans la glace.'
  @override
  String get prompt => 'Émile veut la disposition réelle des artistes que tu as vus dans la glace.';

  @override
  List<String> get labels => [
    'Tourner le plateau',
    'Échanger les deux premières',
  ];
}

// Path: stories.circus.puzzles.photographer
class Translations$stories$circus$puzzles$photographer$fr with PuzzleText {
  Translations$stories$circus$puzzles$photographer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Distingue ce qu’Émile faisait de ce que la publicité montrait.'
  @override
  String get prompt => 'Distingue ce qu’Émile faisait de ce que la publicité montrait.';

  @override
  List<String> get labels => [
    'Pourquoi cette boîte vide ?',
    'Qui peignait les affiches ?',
    'Que faisait Émile à la pose ?',
  ];
  @override
  List<String>? get positions => [
    'Le sourire a été ajouté après la pose',
    'Émile a peint lui-même son sourire',
    'Le négatif a été pris pendant la chute',
  ];
  @override
  List<String>? get replies => [
    '« J’y rangeais les bouts de tirages refusés. Émile les reprenait pour en faire de petits chevaux en papier. Un matin il les a tous distribués aux enfants. »',
    '« Un peintre payé par le directeur. Il dessinait des croissants rouges par-dessus les lèvres, même si les lèvres étaient fermées. On en a perdu des visages. »',
    '« Il attendait qu’on lui donne la permission de se lever. C’est dur de rester immobile quand on a l’habitude de tomber exprès. Il ne riait que lorsque c’était fini. »',
  ];
}

// Path: stories.circus.puzzles.convoy
class Translations$stories$circus$puzzles$convoy$fr with PuzzleText {
  Translations$stories$circus$puzzles$convoy$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tailleur a vu partir le convoi. Rapproche son récit des bons de chargement et de ce que le photographe sait d’Émile.'
  @override
  String get prompt => 'Le tailleur a vu partir le convoi. Rapproche son récit des bons de chargement et de ce que le photographe sait d’Émile.';

  @override
  List<String> get labels => [
    'Qui a chargé l’orgue ?',
    'Pourquoi le wagon est-il resté ouvert ?',
    'Le directeur a compté les enfants ?',
  ];
  @override
  List<String>? get positions => [
    'Émile a caché un enfant dans la caisse de l’orgue.',
    'Le directeur a enfermé Émile dans le wagon.',
    'Un enfant a volé la recette.',
  ];
  @override
  List<String>? get replies => [
    '« Émile, seul. Il a refusé qu’on l’aide. Il a mis un temps fou à refermer la caisse. »',
    '« Le loquet ne tenait plus de l’intérieur. Quelqu’un l’avait coincé avec un cheval en papier. »',
    '« Il comptait la recette, pas les enfants. Six places vendues, cinq gamins dans les gradins. »',
  ];
}

// Path: stories.circus.puzzles.song
class Translations$stories$circus$puzzles$song$fr with PuzzleText {
  Translations$stories$circus$puzzles$song$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Perce le rouleau de l’orgue : un tuyau par temps, en commençant par le plus aigu.'
  @override
  String get prompt => 'Perce le rouleau de l’orgue : un tuyau par temps, en commençant par le plus aigu.';

  @override
  List<String> get labels => [
    'Long',
    'Moyen',
    'Court',
  ];
}

// Path: stories.circus.puzzles.wagons
class Translations$stories$circus$puzzles$wagons$fr with PuzzleText {
  Translations$stories$circus$puzzles$wagons$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le convoi est revenu dans le désordre. Avec la voie de garage, forme au terminus le train dans l’ordre d’arrivée.'
  @override
  String get prompt => 'Le convoi est revenu dans le désordre. Avec la voie de garage, forme au terminus le train dans l’ordre d’arrivée.';

  @override
  List<String> get labels => [
    'Garer',
    'Envoyer au terminus',
    'Ressortir du garage',
  ];
  @override
  List<String>? get positions => [
    'Bleu',
    'Jaune',
    'Rouge',
  ];
}

// Path: stories.circus.puzzles.restore
class Translations$stories$circus$puzzles$restore$fr with PuzzleText {
  Translations$stories$circus$puzzles$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Trois vues se suivent sur le négatif. Le directeur veut la photo de salut pour son affiche. Émile, lui, voulait garder celle où un enfant passe la porte. Laquelle tires-tu pour lui ?'
  @override
  String get prompt =>
      'Trois vues se suivent sur le négatif. Le directeur veut la photo de salut pour son affiche. Émile, lui, voulait garder celle où un enfant passe la porte. Laquelle tires-tu pour lui ?';

  @override
  List<String> get labels => [
    'Émile devant le battant fermé',
    'Une main dans l’entrebâillement',
    'Le salut sur le marchepied',
  ];
  @override
  List<String>? get replies => [
    'Sur cette vue, le verrou est encore tiré.',
    'Deux mains se rejoignent dans le jour de la porte.',
    'C’est le salut que le directeur a fait tirer à des centaines d’exemplaires.',
  ];
}

// Path: stories.dawn.rooms.ashes
class Translations$stories$dawn$rooms$ashes$fr with RoomText {
  Translations$stories$dawn$rooms$ashes$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cercle des cendres'
  @override
  String get name => 'Cercle des cendres';

  /// fr: 'L’odeur de laine mouillée vient du chapeau de Freddy. Les poches de ton manteau ont été retournées.'
  @override
  String get description => 'L’odeur de laine mouillée vient du chapeau de Freddy. Les poches de ton manteau ont été retournées.';
}

// Path: stories.dawn.rooms.costumes
class Translations$stories$dawn$rooms$costumes$fr with RoomText {
  Translations$stories$dawn$rooms$costumes$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tente des costumes'
  @override
  String get name => 'Tente des costumes';

  /// fr: 'Les accessoires de Billy sont là. Au plafond, trois petites lampes de poursuite éclairent le même fil.'
  @override
  String get description => 'Les accessoires de Billy sont là. Au plafond, trois petites lampes de poursuite éclairent le même fil.';
}

// Path: stories.dawn.rooms.trail
class Translations$stories$dawn$rooms$trail$fr with RoomText {
  Translations$stories$dawn$rooms$trail$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Sentier des gardes'
  @override
  String get name => 'Sentier des gardes';

  /// fr: 'Derrière toi la tente se dégonfle. Même si tu fermes les yeux, tu sais maintenant lire les arbres.'
  @override
  String get description => 'Derrière toi la tente se dégonfle. Même si tu fermes les yeux, tu sais maintenant lire les arbres.';
}

// Path: stories.dawn.rooms.mirrors
class Translations$stories$dawn$rooms$mirrors$fr with RoomText {
  Translations$stories$dawn$rooms$mirrors$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Roulotte des miroirs'
  @override
  String get name => 'Roulotte des miroirs';

  /// fr: 'Sur les marches, la pièce de Michael tourne encore. Trois masques protègent la petite porte du fond.'
  @override
  String get description => 'Sur les marches, la pièce de Michael tourne encore. Trois masques protègent la petite porte du fond.';
}

// Path: stories.dawn.rooms.rescue
class Translations$stories$dawn$rooms$rescue$fr with RoomText {
  Translations$stories$dawn$rooms$rescue$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Poste des secours'
  @override
  String get name => 'Poste des secours';

  /// fr: 'L’antenne porte le numéro six. Adrian parle par chaque haut-parleur de la cabine. Derrière sa voix, tu entends le jour naître.'
  @override
  String get description => 'L’antenne porte le numéro six. Adrian parle par chaque haut-parleur de la cabine. Derrière sa voix, tu entends le jour naître.';
}

// Path: stories.dawn.rooms.road
class Translations$stories$dawn$rooms$road$fr with RoomText {
  Translations$stories$dawn$rooms$road$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Route du matin'
  @override
  String get name => 'Route du matin';

  /// fr: 'Le premier car descend vers la vallée.'
  @override
  String get description => 'Le premier car descend vers la vallée.';
}

// Path: stories.dawn.discoveries.lamp
class Translations$stories$dawn$discoveries$lamp$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$lamp$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La torche de Freddy'
  @override
  String get name => 'La torche de Freddy';

  /// fr: 'La torche est vide, mais son interrupteur a gardé le fil rouge noué par Rose.'
  @override
  String get text => 'La torche est vide, mais son interrupteur a gardé le fil rouge noué par Rose.';
}

// Path: stories.dawn.discoveries.cell
class Translations$stories$dawn$discoveries$cell$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$cell$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le poste de poche'
  @override
  String get name => 'Le poste de poche';

  /// fr: 'Tu récupères la pile de secours sous le couvercle du récepteur.'
  @override
  String get text => 'Tu récupères la pile de secours sous le couvercle du récepteur.';
}

// Path: stories.dawn.discoveries.page
class Translations$stories$dawn$discoveries$page$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$page$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Lire la dernière page'
  @override
  String get name => 'Lire la dernière page';

  /// fr: 'Au dos du papier éclairé en transparence, Freddy a laissé les marques du théâtre. « Le centre seul révèle le chemin. » Une ligne de craie mène à la tente.'
  @override
  String get text => 'Au dos du papier éclairé en transparence, Freddy a laissé les marques du théâtre. « Le centre seul révèle le chemin. » Une ligne de craie mène à la tente.';

  /// fr: 'Comme chez Rose, assemble la torche et la pile.'
  @override
  String? get hint => 'Comme chez Rose, assemble la torche et la pile.';
}

// Path: stories.dawn.discoveries.embers
class Translations$stories$dawn$discoveries$embers$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$embers$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter les braises'
  @override
  String get name => 'Écouter les braises';

  /// fr: 'Quelque chose répète la phrase d’Adrian entre deux craquements. À chaque répétition, un mot manque.'
  @override
  String get text => 'Quelque chose répète la phrase d’Adrian entre deux craquements. À chaque répétition, un mot manque.';
}

// Path: stories.dawn.discoveries.play
class Translations$stories$dawn$discoveries$play$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$play$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Donner la lumière'
  @override
  String get name => 'Donner la lumière';

  /// fr: 'Les fils ne projettent plus qu’une seule ombre. Elle pointe vers le sentier de Jason.'
  @override
  String get text => 'Les fils ne projettent plus qu’une seule ombre. Elle pointe vers le sentier de Jason.';

  /// fr: 'La page de Freddy demande une seule lampe allumée au centre.'
  @override
  String? get hint => 'La page de Freddy demande une seule lampe allumée au centre.';
}

// Path: stories.dawn.discoveries.map
class Translations$stories$dawn$discoveries$map$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$map$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La doublure du manteau'
  @override
  String get name => 'La doublure du manteau';

  /// fr: 'Jason a cousu un itinéraire au revers. D’abord l’aulne A, ensuite le bouleau B. Le cèdre C est tombé dans la nuit.'
  @override
  String get text => 'Jason a cousu un itinéraire au revers. D’abord l’aulne A, ensuite le bouleau B. Le cèdre C est tombé dans la nuit.';
}

// Path: stories.dawn.discoveries.cross
class Translations$stories$dawn$discoveries$cross$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$cross$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Suivre les balises'
  @override
  String get name => 'Suivre les balises';

  /// fr: 'Tu sors du cercle des arbres. Au bout de l’allée se tient la vieille roulotte du camp.'
  @override
  String get text => 'Tu sors du cercle des arbres. Au bout de l’allée se tient la vieille roulotte du camp.';

  /// fr: 'Jason a cousu le trajet dans le manteau de la tente.'
  @override
  String? get hint => 'Jason a cousu le trajet dans le manteau de la tente.';
}

// Path: stories.dawn.discoveries.reflection
class Translations$stories$dawn$discoveries$reflection$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$reflection$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les masques dans la vitre'
  @override
  String get name => 'Les masques dans la vitre';

  /// fr: 'La vitre renvoie, dans l’ordre, la Lune, la Pluie, le Soleil. Michael trace de la buée sur le verre, du côté où tu ne peux pas mettre la main.'
  @override
  String get text => 'La vitre renvoie, dans l’ordre, la Lune, la Pluie, le Soleil. Michael trace de la buée sur le verre, du côté où tu ne peux pas mettre la main.';
}

// Path: stories.dawn.discoveries.wheel
class Translations$stories$dawn$discoveries$wheel$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$wheel$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Retourner les trois masques'
  @override
  String get name => 'Retourner les trois masques';

  /// fr: 'La porte livre un passage vers une cabine de garde. La pièce s’abat enfin sur sa face lisse.'
  @override
  String get text => 'La porte livre un passage vers une cabine de garde. La pièce s’abat enfin sur sa face lisse.';

  /// fr: 'Recompose l’ordre réel, lu dans le sens inverse du miroir.'
  @override
  String? get hint => 'Recompose l’ordre réel, lu dans le sens inverse du miroir.';
}

// Path: stories.dawn.discoveries.label
class Translations$stories$dawn$discoveries$label$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$label$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les appels de l’aube'
  @override
  String get name => 'Les appels de l’aube';

  /// fr: 'Sur la fiche, l’opératrice a écrit : « Les essais de minuit tournent encore sur deux lignes. Avant d’envoyer quelqu’un sur la route, demandez ce qui passe devant la vitre. »'
  @override
  String get text => 'Sur la fiche, l’opératrice a écrit : « Les essais de minuit tournent encore sur deux lignes. Avant d’envoyer quelqu’un sur la route, demandez ce qui passe devant la vitre. »';
}

// Path: stories.dawn.discoveries.radio
class Translations$stories$dawn$discoveries$radio$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$radio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Appeler le poste de garde'
  @override
  String get name => 'Appeler le poste de garde';

  /// fr: '« J’ai ton reflet dans ma vitre », dit l’opératrice. Elle allume la lampe du poste. « Garde la ligne ouverte. La route est derrière toi. »'
  @override
  String get text => '« J’ai ton reflet dans ma vitre », dit l’opératrice. Elle allume la lampe du poste. « Garde la ligne ouverte. La route est derrière toi. »';

  /// fr: 'Lis la consigne accrochée au mur. Une seule ligne peut te répondre en direct.'
  @override
  String? get hint => 'Lis la consigne accrochée au mur. Une seule ligne peut te répondre en direct.';
}

// Path: stories.dawn.discoveries.exit
class Translations$stories$dawn$discoveries$exit$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$exit$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Décrocher le casque'
  @override
  String get name => 'Décrocher le casque';

  /// fr: 'Tu décroches le casque. Entre la voix d’Adrian et celle de l’opératrice, tu peux enfin choisir celle que tu suivras.'
  @override
  String get text => 'Tu décroches le casque. Entre la voix d’Adrian et celle de l’opératrice, tu peux enfin choisir celle que tu suivras.';

  /// fr: 'Trouve la ligne de garde avant de décrocher le casque.'
  @override
  String? get hint => 'Trouve la ligne de garde avant de décrocher le casque.';
}

// Path: stories.dawn.discoveries.driver
class Translations$stories$dawn$discoveries$driver$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$driver$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au chauffeur'
  @override
  String get name => 'Parler au chauffeur';

  /// fr: 'Le chauffeur garde le pied sur le frein. « Monte. Tu veux que je laisse la lumière allumée ? »'
  @override
  String get text => 'Le chauffeur garde le pied sur le frein. « Monte. Tu veux que je laisse la lumière allumée ? »';
}

// Path: stories.dawn.discoveries.bus
class Translations$stories$dawn$discoveries$bus$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$bus$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Monter dans le car'
  @override
  String get name => 'Monter dans le car';

  /// fr: 'La porte se referme. Tu as quitté Bluestock.'
  @override
  String get text => 'La porte se referme. Tu as quitté Bluestock.';

  /// fr: 'Le chauffeur attend près de l’arrêt.'
  @override
  String? get hint => 'Le chauffeur attend près de l’arrêt.';
}

// Path: stories.dawn.witnesses.driver
class Translations$stories$dawn$witnesses$driver$fr with WitnessText {
  Translations$stories$dawn$witnesses$driver$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le chauffeur'
  @override
  String get name => 'Le chauffeur';

  /// fr: 'Le lac est derrière nous. Tu peux te mettre près de la fenêtre.'
  @override
  String get aside => 'Le lac est derrière nous. Tu peux te mettre près de la fenêtre.';

  /// fr: 'Monte. Le prochain passage est dans une heure. Tu veux que je laisse la lumière allumée ?'
  @override
  String get greeting => 'Monte. Le prochain passage est dans une heure. Tu veux que je laisse la lumière allumée ?';
}

// Path: stories.dawn.puzzles.play
class Translations$stories$dawn$puzzles$play$fr with PuzzleText {
  Translations$stories$dawn$puzzles$play$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rétablis le dernier éclairage de la Lune. Chaque touche inverse aussi ses voisines.'
  @override
  String get prompt => 'Rétablis le dernier éclairage de la Lune. Chaque touche inverse aussi ses voisines.';

  @override
  List<String> get labels => [
    'Jardin',
    'Centre',
    'Cour',
  ];
}

// Path: stories.dawn.puzzles.cross
class Translations$stories$dawn$puzzles$cross$fr with PuzzleText {
  Translations$stories$dawn$puzzles$cross$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Passe par les deux arbres du manteau et rejoins la sortie.'
  @override
  String get prompt => 'Passe par les deux arbres du manteau et rejoins la sortie.';

  @override
  List<String> get labels => [
    'Nord',
    'Est',
    'Sud',
    'Ouest',
  ];
}

// Path: stories.dawn.puzzles.wheel
class Translations$stories$dawn$puzzles$wheel$fr with PuzzleText {
  Translations$stories$dawn$puzzles$wheel$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Fais pivoter les masques pour ouvrir le passage de Michael.'
  @override
  String get prompt => 'Fais pivoter les masques pour ouvrir le passage de Michael.';

  @override
  List<String> get labels => [
    'Tourner le plateau',
    'Échanger les deux premières',
  ];
}

// Path: stories.dawn.puzzles.radio
class Translations$stories$dawn$puzzles$radio$fr with PuzzleText {
  Translations$stories$dawn$puzzles$radio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Deux lignes rejouent les essais de minuit. Interroge les postes, puis laisse ouverte la ligne qui voit la route ce matin.'
  @override
  String get prompt => 'Deux lignes rejouent les essais de minuit. Interroge les postes, puis laisse ouverte la ligne qui voit la route ce matin.';

  @override
  List<String> get labels => [
    'Appeler la jetée',
    'Appeler la vigie',
    'Appeler les studios',
  ];
  @override
  List<String>? get positions => [
    'Garder la jetée',
    'Garder la vigie',
    'Garder les studios',
  ];
  @override
  List<String>? get replies => [
    '« Minuit pile. Essai du quai. » Un objet tombe par terre. En rappelant, tu l’entends tomber au même endroit dans la phrase.',
    '« Attends, j’ai des phares dans les yeux… Voilà. Le car vient de prendre le virage sous ma fenêtre. »',
    '« Essai de nuit, studio deux. Un, deux… » Une bande bat contre sa bobine, puis la voix reprend au premier mot.',
  ];
}

// Path: stories.forest.rooms.trailhead
class Translations$stories$forest$rooms$trailhead$fr with RoomText {
  Translations$stories$forest$rooms$trailhead$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Départ du sentier'
  @override
  String get name => 'Départ du sentier';

  /// fr: 'À hauteur d’enfant, le panneau porte une éraflure en forme de poisson. Plus bas, la pluie a lavé la craie.'
  @override
  String get description => 'À hauteur d’enfant, le panneau porte une éraflure en forme de poisson. Plus bas, la pluie a lavé la craie.';
}

// Path: stories.forest.rooms.cabin
class Translations$stories$forest$rooms$cabin$fr with RoomText {
  Translations$stories$forest$rooms$cabin$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabane de garde'
  @override
  String get name => 'Cabane de garde';

  /// fr: 'Le poêle est froid. Un pull encore humide pend à un crochet juste au-dessus du registre.'
  @override
  String get description => 'Le poêle est froid. Un pull encore humide pend à un crochet juste au-dessus du registre.';
}

// Path: stories.forest.rooms.ford
class Translations$stories$forest$rooms$ford$fr with RoomText {
  Translations$stories$forest$rooms$ford$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Gué des aulnes'
  @override
  String get name => 'Gué des aulnes';

  /// fr: 'Une passerelle pend au-dessus de l’eau. Les pierres dessinent un deuxième passage, juste sous la surface.'
  @override
  String get description => 'Une passerelle pend au-dessus de l’eau. Les pierres dessinent un deuxième passage, juste sous la surface.';
}

// Path: stories.forest.rooms.grove
class Translations$stories$forest$rooms$grove$fr with RoomText {
  Translations$stories$forest$rooms$grove$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cercle des bouleaux'
  @override
  String get name => 'Cercle des bouleaux';

  /// fr: 'Les arbres portent des marques à trois hauteurs. Le soir, toutes les ombres sauf une pointent vers l’eau.'
  @override
  String get description => 'Les arbres portent des marques à trois hauteurs. Le soir, toutes les ombres sauf une pointent vers l’eau.';
}

// Path: stories.forest.rooms.lookout
class Translations$stories$forest$rooms$lookout$fr with RoomText {
  Translations$stories$forest$rooms$lookout$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Vigie des gardes'
  @override
  String get name => 'Vigie des gardes';

  /// fr: 'Une lunette est braquée sur la clairière. Dans son verre, la nuit ressemble à une flaque d’encre.'
  @override
  String get description => 'Une lunette est braquée sur la clairière. Dans son verre, la nuit ressemble à une flaque d’encre.';
}

// Path: stories.forest.rooms.hollowYew
class Translations$stories$forest$rooms$hollowYew$fr with RoomText {
  Translations$stories$forest$rooms$hollowYew$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'If creux'
  @override
  String get name => 'If creux';

  /// fr: 'L’arbre a poussé autour d’une cloche de garde. Entre les racines, des fragments de sentier se rejoignent.'
  @override
  String get description => 'L’arbre a poussé autour d’une cloche de garde. Entre les racines, des fragments de sentier se rejoignent.';
}

// Path: stories.forest.rooms.quay
class Translations$stories$forest$rooms$quay$fr with RoomText {
  Translations$stories$forest$rooms$quay$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quai des hautes eaux'
  @override
  String get name => 'Quai des hautes eaux';

  /// fr: 'Une barque frotte le quai. La passeuse garde une main sur la corde et l’autre sur un petit gilet de sauvetage soigneusement plié.'
  @override
  String get description => 'Une barque frotte le quai. La passeuse garde une main sur la corde et l’autre sur un petit gilet de sauvetage soigneusement plié.';
}

// Path: stories.forest.rooms.windStation
class Translations$stories$forest$rooms$windStation$fr with RoomText {
  Translations$stories$forest$rooms$windStation$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Station des vents'
  @override
  String get name => 'Station des vents';

  /// fr: 'Les pétales noirs de l’anémomètre tournent malgré le calme du sous-bois. Dans le pluviomètre, de la poussière de craie a remplacé l’eau.'
  @override
  String get description => 'Les pétales noirs de l’anémomètre tournent malgré le calme du sous-bois. Dans le pluviomètre, de la poussière de craie a remplacé l’eau.';
}

// Path: stories.forest.rooms.nursery
class Translations$stories$forest$rooms$nursery$fr with RoomText {
  Translations$stories$forest$rooms$nursery$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Pépinière de la garde'
  @override
  String get name => 'Pépinière de la garde';

  /// fr: 'Sous les vitres cassées, trois pépinières d’arbres attendent leurs plaques. Dans un coin, les pousses composent la silhouette d’un enfant.'
  @override
  String get description => 'Sous les vitres cassées, trois pépinières d’arbres attendent leurs plaques. Dans un coin, les pousses composent la silhouette d’un enfant.';
}

// Path: stories.forest.rooms.refuge
class Translations$stories$forest$rooms$refuge$fr with RoomText {
  Translations$stories$forest$rooms$refuge$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Refuge de la crue'
  @override
  String get name => 'Refuge de la crue';

  /// fr: 'La ligne d’eau sur la porte atteint la poitrine d’un enfant. Derrière une vitre brisée, la dernière carte du bassin est encore lisible.'
  @override
  String get description => 'La ligne d’eau sur la porte atteint la poitrine d’un enfant. Derrière une vitre brisée, la dernière carte du bassin est encore lisible.';
}

// Path: stories.forest.discoveries.sign
class Translations$stories$forest$discoveries$sign$fr with DiscoveryText {
  Translations$stories$forest$discoveries$sign$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le panneau des balises'
  @override
  String get name => 'Le panneau des balises';

  /// fr: 'La garde forestière dessinait des signes pour son fils. A désigne l’aulne au bord de l’eau, B le bouleau qui marque le milieu, C le cèdre au-delà de la rivière.'
  @override
  String get text => 'La garde forestière dessinait des signes pour son fils. A désigne l’aulne au bord de l’eau, B le bouleau qui marque le milieu, C le cèdre au-delà de la rivière.';
}

// Path: stories.forest.discoveries.ribbon
class Translations$stories$forest$discoveries$ribbon$fr with DiscoveryText {
  Translations$stories$forest$discoveries$ribbon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le ruban de balise'
  @override
  String get name => 'Le ruban de balise';

  /// fr: 'Un ruban de toile rouge, cousu à la main. Autrefois tu le reconnaissais même de très loin.'
  @override
  String get text => 'Un ruban de toile rouge, cousu à la main. Autrefois tu le reconnaissais même de très loin.';
}

// Path: stories.forest.discoveries.boots
class Translations$stories$forest$discoveries$boots$fr with DiscoveryText {
  Translations$stories$forest$discoveries$boots$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La paire de chaussures'
  @override
  String get name => 'La paire de chaussures';

  /// fr: 'Les semelles sont neuves. Dans l’une des chaussures, une myrtille pressée a dessiné une petite rose bleue.'
  @override
  String get text => 'Les semelles sont neuves. Dans l’une des chaussures, une myrtille pressée a dessiné une petite rose bleue.';
}

// Path: stories.forest.discoveries.clapper
class Translations$stories$forest$discoveries$clapper$fr with DiscoveryText {
  Translations$stories$forest$discoveries$clapper$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le battant sur la souche'
  @override
  String get name => 'Le battant sur la souche';

  /// fr: 'Un battant de cloche en laiton pend à une ficelle, sur la souche. Ta mère le retirait pour que sa cloche ne sonne pas quand elle marchait. Elle ne le remettait que pour appeler.'
  @override
  String get text =>
      'Un battant de cloche en laiton pend à une ficelle, sur la souche. Ta mère le retirait pour que sa cloche ne sonne pas quand elle marchait. Elle ne le remettait que pour appeler.';
}

// Path: stories.forest.discoveries.fish
class Translations$stories$forest$discoveries$fish$fr with DiscoveryText {
  Translations$stories$forest$discoveries$fish$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le poisson du bouleau'
  @override
  String get name => 'Le poisson du bouleau';

  /// fr: 'À hauteur d’enfant, quelqu’un a gravé un poisson dans l’écorce. Dessous, des bâtons comptés par cinq. Le dernier trait est seul, plus profond que les autres. Les copeaux sont encore frais.'
  @override
  String get text =>
      'À hauteur d’enfant, quelqu’un a gravé un poisson dans l’écorce. Dessous, des bâtons comptés par cinq. Le dernier trait est seul, plus profond que les autres. Les copeaux sont encore frais.';
}

// Path: stories.forest.discoveries.compass
class Translations$stories$forest$discoveries$compass$fr with DiscoveryText {
  Translations$stories$forest$discoveries$compass$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le boîtier fendu'
  @override
  String get name => 'Le boîtier fendu';

  /// fr: 'Une boussole fonctionne encore. Son boîtier s’ouvre dès que tu la retournes.'
  @override
  String get text => 'Une boussole fonctionne encore. Son boîtier s’ouvre dès que tu la retournes.';
}

// Path: stories.forest.discoveries.ledger
class Translations$stories$forest$discoveries$ledger$fr with DiscoveryText {
  Translations$stories$forest$discoveries$ledger$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le registre des crues'
  @override
  String get name => 'Le registre des crues';

  /// fr: '« Quand la passerelle est noyée, gagner l’aval. Suivre d’abord l’aulne, puis le cèdre. Le vieux bouleau pousse sur un îlot. » Un trait relie les rives praticables.'
  @override
  String get text => '« Quand la passerelle est noyée, gagner l’aval. Suivre d’abord l’aulne, puis le cèdre. Le vieux bouleau pousse sur un îlot. » Un trait relie les rives praticables.';
}

// Path: stories.forest.discoveries.drawer
class Translations$stories$forest$discoveries$drawer$fr with DiscoveryText {
  Translations$stories$forest$discoveries$drawer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le plan sous verre'
  @override
  String get name => 'Le plan sous verre';

  /// fr: 'Le nord revient en place. Dans la vitre de la boussole tu vois où le plan tient à l’envers. Un chemin se précise vers le gué.'
  @override
  String get text => 'Le nord revient en place. Dans la vitre de la boussole tu vois où le plan tient à l’envers. Un chemin se précise vers le gué.';

  /// fr: 'Le ruban du panneau peut empêcher le boîtier de s’ouvrir.'
  @override
  String? get hint => 'Le ruban du panneau peut empêcher le boîtier de s’ouvrir.';
}

// Path: stories.forest.discoveries.keepsake
class Translations$stories$forest$discoveries$keepsake$fr with DiscoveryText {
  Translations$stories$forest$discoveries$keepsake$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La poche du pull'
  @override
  String get name => 'La poche du pull';

  /// fr: 'Dans la poche, un plan colorié donne au trajet le nom de « chemin long ». Ta mère l’avait dessiné pour que tu ne comptes pas les jours de son absence.'
  @override
  String get text => 'Dans la poche, un plan colorié donne au trajet le nom de « chemin long ». Ta mère l’avait dessiné pour que tu ne comptes pas les jours de son absence.';
}

// Path: stories.forest.discoveries.cross
class Translations$stories$forest$discoveries$cross$fr with DiscoveryText {
  Translations$stories$forest$discoveries$cross$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Traverser les pierres'
  @override
  String get name => 'Traverser les pierres';

  /// fr: 'Tu rejoins la rive sèche. L’Ombre, restée sur l’îlot, agite le bras de ta mère.'
  @override
  String get text => 'Tu rejoins la rive sèche. L’Ombre, restée sur l’îlot, agite le bras de ta mère.';

  /// fr: 'Le registre nomme les arbres sûrs. Le panneau traduit leurs initiales.'
  @override
  String? get hint => 'Le registre nomme les arbres sûrs. Le panneau traduit leurs initiales.';
}

// Path: stories.forest.discoveries.whistle
class Translations$stories$forest$discoveries$whistle$fr with DiscoveryText {
  Translations$stories$forest$discoveries$whistle$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le sifflet de la garde'
  @override
  String get name => 'Le sifflet de la garde';

  /// fr: 'Le son d’essai vient de l’autre rive avant même que tu souffles. Tu rempoches le sifflet.'
  @override
  String get text => 'Le son d’essai vient de l’autre rive avant même que tu souffles. Tu rempoches le sifflet.';
}

// Path: stories.forest.discoveries.bark
class Translations$stories$forest$discoveries$bark$fr with DiscoveryText {
  Translations$stories$forest$discoveries$bark$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Lire les entailles'
  @override
  String get name => 'Lire les entailles';

  /// fr: 'Enfant, tu traçais toujours le trait le plus bas. Sur le premier arbre, il est à l’est. Sur le deuxième au nord. Sur le troisième à l’ouest. Les marques hautes sont fraîches.'
  @override
  String get text => 'Enfant, tu traçais toujours le trait le plus bas. Sur le premier arbre, il est à l’est. Sur le deuxième au nord. Sur le troisième à l’ouest. Les marques hautes sont fraîches.';
}

// Path: stories.forest.discoveries.call
class Translations$stories$forest$discoveries$call$fr with DiscoveryText {
  Translations$stories$forest$discoveries$call$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Répondre au bois'
  @override
  String get name => 'Répondre au bois';

  /// fr: 'Ton sifflet couvre la fausse voix. Un vol de geais s’élève au-dessus de la vigie.'
  @override
  String get text => 'Ton sifflet couvre la fausse voix. Un vol de geais s’élève au-dessus de la vigie.';

  /// fr: 'Le sifflet de garde a roulé près du gué.'
  @override
  String? get hint => 'Le sifflet de garde a roulé près du gué.';
}

// Path: stories.forest.discoveries.bearings
class Translations$stories$forest$discoveries$bearings$fr with DiscoveryText {
  Translations$stories$forest$discoveries$bearings$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Orienter les jalons'
  @override
  String get name => 'Orienter les jalons';

  /// fr: 'Les trois flèches alignées montrent une échelle dans les branches.'
  @override
  String get text => 'Les trois flèches alignées montrent une échelle dans les branches.';

  /// fr: 'La hauteur des entailles te dit à quelles marques te fier.'
  @override
  String? get hint => 'La hauteur des entailles te dit à quelles marques te fier.';
}

// Path: stories.forest.discoveries.threshold
class Translations$stories$forest$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$forest$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le son de la vieille bouée'
  @override
  String get name => 'Le son de la vieille bouée';

  /// fr: 'La réponse au sifflet vient de plus loin que la vigie. Tu reconnais la cloche du bac de ton enfance, au-delà d’un rideau de branches. Le quai reste à sec quelques heures chaque année.'
  @override
  String get text =>
      'La réponse au sifflet vient de plus loin que la vigie. Tu reconnais la cloche du bac de ton enfance, au-delà d’un rideau de branches. Le quai reste à sec quelques heures chaque année.';

  /// fr: 'Couvre la fausse voix avec le sifflet de la garde.'
  @override
  String? get hint => 'Couvre la fausse voix avec le sifflet de la garde.';
}

// Path: stories.forest.discoveries.scope
class Translations$stories$forest$discoveries$scope$fr with DiscoveryText {
  Translations$stories$forest$discoveries$scope$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lunette'
  @override
  String get name => 'La lunette';

  /// fr: 'Dans la clairière, l’Ombre se tient au pied du bouleau. Le sentier de retour passe au cèdre, puis à l’aulne. Le bouleau doit rester à ta gauche, hors du chemin.'
  @override
  String get text => 'Dans la clairière, l’Ombre se tient au pied du bouleau. Le sentier de retour passe au cèdre, puis à l’aulne. Le bouleau doit rester à ta gauche, hors du chemin.';
}

// Path: stories.forest.discoveries.tally
class Translations$stories$forest$discoveries$tally$fr with DiscoveryText {
  Translations$stories$forest$discoveries$tally$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les coches du chambranle'
  @override
  String get name => 'Les coches du chambranle';

  /// fr: 'Deux tailles s’arrêtent au même jour, la tienne et celle d’un garçon nommé Adrian. La seconde marque est plus basse d’une main. L’écriture de ta mère tremble sur le deuxième prénom.'
  @override
  String get text =>
      'Deux tailles s’arrêtent au même jour, la tienne et celle d’un garçon nommé Adrian. La seconde marque est plus basse d’une main. L’écriture de ta mère tremble sur le deuxième prénom.';
}

// Path: stories.forest.discoveries.final
class Translations$stories$forest$discoveries$final$fr with DiscoveryText {
  Translations$stories$forest$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rejoindre la voix'
  @override
  String get name => 'Rejoindre la voix';

  /// fr: 'Tu passes derrière l’Ombre sans froisser une feuille. La voix qui t’appelle est maintenant toute proche.'
  @override
  String get text => 'Tu passes derrière l’Ombre sans froisser une feuille. La voix qui t’appelle est maintenant toute proche.';

  /// fr: 'Regarde le trajet depuis la vigie, puis prends ta boussole.'
  @override
  String? get hint => 'Regarde le trajet depuis la vigie, puis prends ta boussole.';
}

// Path: stories.forest.discoveries.lure
class Translations$stories$forest$discoveries$lure$fr with DiscoveryText {
  Translations$stories$forest$discoveries$lure$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Faire sonner la cloche'
  @override
  String get name => 'Faire sonner la cloche';

  /// fr: 'Le battant pend de nouveau dans la cloche de l’if. Tu tires sur la lanière. Le son part vers la rivière. L’Ombre tourne la tête vers l’eau, comme la nuit de la crue, et s’éloigne du sentier.'
  @override
  String get text =>
      'Le battant pend de nouveau dans la cloche de l’if. Tu tires sur la lanière. Le son part vers la rivière. L’Ombre tourne la tête vers l’eau, comme la nuit de la crue, et s’éloigne du sentier.';

  /// fr: 'La cloche de l’if n’a plus de battant. Il en pendait un au départ du sentier, et il faudrait de quoi l’attacher.'
  @override
  String? get hint => 'La cloche de l’if n’a plus de battant. Il en pendait un au départ du sentier, et il faudrait de quoi l’attacher.';
}

// Path: stories.forest.discoveries.ferry
class Translations$stories$forest$discoveries$ferry$fr with DiscoveryText {
  Translations$stories$forest$discoveries$ferry$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Interroger la passeuse'
  @override
  String get name => 'Interroger la passeuse';

  /// fr: 'La passeuse a ramené les deux enfants. L’Ombre est restée dans la barque et la garde l’a éloignée en faisant sonner la cloche depuis la rive. Une inscription de niveau survit sous la peinture du quai.'
  @override
  String get text =>
      'La passeuse a ramené les deux enfants. L’Ombre est restée dans la barque et la garde l’a éloignée en faisant sonner la cloche depuis la rive. Une inscription de niveau survit sous la peinture du quai.';
}

// Path: stories.forest.discoveries.passenger
class Translations$stories$forest$discoveries$passenger$fr with DiscoveryText {
  Translations$stories$forest$discoveries$passenger$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le second enfant'
  @override
  String get name => 'Le second enfant';

  /// fr: 'La passeuse lâche la corde. « Adrian. C’était donc lui. » Elle regarde la place vide à l’avant. « Je l’ai laissé sur le quai en croyant que quelqu’un viendrait. »'
  @override
  String get text => 'La passeuse lâche la corde. « Adrian. C’était donc lui. » Elle regarde la place vide à l’avant. « Je l’ai laissé sur le quai en croyant que quelqu’un viendrait. »';

  /// fr: 'La passeuse ne connaît pas le nom du second enfant. Les tailles notées à la vigie pourraient le lui rendre.'
  @override
  String? get hint => 'La passeuse ne connaît pas le nom du second enfant. Les tailles notées à la vigie pourraient le lui rendre.';
}

// Path: stories.forest.discoveries.depth
class Translations$stories$forest$discoveries$depth$fr with DiscoveryText {
  Translations$stories$forest$discoveries$depth$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les repères de niveau'
  @override
  String get name => 'Les repères de niveau';

  /// fr: 'Pour suivre les hauteurs d’eau, la garde transvasait du sable entre deux récipients étalons. A en contient sept mesures et B cinq. Au trait du jour, il en faut deux dans A.'
  @override
  String get text => 'Pour suivre les hauteurs d’eau, la garde transvasait du sable entre deux récipients étalons. A en contient sept mesures et B cinq. Au trait du jour, il en faut deux dans A.';
}

// Path: stories.forest.discoveries.vest
class Translations$stories$forest$discoveries$vest$fr with DiscoveryText {
  Translations$stories$forest$discoveries$vest$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le gilet du poteau'
  @override
  String get name => 'Le gilet du poteau';

  /// fr: 'Un petit gilet de sauvetage jaune sèche sur un poteau d’amarrage. À l’intérieur du col, un prénom a été écrit au feutre puis passé à l’eau de Javel. On ne lit plus que la fin : « …rian ».'
  @override
  String get text =>
      'Un petit gilet de sauvetage jaune sèche sur un poteau d’amarrage. À l’intérieur du col, un prénom a été écrit au feutre puis passé à l’eau de Javel. On ne lit plus que la fin : « …rian ».';
}

// Path: stories.forest.discoveries.level
class Translations$stories$forest$discoveries$level$fr with DiscoveryText {
  Translations$stories$forest$discoveries$level$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Reconstituer la cote'
  @override
  String get name => 'Reconstituer la cote';

  /// fr: 'Le niveau fait sortir un ancien flotteur de la rainure. Sur le bois, trois couleurs de balise ont survécu à la crue.'
  @override
  String get text => 'Le niveau fait sortir un ancien flotteur de la rainure. Sur le bois, trois couleurs de balise ont survécu à la crue.';

  /// fr: 'Les repères sur le quai indiquent les capacités et la cote du jour.'
  @override
  String? get hint => 'Les repères sur le quai indiquent les capacités et la cote du jour.';
}

// Path: stories.forest.discoveries.wind
class Translations$stories$forest$discoveries$wind$fr with DiscoveryText {
  Translations$stories$forest$discoveries$wind$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le carnet des vents'
  @override
  String get name => 'Le carnet des vents';

  /// fr: 'Les arbres à écorce blanche aiment le nord, les arbres aux feuilles rondes l’ouest. Ceux qui gardent leurs aiguilles préfèrent l’est. La garde a classé ses semis dans ce même ordre.'
  @override
  String get text =>
      'Les arbres à écorce blanche aiment le nord, les arbres aux feuilles rondes l’ouest. Ceux qui gardent leurs aiguilles préfèrent l’est. La garde a classé ses semis dans ce même ordre.';
}

// Path: stories.forest.discoveries.seed
class Translations$stories$forest$discoveries$seed$fr with DiscoveryText {
  Translations$stories$forest$discoveries$seed$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les plaques de semis'
  @override
  String get name => 'Les plaques de semis';

  /// fr: 'Aulne porte des feuilles rondes, cèdre garde ses aiguilles et bouleau a l’écorce blanche. Les pots sont rangés aulne, bouleau, cèdre, de gauche à droite.'
  @override
  String get text => 'Aulne porte des feuilles rondes, cèdre garde ses aiguilles et bouleau a l’écorce blanche. Les pots sont rangés aulne, bouleau, cèdre, de gauche à droite.';
}

// Path: stories.forest.discoveries.seedling
class Translations$stories$forest$discoveries$seedling$fr with DiscoveryText {
  Translations$stories$forest$discoveries$seedling$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La silhouette en pousses'
  @override
  String get name => 'La silhouette en pousses';

  /// fr: 'Quelqu’un a repiqué les pousses en forme d’enfant, les bras le long du corps. À la place du cœur, un fil rouge est noué à un tuteur. La terre a été tassée par de petites mains.'
  @override
  String get text => 'Quelqu’un a repiqué les pousses en forme d’enfant, les bras le long du corps. À la place du cœur, un fil rouge est noué à un tuteur. La terre a été tassée par de petites mains.';
}

// Path: stories.forest.discoveries.plant
class Translations$stories$forest$discoveries$plant$fr with DiscoveryText {
  Translations$stories$forest$discoveries$plant$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Replacer les girouettes'
  @override
  String get name => 'Replacer les girouettes';

  /// fr: 'Chaque girouette tourne vers sa fenêtre. Une allée hors d’eau se dessine derrière la pépinière et conduit à l’ancien refuge.'
  @override
  String get text => 'Chaque girouette tourne vers sa fenêtre. Une allée hors d’eau se dessine derrière la pépinière et conduit à l’ancien refuge.';

  /// fr: 'Les feuilles et les écorces permettent de croiser le carnet et les étiquettes.'
  @override
  String? get hint => 'Les feuilles et les écorces permettent de croiser le carnet et les étiquettes.';
}

// Path: stories.forest.discoveries.restore
class Translations$stories$forest$discoveries$restore$fr with DiscoveryText {
  Translations$stories$forest$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Poser le flotteur contre la vitre'
  @override
  String get name => 'Poser le flotteur contre la vitre';

  /// fr: 'Le bas du flotteur épouse la marque de crue. À cette hauteur, la vague gravée dans le bois rejoint un trait de crayon derrière la vitre. Ta mère a contourné le bassin par l’If creux. Au bout du trait, elle a dessiné sa petite cloche.'
  @override
  String get text =>
      'Le bas du flotteur épouse la marque de crue. À cette hauteur, la vague gravée dans le bois rejoint un trait de crayon derrière la vitre. Ta mère a contourné le bassin par l’If creux. Au bout du trait, elle a dessiné sa petite cloche.';

  /// fr: 'Le niveau de la station des vents libère le flotteur.'
  @override
  String? get hint => 'Le niveau de la station des vents libère le flotteur.';
}

// Path: stories.forest.discoveries.heights
class Translations$stories$forest$discoveries$heights$fr with DiscoveryText {
  Translations$stories$forest$discoveries$heights$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les tailles sur la porte'
  @override
  String get name => 'Les tailles sur la porte';

  /// fr: 'Quand tu as enfin dépassé le premier trait, ta mère a dessiné au-dessus une vague minuscule. « On grandit aussi quand on ne regarde pas », a-t-elle écrit.'
  @override
  String get text => 'Quand tu as enfin dépassé le premier trait, ta mère a dessiné au-dessus une vague minuscule. « On grandit aussi quand on ne regarde pas », a-t-elle écrit.';
}

// Path: stories.forest.discoveries.strap
class Translations$stories$forest$discoveries$strap$fr with DiscoveryText {
  Translations$stories$forest$discoveries$strap$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lanière au clou'
  @override
  String get name => 'La lanière au clou';

  /// fr: 'Une lanière de cuir pend à un clou, nouée en boucle. Elle a la largeur exacte d’un battant de cloche. Le cuir est usé à l’endroit où une main tirait.'
  @override
  String get text => 'Une lanière de cuir pend à un clou, nouée en boucle. Elle a la largeur exacte d’un battant de cloche. Le cuir est usé à l’endroit où une main tirait.';
}

// Path: stories.forest.witnesses.final
class Translations$stories$forest$witnesses$final$fr with WitnessText {
  Translations$stories$forest$witnesses$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’Ombre'
  @override
  String get name => 'L’Ombre';

  /// fr: 'Quelque chose tourne la tête dans le creux de l’if.'
  @override
  String get aside => 'Quelque chose tourne la tête dans le creux de l’if.';

  /// fr: 'Jason… Tu reconnais le son de cette cloche ?'
  @override
  String get greeting => 'Jason… Tu reconnais le son de cette cloche ?';
}

// Path: stories.forest.witnesses.ferry
class Translations$stories$forest$witnesses$ferry$fr with WitnessText {
  Translations$stories$forest$witnesses$ferry$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La passeuse'
  @override
  String get name => 'La passeuse';

  /// fr: 'Depuis la crue, je laisse toujours une place vide à l’avant.'
  @override
  String get aside => 'Depuis la crue, je laisse toujours une place vide à l’avant.';

  /// fr: 'Les deux enfants sont remontés dans ma barque. Cette chose y était encore. C’est la cloche de la garde qui l’a attirée sur la rive. Regarde sous la vieille peinture du quai.'
  @override
  String get greeting =>
      'Les deux enfants sont remontés dans ma barque. Cette chose y était encore. C’est la cloche de la garde qui l’a attirée sur la rive. Regarde sous la vieille peinture du quai.';
}

// Path: stories.forest.puzzles.cross
class Translations$stories$forest$puzzles$cross$fr with PuzzleText {
  Translations$stories$forest$puzzles$cross$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Traverse en passant par les deux balises du registre dans le bon ordre. Évite la troisième.'
  @override
  String get prompt => 'Traverse en passant par les deux balises du registre dans le bon ordre. Évite la troisième.';

  @override
  List<String> get labels => [
    'Nord',
    'Est',
    'Sud',
    'Ouest',
  ];
}

// Path: stories.forest.puzzles.bearings
class Translations$stories$forest$puzzles$bearings$fr with PuzzleText {
  Translations$stories$forest$puzzles$bearings$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Pointe chaque jalon vers l’entaille que tu traçais enfant sur son arbre. Une même corde les relie : quand l’un tourne d’un quart, ses voisins reculent d’autant.'
  @override
  String get prompt => 'Pointe chaque jalon vers l’entaille que tu traçais enfant sur son arbre. Une même corde les relie : quand l’un tourne d’un quart, ses voisins reculent d’autant.';

  @override
  List<String> get labels => [
    'Arbre 1',
    'Arbre 2',
    'Arbre 3',
  ];
}

// Path: stories.forest.puzzles.final
class Translations$stories$forest$puzzles$final$fr with PuzzleText {
  Translations$stories$forest$puzzles$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rentre en suivant l’ordre aperçu dans la lunette, sans toucher la balise de l’Ombre.'
  @override
  String get prompt => 'Rentre en suivant l’ordre aperçu dans la lunette, sans toucher la balise de l’Ombre.';

  @override
  List<String> get labels => [
    'Nord',
    'Est',
    'Sud',
    'Ouest',
  ];
}

// Path: stories.forest.puzzles.ferry
class Translations$stories$forest$puzzles$ferry$fr with PuzzleText {
  Translations$stories$forest$puzzles$ferry$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La passeuse a fait le voyage pendant la crue. Découvre qui a attiré l’Ombre loin des enfants.'
  @override
  String get prompt => 'La passeuse a fait le voyage pendant la crue. Découvre qui a attiré l’Ombre loin des enfants.';

  @override
  List<String> get labels => [
    'Combien de gilets ?',
    'D’où venait la cloche ?',
    'Qui gardait la barque ?',
  ];
  @override
  List<String>? get positions => [
    'Le plus jeune garçon',
    'La garde depuis la berge',
    'La passeuse dans la barque',
  ];
  @override
  List<String>? get replies => [
    '« Deux gilets pour deux gamins, toi et le petit qui parlait peu. Je les ai comptés au départ et à l’arrivée. Pourtant la barque ne remontait pas dans l’eau. »',
    '« De la berge. La garde agitait son bras au bout du quai. J’ai vu la chose dans le fond de ma barque tourner la tête puis plonger vers elle. »',
    '« Moi. Je tenais encore la corde quand les garçons ont eu pied. Le fond de la barque sentait déjà la terre mouillée. »',
  ];
}

// Path: stories.forest.puzzles.passenger
class Translations$stories$forest$puzzles$passenger$fr with PuzzleText {
  Translations$stories$forest$puzzles$passenger$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La passeuse n’a jamais su le nom du second enfant. Rapproche son souvenir des tailles notées à la vigie.'
  @override
  String get prompt => 'La passeuse n’a jamais su le nom du second enfant. Rapproche son souvenir des tailles notées à la vigie.';

  @override
  List<String> get labels => [
    'À quoi ressemblait le petit ?',
    'Que tenait-il ?',
    'Qui l’attendait au quai ?',
  ];
  @override
  List<String>? get positions => [
    'Le petit garçon était le fils de la passeuse.',
    'Le petit garçon était Adrian.',
    'Le petit garçon, c’était toi.',
  ];
  @override
  List<String>? get replies => [
    '« Plus petit que toi d’une main. Il ne parlait pas, il écoutait l’eau. »',
    '« Une bobine de fil rouge. Il en avait noué un bout à ton poignet pour ne pas te perdre. »',
    '« Personne. Ta mère devait revenir le chercher. »',
  ];
}

// Path: stories.forest.puzzles.level
class Translations$stories$forest$puzzles$level$fr with PuzzleText {
  Translations$stories$forest$puzzles$level$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Place exactement deux mesures dans A, comme sur le quai.'
  @override
  String get prompt => 'Place exactement deux mesures dans A, comme sur le quai.';

  @override
  List<String> get labels => [
    'Remplir A',
    'Remplir B',
    'Vider A',
    'Vider B',
    'A vers B',
    'B vers A',
  ];
}

// Path: stories.forest.puzzles.plant
class Translations$stories$forest$puzzles$plant$fr with PuzzleText {
  Translations$stories$forest$puzzles$plant$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Oriente chaque girouette selon l’espèce de son pot. Une tringle rouillée les relie : quand l’une avance d’un quart de tour, ses voisines reculent d’autant.'
  @override
  String get prompt => 'Oriente chaque girouette selon l’espèce de son pot. Une tringle rouillée les relie : quand l’une avance d’un quart de tour, ses voisines reculent d’autant.';

  @override
  List<String> get labels => [
    'Aulne',
    'Bouleau',
    'Cèdre',
  ];
}

// Path: stories.noir.rooms.alley
class Translations$stories$noir$rooms$alley$fr with RoomText {
  Translations$stories$noir$rooms$alley$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ruelle des Ormes'
  @override
  String get name => 'Ruelle des Ormes';

  /// fr: 'La pluie efface peu à peu la silhouette tracée à la craie, là où Rose est tombée. Deux policiers attendent sous le réverbère.'
  @override
  String get description => 'La pluie efface peu à peu la silhouette tracée à la craie, là où Rose est tombée. Deux policiers attendent sous le réverbère.';
}

// Path: stories.noir.rooms.office
class Translations$stories$noir$rooms$office$fr with RoomText {
  Translations$stories$noir$rooms$office$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Bureau du détective'
  @override
  String get name => 'Bureau du détective';

  /// fr: 'L’eau du chapeau goutte sur le sous-main. À travers le plan mural, tu entends grincer les roues du tram.'
  @override
  String get description => 'L’eau du chapeau goutte sur le sous-main. À travers le plan mural, tu entends grincer les roues du tram.';
}

// Path: stories.noir.rooms.kitchen
class Translations$stories$noir$rooms$kitchen$fr with RoomText {
  Translations$stories$noir$rooms$kitchen$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cuisine de Rose'
  @override
  String get name => 'Cuisine de Rose';

  /// fr: 'Le couvert est mis pour deux. Une tartine a brûlé sur une seule face. Derrière toi, le tram silencieux repasse à la fenêtre.'
  @override
  String get description => 'Le couvert est mis pour deux. Une tartine a brûlé sur une seule face. Derrière toi, le tram silencieux repasse à la fenêtre.';
}

// Path: stories.noir.rooms.bedroom
class Translations$stories$noir$rooms$bedroom$fr with RoomText {
  Translations$stories$noir$rooms$bedroom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Chambre de Rose'
  @override
  String get name => 'Chambre de Rose';

  /// fr: 'Des bandes de papier blanc sèchent sur un fil. Un pot de violettes occupe la place de l’oreiller.'
  @override
  String get description => 'Des bandes de papier blanc sèchent sur un fil. Un pot de violettes occupe la place de l’oreiller.';
}

// Path: stories.noir.rooms.landing
class Translations$stories$noir$rooms$landing$fr with RoomText {
  Translations$stories$noir$rooms$landing$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Palier d’en face'
  @override
  String get name => 'Palier d’en face';

  /// fr: 'Un éclair blanchit les marches. Les plombs sautent. À chaque grondement, une nouvelle photo glisse sous la porte.'
  @override
  String get description => 'Un éclair blanchit les marches. Les plombs sautent. À chaque grondement, une nouvelle photo glisse sous la porte.';
}

// Path: stories.noir.rooms.bathroom
class Translations$stories$noir$rooms$bathroom$fr with RoomText {
  Translations$stories$noir$rooms$bathroom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Salle d’eau'
  @override
  String get name => 'Salle d’eau';

  /// fr: 'Le robinet goutte dans la baignoire. Au-dessus, un uniforme de police sèche sur un cintre. Ses boutons ont laissé cinq entailles dans le plâtre.'
  @override
  String get description => 'Le robinet goutte dans la baignoire. Au-dessus, un uniforme de police sèche sur un cintre. Ses boutons ont laissé cinq entailles dans le plâtre.';
}

// Path: stories.noir.rooms.depot
class Translations$stories$noir$rooms$depot$fr with RoomText {
  Translations$stories$noir$rooms$depot$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Dépôt · la veille'
  @override
  String get name => 'Dépôt · la veille';

  /// fr: 'Le tram repose sur ses cales. Rose, bien vivante, inscrit des heures dans un carnet. Un garçon attend dans la dernière voiture.'
  @override
  String get description => 'Le tram repose sur ses cales. Rose, bien vivante, inscrit des heures dans un carnet. Un garçon attend dans la dernière voiture.';
}

// Path: stories.noir.rooms.darkroom
class Translations$stories$noir$rooms$darkroom$fr with RoomText {
  Translations$stories$noir$rooms$darkroom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Chambre noire · la veille'
  @override
  String get name => 'Chambre noire · la veille';

  /// fr: 'Les bacs portent des traits en relief pour travailler dans l’obscurité. Une épreuve à moitié développée affleure dans le dernier bain.'
  @override
  String get description => 'Les bacs portent des traits en relief pour travailler dans l’obscurité. Une épreuve à moitié développée affleure dans le dernier bain.';
}

// Path: stories.noir.rooms.junction
class Translations$stories$noir$rooms$junction$fr with RoomText {
  Translations$stories$noir$rooms$junction$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Aiguillage · la veille'
  @override
  String get name => 'Aiguillage · la veille';

  /// fr: 'Le dernier tram est prêt à partir. Les leviers actionnent de petites cloches dont chaque timbre annonce une manœuvre.'
  @override
  String get description => 'Le dernier tram est prêt à partir. Les leviers actionnent de petites cloches dont chaque timbre annonce une manœuvre.';
}

// Path: stories.noir.rooms.studio
class Translations$stories$noir$rooms$studio$fr with RoomText {
  Translations$stories$noir$rooms$studio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Atelier de Rose · la veille'
  @override
  String get name => 'Atelier de Rose · la veille';

  /// fr: 'Tu te tiens derrière la chambre photographique, à la place du photographe. Dans son viseur, la pluie n’est jamais tombée.'
  @override
  String get description => 'Tu te tiens derrière la chambre photographique, à la place du photographe. Dans son viseur, la pluie n’est jamais tombée.';
}

// Path: stories.noir.discoveries.blanc
class Translations$stories$noir$discoveries$blanc$fr with DiscoveryText {
  Translations$stories$noir$discoveries$blanc$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler à Blanc'
  @override
  String get name => 'Parler à Blanc';

  /// fr: '« Rose gardait chaque minute de sa vie en photo. Un peu triste, non ? » Blanc range le portrait qu’il disait n’avoir jamais vu. Dans ton carnet, tu écris son nom au crayon.'
  @override
  String get text => '« Rose gardait chaque minute de sa vie en photo. Un peu triste, non ? » Blanc range le portrait qu’il disait n’avoir jamais vu. Dans ton carnet, tu écris son nom au crayon.';
}

// Path: stories.noir.discoveries.lieutenant
class Translations$stories$noir$discoveries$lieutenant$fr with DiscoveryText {
  Translations$stories$noir$discoveries$lieutenant$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au lieutenant'
  @override
  String get name => 'Parler au lieutenant';

  /// fr: 'Le lieutenant tient la porte du 17. Un tram vient de dérailler, dit un gamin en courant. « Il me faut une adresse confirmée par le central. Ma radio est noyée. »'
  @override
  String get text => 'Le lieutenant tient la porte du 17. Un tram vient de dérailler, dit un gamin en courant. « Il me faut une adresse confirmée par le central. Ma radio est noyée. »';
}

// Path: stories.noir.discoveries.ticket
class Translations$stories$noir$discoveries$ticket$fr with DiscoveryText {
  Translations$stories$noir$discoveries$ticket$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le billet mouillé'
  @override
  String get name => 'Le billet mouillé';

  /// fr: 'Sur le ticket de Rose, le composteur a percé trois dessins. Un orme, un pont, une cloche. Au verso, son écriture fine indique « le dernier arrêt avant le dépôt ».'
  @override
  String get text => 'Sur le ticket de Rose, le composteur a percé trois dessins. Un orme, un pont, une cloche. Au verso, son écriture fine indique « le dernier arrêt avant le dépôt ».';
}

// Path: stories.noir.discoveries.show
class Translations$stories$noir$discoveries$show$fr with DiscoveryText {
  Translations$stories$noir$discoveries$show$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Présenter la preuve'
  @override
  String get name => 'Présenter la preuve';

  /// fr: 'Blanc pâlit devant le numéro de l’insigne. Au bord de son parapluie, une goutte s’arrête en pleine chute.'
  @override
  String get text => 'Blanc pâlit devant le numéro de l’insigne. Au bord de son parapluie, une goutte s’arrête en pleine chute.';

  /// fr: 'Il faut son insigne et la chronologie des clichés.'
  @override
  String? get hint => 'Il faut son insigne et la chronologie des clichés.';
}

// Path: stories.noir.discoveries.alibi
class Translations$stories$noir$discoveries$alibi$fr with DiscoveryText {
  Translations$stories$noir$discoveries$alibi$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Confronter la version de Blanc'
  @override
  String get name => 'Confronter la version de Blanc';

  /// fr: 'Blanc cesse de sourire. « Vous ne prouverez jamais qui tenait l’appareil. » Il glisse le portrait dans sa poche intérieure, contre la doublure où l’insigne n’est plus.'
  @override
  String get text => 'Blanc cesse de sourire. « Vous ne prouverez jamais qui tenait l’appareil. » Il glisse le portrait dans sa poche intérieure, contre la doublure où l’insigne n’est plus.';

  /// fr: 'Avant de contredire Blanc, il faut lire les horloges des négatifs.'
  @override
  String? get hint => 'Avant de contredire Blanc, il faut lire les horloges des négatifs.';
}

// Path: stories.noir.discoveries.map
class Translations$stories$noir$discoveries$map$fr with DiscoveryText {
  Translations$stories$noir$discoveries$map$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Consulter le plan'
  @override
  String get name => 'Consulter le plan';

  /// fr: 'La ligne fait la boucle Ormes → Pont → Cloches → Dépôt. Au Pont se trouve le théâtre. Aux Cloches, la halle. Le central identifie les arrêts par leur bâtiment.'
  @override
  String get text => 'La ligne fait la boucle Ormes → Pont → Cloches → Dépôt. Au Pont se trouve le théâtre. Aux Cloches, la halle. Le central identifie les arrêts par leur bâtiment.';
}

// Path: stories.noir.discoveries.phone
class Translations$stories$noir$discoveries$phone$fr with DiscoveryText {
  Translations$stories$noir$discoveries$phone$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Appeler le central'
  @override
  String get name => 'Appeler le central';

  /// fr: '« Halle des Cloches, c’est reçu. » Par la fenêtre, tu vois le lieutenant partir aider les voyageurs. La porte du 17 reste entrouverte.'
  @override
  String get text => '« Halle des Cloches, c’est reçu. » Par la fenêtre, tu vois le lieutenant partir aider les voyageurs. La porte du 17 reste entrouverte.';

  /// fr: 'Écoute le lieutenant puis rapproche le billet du plan.'
  @override
  String? get hint => 'Écoute le lieutenant puis rapproche le billet du plan.';
}

// Path: stories.noir.discoveries.torch
class Translations$stories$noir$discoveries$torch$fr with DiscoveryText {
  Translations$stories$noir$discoveries$torch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La torche vide'
  @override
  String get name => 'La torche vide';

  /// fr: 'Dans ton tiroir, une torche qui cliquette à vide. Rose l’avait rapportée après une promenade sur le lac.'
  @override
  String get text => 'Dans ton tiroir, une torche qui cliquette à vide. Rose l’avait rapportée après une promenade sur le lac.';
}

// Path: stories.noir.discoveries.clip
class Translations$stories$noir$discoveries$clip$fr with DiscoveryText {
  Translations$stories$noir$discoveries$clip$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le trombone'
  @override
  String get name => 'Le trombone';

  /// fr: 'Un trombone rouge pince le coin d’une photo de classe glissée dans le cadre, au-dessus du classeur. Quelqu’un a découpé le visage de l’enfant tout à droite. Tu gardes le trombone.'
  @override
  String get text =>
      'Un trombone rouge pince le coin d’une photo de classe glissée dans le cadre, au-dessus du classeur. Quelqu’un a découpé le visage de l’enfant tout à droite. Tu gardes le trombone.';
}

// Path: stories.noir.discoveries.class
class Translations$stories$noir$discoveries$class$fr with DiscoveryText {
  Translations$stories$noir$discoveries$class$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cadre au-dessus du classeur'
  @override
  String get name => 'Le cadre au-dessus du classeur';

  /// fr: 'Sans son trombone, la photo glisse hors du cadre. Cinq enfants sourient autour d’un trou net, découpé au ras du col. Au dos, six prénoms au crayon. Le dernier a été gommé jusqu’à percer le papier.'
  @override
  String get text =>
      'Sans son trombone, la photo glisse hors du cadre. Cinq enfants sourient autour d’un trou net, découpé au ras du col. Au dos, six prénoms au crayon. Le dernier a été gommé jusqu’à percer le papier.';

  /// fr: 'La photo est coincée dans le cadre par un trombone.'
  @override
  String? get hint => 'La photo est coincée dans le cadre par un trombone.';
}

// Path: stories.noir.discoveries.umbrella
class Translations$stories$noir$discoveries$umbrella$fr with DiscoveryText {
  Translations$stories$noir$discoveries$umbrella$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le porte-parapluies'
  @override
  String get name => 'Le porte-parapluies';

  /// fr: 'Entre tes parapluies noirs, un petit parapluie jaune d’enfant. Il est sec, alors qu’il pleut depuis ce matin. Sur le manche, une étiquette cousue porte un A. Tu ne te rappelles pas l’avoir rangé là.'
  @override
  String get text =>
      'Entre tes parapluies noirs, un petit parapluie jaune d’enfant. Il est sec, alors qu’il pleut depuis ce matin. Sur le manche, une étiquette cousue porte un A. Tu ne te rappelles pas l’avoir rangé là.';
}

// Path: stories.noir.discoveries.cell
class Translations$stories$noir$discoveries$cell$fr with DiscoveryText {
  Translations$stories$noir$discoveries$cell$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La pile du minuteur'
  @override
  String get name => 'La pile du minuteur';

  /// fr: 'Le minuteur s’est arrêté à 18 h 12. Sa pile tient dans le creux de ta main.'
  @override
  String get text => 'Le minuteur s’est arrêté à 18 h 12. Sa pile tient dans le creux de ta main.';
}

// Path: stories.noir.discoveries.key
class Translations$stories$noir$discoveries$key$fr with DiscoveryText {
  Translations$stories$noir$discoveries$key$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ouvrir le tiroir'
  @override
  String get name => 'Ouvrir le tiroir';

  /// fr: 'Une petite clé de laiton repose dans une enveloppe adressée à « la personne qui recommence ».'
  @override
  String get text => 'Une petite clé de laiton repose dans une enveloppe adressée à « la personne qui recommence ».';
}

// Path: stories.noir.discoveries.letter
class Translations$stories$noir$discoveries$letter$fr with DiscoveryText {
  Translations$stories$noir$discoveries$letter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le dos du calendrier'
  @override
  String get name => 'Le dos du calendrier';

  /// fr: '« S’il fait encore jour, ferme les volets. La lumière blanche mange mon écriture. R. »'
  @override
  String get text => '« S’il fait encore jour, ferme les volets. La lumière blanche mange mon écriture. R. »';
}

// Path: stories.noir.discoveries.crockery
class Translations$stories$noir$discoveries$crockery$fr with DiscoveryText {
  Translations$stories$noir$discoveries$crockery$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le buffet'
  @override
  String get name => 'Le buffet';

  /// fr: 'Derrière la vitre du buffet, de la vaisselle d’enfant. Un bol, une cuillère courte, un coquetier en forme de tram. Rien n’a servi depuis longtemps. Sur le bol, quelqu’un a gratté un prénom à la pointe d’un couteau.'
  @override
  String get text =>
      'Derrière la vitre du buffet, de la vaisselle d’enfant. Un bol, une cuillère courte, un coquetier en forme de tram. Rien n’a servi depuis longtemps. Sur le bol, quelqu’un a gratté un prénom à la pointe d’un couteau.';
}

// Path: stories.noir.discoveries.door
class Translations$stories$noir$discoveries$door$fr with DiscoveryText {
  Translations$stories$noir$discoveries$door$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La porte intérieure'
  @override
  String get name => 'La porte intérieure';

  /// fr: 'La clé tourne. Une odeur de révélateur traverse le chambranle.'
  @override
  String get text => 'La clé tourne. Une odeur de révélateur traverse le chambranle.';

  /// fr: 'Rose laissait une enveloppe dans sa cuisine.'
  @override
  String? get hint => 'Rose laissait une enveloppe dans sa cuisine.';
}

// Path: stories.noir.discoveries.uv
class Translations$stories$noir$discoveries$uv$fr with DiscoveryText {
  Translations$stories$noir$discoveries$uv$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lampe violette'
  @override
  String get name => 'La lampe violette';

  /// fr: 'La petite lampe ultraviolette s’allume encore. Sur ta manche, une poussière de craie devient mauve.'
  @override
  String get text => 'La petite lampe ultraviolette s’allume encore. Sur ta manche, une poussière de craie devient mauve.';
}

// Path: stories.noir.discoveries.shutters
class Translations$stories$noir$discoveries$shutters$fr with DiscoveryText {
  Translations$stories$noir$discoveries$shutters$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Fermer les volets'
  @override
  String get name => 'Fermer les volets';

  /// fr: 'Les lames du volet se rejoignent. Le carré de jour quitte le parquet. Sur la feuille, quatre points pâles dessinent le début d’une empreinte.'
  @override
  String get text => 'Les lames du volet se rejoignent. Le carré de jour quitte le parquet. Sur la feuille, quatre points pâles dessinent le début d’une empreinte.';
}

// Path: stories.noir.discoveries.foot
class Translations$stories$noir$discoveries$foot$fr with DiscoveryText {
  Translations$stories$noir$discoveries$foot$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Éclairer le papier'
  @override
  String get name => 'Éclairer le papier';

  /// fr: 'Une empreinte fluorescente traverse la feuille et se prolonge sur le parquet. Tu la suis jusqu’au palier d’en face.'
  @override
  String get text => 'Une empreinte fluorescente traverse la feuille et se prolonge sur le parquet. Tu la suis jusqu’au palier d’en face.';

  /// fr: 'Le jour efface l’encre de Rose. Relis son calendrier.'
  @override
  String? get hint => 'Le jour efface l’encre de Rose. Relis son calendrier.';
}

// Path: stories.noir.discoveries.keepsake
class Translations$stories$noir$discoveries$keepsake$fr with DiscoveryText {
  Translations$stories$noir$discoveries$keepsake$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le petit portrait'
  @override
  String get name => 'Le petit portrait';

  /// fr: 'Sous la lumière violette, Rose a ajouté un sixième enfant sur la photo de classe. Sous les six visages, un seul mot reste lisible. « Ensemble. »'
  @override
  String get text => 'Sous la lumière violette, Rose a ajouté un sixième enfant sur la photo de classe. Sous les six visages, un seul mot reste lisible. « Ensemble. »';
}

// Path: stories.noir.discoveries.breaker
class Translations$stories$noir$discoveries$breaker$fr with DiscoveryText {
  Translations$stories$noir$discoveries$breaker$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le disjoncteur'
  @override
  String get name => 'Le disjoncteur';

  /// fr: 'Le faisceau de la torche monte jusqu’aux étiquettes. Le courant revient. Les clichés sont suspendus dans l’ordre inverse de leur prise de vue.'
  @override
  String get text => 'Le faisceau de la torche monte jusqu’aux étiquettes. Le courant revient. Les clichés sont suspendus dans l’ordre inverse de leur prise de vue.';

  /// fr: 'Le tableau est trop haut pour ta lanterne. Dans le sac, assemble la torche du bureau avec la pile du minuteur.'
  @override
  String? get hint => 'Le tableau est trop haut pour ta lanterne. Dans le sac, assemble la torche du bureau avec la pile du minuteur.';
}

// Path: stories.noir.discoveries.negatives
class Translations$stories$noir$discoveries$negatives$fr with DiscoveryText {
  Translations$stories$noir$discoveries$negatives$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La planche de négatifs'
  @override
  String get name => 'La planche de négatifs';

  /// fr: 'Sur les horloges au fond des photos, le sifflet marque 18 h 11, le parapluie à terre 18 h 12, le flash 18 h 13. Le photographe était arrivé avant l’appel.'
  @override
  String get text => 'Sur les horloges au fond des photos, le sifflet marque 18 h 11, le parapluie à terre 18 h 12, le flash 18 h 13. Le photographe était arrivé avant l’appel.';

  /// fr: 'Même avec la lanterne, il fait trop sombre pour lire les horloges. Il faudrait rétablir le courant.'
  @override
  String? get hint => 'Même avec la lanterne, il fait trop sombre pour lire les horloges. Il faudrait rétablir le courant.';
}

// Path: stories.noir.discoveries.latch
class Translations$stories$noir$discoveries$latch$fr with DiscoveryText {
  Translations$stories$noir$discoveries$latch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’anneau de la porte'
  @override
  String get name => 'L’anneau de la porte';

  /// fr: 'La poignée manque. Le trombone s’accroche à l’anneau de la tirette. La porte de la salle d’eau coulisse.'
  @override
  String get text => 'La poignée manque. Le trombone s’accroche à l’anneau de la tirette. La porte de la salle d’eau coulisse.';

  /// fr: 'Il manque une prise à cette tirette. Tu as vu de quoi faire dans le bureau.'
  @override
  String? get hint => 'Il manque une prise à cette tirette. Tu as vu de quoi faire dans le bureau.';
}

// Path: stories.noir.discoveries.threshold
class Translations$stories$noir$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$noir$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Entrer dans le négatif'
  @override
  String get name => 'Entrer dans le négatif';

  /// fr: 'Quand tu passes la main derrière le troisième cliché, tu sens un courant d’air. Au-delà du papier, le tram freine encore normalement. En traversant son cadre, tu rejoins la veille du drame. Les lieux du présent restent accessibles depuis « Lieux ».'
  @override
  String get text =>
      'Quand tu passes la main derrière le troisième cliché, tu sens un courant d’air. Au-delà du papier, le tram freine encore normalement. En traversant son cadre, tu rejoins la veille du drame. Les lieux du présent restent accessibles depuis « Lieux ».';

  /// fr: 'Il faut d’abord lire les trois négatifs.'
  @override
  String? get hint => 'Il faut d’abord lire les trois négatifs.';
}

// Path: stories.noir.discoveries.frames
class Translations$stories$noir$discoveries$frames$fr with DiscoveryText {
  Translations$stories$noir$discoveries$frames$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les cadres du palier'
  @override
  String get name => 'Les cadres du palier';

  /// fr: 'Sous le verre, Blanc a épinglé des visages découpés dans des photos de groupe. Chacun porte une étiquette et une date. Le plus petit n’en a pas. Son col marin a exactement la découpe du trou de ta photo de classe.'
  @override
  String get text =>
      'Sous le verre, Blanc a épinglé des visages découpés dans des photos de groupe. Chacun porte une étiquette et une date. Le plus petit n’en a pas. Son col marin a exactement la découpe du trou de ta photo de classe.';

  /// fr: 'Il fait trop noir pour distinguer ce qu’il y a sous le verre.'
  @override
  String? get hint => 'Il fait trop noir pour distinguer ce qu’il y a sous le verre.';
}

// Path: stories.noir.discoveries.badge
class Translations$stories$noir$discoveries$badge$fr with DiscoveryText {
  Translations$stories$noir$discoveries$badge$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La poche de poitrine'
  @override
  String get name => 'La poche de poitrine';

  /// fr: 'L’insigne porte le nom de Blanc et le matricule brodé dans la doublure de son manteau. Tu peux retourner dans la ruelle.'
  @override
  String get text => 'L’insigne porte le nom de Blanc et le matricule brodé dans la doublure de son manteau. Tu peux retourner dans la ruelle.';
}

// Path: stories.noir.discoveries.mirror
class Translations$stories$noir$discoveries$mirror$fr with DiscoveryText {
  Translations$stories$noir$discoveries$mirror$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le miroir fendu'
  @override
  String get name => 'Le miroir fendu';

  /// fr: 'Quelqu’un a gravé derrière le tain « Ici le troisième éclair prend la place du premier ». Tu essaies de te rappeler combien de fois le tonnerre a grondé.'
  @override
  String get text => 'Quelqu’un a gravé derrière le tain « Ici le troisième éclair prend la place du premier ». Tu essaies de te rappeler combien de fois le tonnerre a grondé.';
}

// Path: stories.noir.discoveries.rose
class Translations$stories$noir$discoveries$rose$fr with DiscoveryText {
  Translations$stories$noir$discoveries$rose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Interroger Rose'
  @override
  String get name => 'Interroger Rose';

  /// fr: 'Rose a écrit deux billets du même numéro. Un seul est monté dans la caisse. L’autre garde la mémoire du garçon qu’on essayait de faire disparaître. Elle te confie le passage de la chambre noire.'
  @override
  String get text =>
      'Rose a écrit deux billets du même numéro. Un seul est monté dans la caisse. L’autre garde la mémoire du garçon qu’on essayait de faire disparaître. Elle te confie le passage de la chambre noire.';
}

// Path: stories.noir.discoveries.clock
class Translations$stories$noir$discoveries$clock$fr with DiscoveryText {
  Translations$stories$noir$discoveries$clock$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La pendule du dépôt'
  @override
  String get name => 'La pendule du dépôt';

  /// fr: 'Une affiche annonce le départ à 18 h 10. Rose a tracé une flèche depuis le mot départ jusqu’au numéro du quai. Les aiguilles du dépôt ont toujours deux minutes d’avance sur le bureau du central.'
  @override
  String get text =>
      'Une affiche annonce le départ à 18 h 10. Rose a tracé une flèche depuis le mot départ jusqu’au numéro du quai. Les aiguilles du dépôt ont toujours deux minutes d’avance sur le bureau du central.';
}

// Path: stories.noir.discoveries.spool
class Translations$stories$noir$discoveries$spool$fr with DiscoveryText {
  Translations$stories$noir$discoveries$spool$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Sous le marchepied'
  @override
  String get name => 'Sous le marchepied';

  /// fr: 'Une bobine de fil rouge a roulé sous le marchepied de la dernière voiture. Le fil a été coupé net, au couteau. Sur l’étiquette, une écriture d’écolier : « À rendre à A. »'
  @override
  String get text => 'Une bobine de fil rouge a roulé sous le marchepied de la dernière voiture. Le fil a été coupé net, au couteau. Sur l’étiquette, une écriture d’écolier : « À rendre à A. »';
}

// Path: stories.noir.discoveries.jar
class Translations$stories$noir$discoveries$jar$fr with DiscoveryText {
  Translations$stories$noir$discoveries$jar$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les mesures émaillées'
  @override
  String get name => 'Les mesures émaillées';

  /// fr: 'Rose a laissé deux mesures, A de cinq unités et B de trois. Il faut exactement quatre unités dans A pour libérer le film sans noyer le petit bord où figure le quai. Le reste peut retourner au réservoir.'
  @override
  String get text =>
      'Rose a laissé deux mesures, A de cinq unités et B de trois. Il faut exactement quatre unités dans A pour libérer le film sans noyer le petit bord où figure le quai. Le reste peut retourner au réservoir.';
}

// Path: stories.noir.discoveries.bath
class Translations$stories$noir$discoveries$bath$fr with DiscoveryText {
  Translations$stories$noir$discoveries$bath$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Préparer le bain'
  @override
  String get name => 'Préparer le bain';

  /// fr: 'Dans le bain juste dosé, une deuxième rangée de fenêtres sort de l’ombre. Tu emportes une plaque de contact gondolée.'
  @override
  String get text => 'Dans le bain juste dosé, une deuxième rangée de fenêtres sort de l’ombre. Tu emportes une plaque de contact gondolée.';

  /// fr: 'Les mesures émaillées donnent les contenances et la dose.'
  @override
  String? get hint => 'Les mesures émaillées donnent les contenances et la dose.';
}

// Path: stories.noir.discoveries.caption
class Translations$stories$noir$discoveries$caption$fr with DiscoveryText {
  Translations$stories$noir$discoveries$caption$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Légende du tirage'
  @override
  String get name => 'Légende du tirage';

  /// fr: '« La plaque est numérotée à l’envers du photographe, dans le sens du spectateur. Les cases 1 à 8 se lisent de gauche à droite. La neuvième laisse passer la lumière. »'
  @override
  String get text => '« La plaque est numérotée à l’envers du photographe, dans le sens du spectateur. Les cases 1 à 8 se lisent de gauche à droite. La neuvième laisse passer la lumière. »';
}

// Path: stories.noir.discoveries.signals
class Translations$stories$noir$discoveries$signals$fr with DiscoveryText {
  Translations$stories$noir$discoveries$signals$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le code des cloches'
  @override
  String get name => 'Le code des cloches';

  /// fr: 'Chaque quai a sa sonnerie : un coup bref pour les Ormes, deux coups rapprochés pour le Pont, un coup long pour les Cloches. Près du levier, la dernière bande de papier porte un long, un bref, puis deux coups rapprochés.'
  @override
  String get text =>
      'Chaque quai a sa sonnerie : un coup bref pour les Ormes, deux coups rapprochés pour le Pont, un coup long pour les Cloches. Près du levier, la dernière bande de papier porte un long, un bref, puis deux coups rapprochés.';
}

// Path: stories.noir.discoveries.dispatch
class Translations$stories$noir$discoveries$dispatch$fr with DiscoveryText {
  Translations$stories$noir$discoveries$dispatch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Corriger la feuille de marche'
  @override
  String get name => 'Corriger la feuille de marche';

  /// fr: 'Le dernier tram suit tes aiguilles et rentre au dépôt. Sur la feuille de marche, l’encre fait apparaître un arrêt qui n’existait plus. Le studio de Rose se tient juste en face.'
  @override
  String get text => 'Le dernier tram suit tes aiguilles et rentre au dépôt. Sur la feuille de marche, l’encre fait apparaître un arrêt qui n’existait plus. Le studio de Rose se tient juste en face.';

  /// fr: 'Lis le code des cloches, puis la bande de l’aiguillage : elle donne l’ordre des quais.'
  @override
  String? get hint => 'Lis le code des cloches, puis la bande de l’aiguillage : elle donne l’ordre des quais.';
}

// Path: stories.noir.discoveries.camera
class Translations$stories$noir$discoveries$camera$fr with DiscoveryText {
  Translations$stories$noir$discoveries$camera$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La chambre photographique'
  @override
  String get name => 'La chambre photographique';

  /// fr: 'Tu glisses la photo de classe dans le passe-vue. Sur le dépoli, Rose avait marqué au crayon gras la place d’un enfant, à droite. Le garçon y tient exactement. Le tirage peut maintenant le rendre.'
  @override
  String get text =>
      'Tu glisses la photo de classe dans le passe-vue. Sur le dépoli, Rose avait marqué au crayon gras la place d’un enfant, à droite. Le garçon y tient exactement. Le tirage peut maintenant le rendre.';

  /// fr: 'Le dépoli attend le portrait d’un enfant. Ton bureau garde une photo trouée, et Blanc collectionnait les visages.'
  @override
  String? get hint => 'Le dépoli attend le portrait d’un enfant. Ton bureau garde une photo trouée, et Blanc collectionnait les visages.';
}

// Path: stories.noir.discoveries.restore
class Translations$stories$noir$discoveries$restore$fr with DiscoveryText {
  Translations$stories$noir$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Recomposer le tirage'
  @override
  String get name => 'Recomposer le tirage';

  /// fr: 'Quand le tirage se reforme, le garçon descend du tram. Rose le prend dans ses bras. Dans le présent, le négatif garde sa silhouette. Tu as sauvé un témoin que Blanc avait effacé. Il reste à le confronter dans la ruelle.'
  @override
  String get text =>
      'Quand le tirage se reforme, le garçon descend du tram. Rose le prend dans ses bras. Dans le présent, le négatif garde sa silhouette. Tu as sauvé un témoin que Blanc avait effacé. Il reste à le confronter dans la ruelle.';

  /// fr: 'Prépare le bain de la chambre noire pour obtenir la plaque, puis cadre le garçon dans la chambre photographique.'
  @override
  String? get hint => 'Prépare le bain de la chambre noire pour obtenir la plaque, puis cadre le garçon dans la chambre photographique.';
}

// Path: stories.noir.discoveries.chair
class Translations$stories$noir$discoveries$chair$fr with DiscoveryText {
  Translations$stories$noir$discoveries$chair$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La chaise minuscule'
  @override
  String get name => 'La chaise minuscule';

  /// fr: 'Sur le dossier de la chaise, tu lis « Pour Adrian, quand il pourra enfin rester assis assez longtemps ». Le coussin est encore creusé.'
  @override
  String get text => 'Sur le dossier de la chaise, tu lis « Pour Adrian, quand il pourra enfin rester assis assez longtemps ». Le coussin est encore creusé.';
}

// Path: stories.noir.witnesses.blanc
class Translations$stories$noir$witnesses$blanc$fr with WitnessText {
  Translations$stories$noir$witnesses$blanc$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Blanc'
  @override
  String get name => 'Blanc';

  /// fr: 'Le papier boit toute cette pluie. Vous avez de quoi écrire ?'
  @override
  String get aside => 'Le papier boit toute cette pluie. Vous avez de quoi écrire ?';

  /// fr: 'Rose photographiait même les minutes qui ne valaient rien. Ce portrait ? Vous devez confondre, Freddy.'
  @override
  String get greeting => 'Rose photographiait même les minutes qui ne valaient rien. Ce portrait ? Vous devez confondre, Freddy.';
}

// Path: stories.noir.witnesses.lieutenant
class Translations$stories$noir$witnesses$lieutenant$fr with WitnessText {
  Translations$stories$noir$witnesses$lieutenant$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le lieutenant'
  @override
  String get name => 'Le lieutenant';

  /// fr: 'Le central me doit toujours une radio qui marche sous la pluie.'
  @override
  String get aside => 'Le central me doit toujours une radio qui marche sous la pluie.';

  /// fr: 'Un tram a déraillé, mais je ne sais pas à quel arrêt. Ma radio a pris l’eau. Appelle le central depuis ton bureau. Dès que tu as une adresse, je quitte le 17.'
  @override
  String get greeting => 'Un tram a déraillé, mais je ne sais pas à quel arrêt. Ma radio a pris l’eau. Appelle le central depuis ton bureau. Dès que tu as une adresse, je quitte le 17.';
}

// Path: stories.noir.witnesses.rose
class Translations$stories$noir$witnesses$rose$fr with WitnessText {
  Translations$stories$noir$witnesses$rose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rose'
  @override
  String get name => 'Rose';

  /// fr: 'Tiens le billet par les bords. Si tes doigts effacent le numéro, on va encore le perdre.'
  @override
  String get aside => 'Tiens le billet par les bords. Si tes doigts effacent le numéro, on va encore le perdre.';

  /// fr: 'J’ai imprimé deux billets du même numéro. Un seul est monté dans la caisse. Tant qu’il reste l’autre, personne ne peut effacer ce garçon. Viens voir la chambre noire.'
  @override
  String get greeting => 'J’ai imprimé deux billets du même numéro. Un seul est monté dans la caisse. Tant qu’il reste l’autre, personne ne peut effacer ce garçon. Viens voir la chambre noire.';
}

// Path: stories.noir.puzzles.show
class Translations$stories$noir$puzzles$show$fr with PuzzleText {
  Translations$stories$noir$puzzles$show$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Remets les événements dans leur ordre réel. Les pendules sur les trois négatifs font foi.'
  @override
  String get prompt => 'Remets les événements dans leur ordre réel. Les pendules sur les trois négatifs font foi.';

  @override
  List<String> get labels => [
    'Le flash',
    'La chute du parapluie',
    'Le coup de sifflet',
  ];
}

// Path: stories.noir.puzzles.alibi
class Translations$stories$noir$puzzles$alibi$fr with PuzzleText {
  Translations$stories$noir$puzzles$alibi$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Blanc accepte de répondre. Écoute sa version, puis dis ce qu’elle cache. Les horloges des négatifs font foi.'
  @override
  String get prompt => 'Blanc accepte de répondre. Écoute sa version, puis dis ce qu’elle cache. Les horloges des négatifs font foi.';

  @override
  List<String> get labels => [
    'Quand êtes-vous arrivé ?',
    'Qui a pris ces photos ?',
    'Pourquoi garder ce portrait ?',
  ];
  @override
  List<String>? get positions => [
    'Blanc est arrivé après le drame.',
    'Rose a pris elle-même la dernière photo.',
    'Quelqu’un se tenait devant Rose au moment du flash.',
  ];
  @override
  List<String>? get replies => [
    '« Au coup de sifflet, comme tout le monde. Rose était déjà à terre quand j’ai tourné le coin. »',
    '« Rose, pardi. Elle déclenchait pour un oui ou pour un non. Elle aura photographié sa propre chute. »',
    '« Une pièce à conviction. Vous savez comment ça marche, Freddy. Ou alors vous avez oublié. »',
  ];
}

// Path: stories.noir.puzzles.phone
class Translations$stories$noir$puzzles$phone$fr with PuzzleText {
  Translations$stories$noir$puzzles$phone$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quel bâtiment borde le lieu du déraillement, au dernier arrêt avant le dépôt ?'
  @override
  String get prompt => 'Quel bâtiment borde le lieu du déraillement, au dernier arrêt avant le dépôt ?';

  @override
  List<String> get labels => [
    'Théâtre',
    'Halle',
    'Dépôt',
    'Mairie',
  ];
  @override
  List<String>? get replies => [
    '« Au Pont ? La rame a déjà dépassé le théâtre. Tu as un autre bâtiment, Freddy ? »',
    '« Les Cloches ? Je te passe le chef de ligne. »',
    '« Le dépôt attend toujours la rame. Relis-moi ce qu’il y a au dos du billet. »',
    '« La mairie est sur l’autre ligne. Par où est passée la rame de Rose ? »',
  ];
}

// Path: stories.noir.puzzles.rose
class Translations$stories$noir$puzzles$rose$fr with PuzzleText {
  Translations$stories$noir$puzzles$rose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rose se souvient du dernier voyage. Écoute-la puis dis-lui ce qui manque au registre.'
  @override
  String get prompt => 'Rose se souvient du dernier voyage. Écoute-la puis dis-lui ce qui manque au registre.';

  @override
  List<String> get labels => [
    'Qui était dans la voiture ?',
    'Pourquoi deux billets ?',
    'Qui tenait le poinçon ?',
  ];
  @override
  List<String>? get positions => [
    'Le nom du conducteur',
    'La recette du matin',
    'Le passage du second voyageur',
  ];
  @override
  List<String>? get replies => [
    '« Un garçon accompagné de son reflet. Le garçon tenait mon doigt. Le reflet, lui, tenait la barre. J’ai eu honte de compter deux fois la même tête. »',
    '« Je me suis trompée en vendant le billet. J’ai pensé qu’il me fallait deux souches, au cas où l’enfant ne serait pas sur la photo. Une seule a rejoint la caisse. »',
    '« C’était moi, pas Blanc. Il était resté sur le quai. Après le départ j’ai retrouvé dans ma manche la deuxième souche, déjà trouée. »',
  ];
}

// Path: stories.noir.puzzles.bath
class Translations$stories$noir$puzzles$bath$fr with PuzzleText {
  Translations$stories$noir$puzzles$bath$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Prépare quatre unités dans A. Une mesure se remplit entièrement. Un transvasement cesse dès que la source est vide ou que la destination est pleine.'
  @override
  String get prompt => 'Prépare quatre unités dans A. Une mesure se remplit entièrement. Un transvasement cesse dès que la source est vide ou que la destination est pleine.';

  @override
  List<String> get labels => [
    'Remplir A',
    'Remplir B',
    'Vider A',
    'Vider B',
    'A vers B',
    'B vers A',
  ];
}

// Path: stories.noir.puzzles.dispatch
class Translations$stories$noir$puzzles$dispatch$fr with PuzzleText {
  Translations$stories$noir$puzzles$dispatch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Bascule les aiguilles : le dernier tram doit desservir les trois quais dans l’ordre de la bande, puis rentrer au dépôt.'
  @override
  String get prompt => 'Bascule les aiguilles : le dernier tram doit desservir les trois quais dans l’ordre de la bande, puis rentrer au dépôt.';

  @override
  List<String> get labels => [
    'Aiguille 1',
    'Aiguille 2',
    'Aiguille 3',
    'Aiguille 4',
  ];
  @override
  List<String>? get positions => [
    'Ormes',
    'Pont',
    'Cloches',
  ];
}

// Path: stories.noir.puzzles.restore
class Translations$stories$noir$puzzles$restore$fr with PuzzleText {
  Translations$stories$noir$puzzles$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Fais coulisser les fragments voisins de la case vide. Reconstitue le dépôt comme sur la photo témoin. Les numéros du châssis vont de 1 à 8.'
  @override
  String get prompt => 'Fais coulisser les fragments voisins de la case vide. Reconstitue le dépôt comme sur la photo témoin. Les numéros du châssis vont de 1 à 8.';

  @override
  List<String> get labels => [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
  ];
}

// Path: stories.radio.rooms.pier
class Translations$stories$radio$rooms$pier$fr with RoomText {
  Translations$stories$radio$rooms$pier$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ponton de la station'
  @override
  String get name => 'Ponton de la station';

  /// fr: 'Un câble plonge dans le lac. Le reflet de la station porte une fenêtre de plus que la maison.'
  @override
  String get description => 'Un câble plonge dans le lac. Le reflet de la station porte une fenêtre de plus que la maison.';
}

// Path: stories.radio.rooms.booth
class Translations$stories$radio$rooms$booth$fr with RoomText {
  Translations$stories$radio$rooms$booth$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabine d’écoute'
  @override
  String get name => 'Cabine d’écoute';

  /// fr: 'Le vumètre remue avant que tu parles. Le casque de permanence a des coussinets raccommodés au fil rouge.'
  @override
  String get description => 'Le vumètre remue avant que tu parles. Le casque de permanence a des coussinets raccommodés au fil rouge.';
}

// Path: stories.radio.rooms.archives
class Translations$stories$radio$rooms$archives$fr with RoomText {
  Translations$stories$radio$rooms$archives$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Archives sonores'
  @override
  String get name => 'Archives sonores';

  /// fr: 'Les boîtes de carton ondulent sous l’humidité. Les étiquettes du bas ont été écrites à hauteur d’enfant.'
  @override
  String get description => 'Les boîtes de carton ondulent sous l’humidité. Les étiquettes du bas ont été écrites à hauteur d’enfant.';
}

// Path: stories.radio.rooms.transmitters
class Translations$stories$radio$rooms$transmitters$fr with RoomText {
  Translations$stories$radio$rooms$transmitters$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Salle des émetteurs'
  @override
  String get name => 'Salle des émetteurs';

  /// fr: 'Les aigrettes des vieux tubes luisent comme des insectes. Trois molettes sont reliées entre elles par un engrenage.'
  @override
  String get description => 'Les aigrettes des vieux tubes luisent comme des insectes. Trois molettes sont reliées entre elles par un engrenage.';
}

// Path: stories.radio.rooms.studio
class Translations$stories$radio$rooms$studio$fr with RoomText {
  Translations$stories$radio$rooms$studio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Studio vitré'
  @override
  String get name => 'Studio vitré';

  /// fr: 'Deux microphones pendent devant une baie. Le premier prend ta voix, le second la rend un peu plus jeune.'
  @override
  String get description => 'Deux microphones pendent devant une baie. Le premier prend ta voix, le second la rend un peu plus jeune.';
}

// Path: stories.radio.rooms.mast
class Translations$stories$radio$rooms$mast$fr with RoomText {
  Translations$stories$radio$rooms$mast$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Mât du lac'
  @override
  String get name => 'Mât du lac';

  /// fr: 'Le mât traverse le brouillard. Un cinquième hauban vibre tout seul sous les étoiles.'
  @override
  String get description => 'Le mât traverse le brouillard. Un cinquième hauban vibre tout seul sous les étoiles.';
}

// Path: stories.radio.rooms.cuttingRoom
class Translations$stories$radio$rooms$cuttingRoom$fr with RoomText {
  Translations$stories$radio$rooms$cuttingRoom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Studio de gravure'
  @override
  String get name => 'Studio de gravure';

  /// fr: 'La cire d’un disque tourne sous le burin relevé. Une femme en blouse a gardé son casque autour du cou depuis la fermeture.'
  @override
  String get description => 'La cire d’un disque tourne sous le burin relevé. Une femme en blouse a gardé son casque autour du cou depuis la fermeture.';
}

// Path: stories.radio.rooms.switchboard
class Translations$stories$radio$rooms$switchboard$fr with RoomText {
  Translations$stories$radio$rooms$switchboard$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Standard du lac'
  @override
  String get name => 'Standard du lac';

  /// fr: 'Les cordons ont des fiches de trois diamètres. Sur chaque jack, un écouteur de contrôle pend comme un fruit noir.'
  @override
  String get description => 'Les cordons ont des fiches de trois diamètres. Sur chaque jack, un écouteur de contrôle pend comme un fruit noir.';
}

// Path: stories.radio.rooms.hydrophone
class Translations$stories$radio$rooms$hydrophone$fr with RoomText {
  Translations$stories$radio$rooms$hydrophone$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabine d’hydrophone'
  @override
  String get name => 'Cabine d’hydrophone';

  /// fr: 'Derrière le hublot, les poissons ne remuent pas. L’aiguille de l’oscillographe saute quand on prononce leur nom.'
  @override
  String get description => 'Derrière le hublot, les poissons ne remuent pas. L’aiguille de l’oscillographe saute quand on prononce leur nom.';
}

// Path: stories.radio.rooms.messages
class Translations$stories$radio$rooms$messages$fr with RoomText {
  Translations$stories$radio$rooms$messages$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Bureau des messages'
  @override
  String get name => 'Bureau des messages';

  /// fr: 'Cinq cases de courrier portent des prénoms. La case d’Adrian n’a pas de fond. Les lettres tombent directement dans le studio. Un sélecteur de fréquences a été vissé sous les casiers.'
  @override
  String get description =>
      'Cinq cases de courrier portent des prénoms. La case d’Adrian n’a pas de fond. Les lettres tombent directement dans le studio. Un sélecteur de fréquences a été vissé sous les casiers.';
}

// Path: stories.radio.discoveries.plate
class Translations$stories$radio$discoveries$plate$fr with DiscoveryText {
  Translations$stories$radio$discoveries$plate$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La plaque des marées'
  @override
  String get name => 'La plaque des marées';

  /// fr: 'La sirène du port émet sur le canal 4, la météo sur le 2, le studio sur le 6. À la fermeture on appelle la météo, le port, puis le studio.'
  @override
  String get text => 'La sirène du port émet sur le canal 4, la météo sur le 2, le studio sur le 6. À la fermeture on appelle la météo, le port, puis le studio.';
}

// Path: stories.radio.discoveries.spool
class Translations$stories$radio$discoveries$spool$fr with DiscoveryText {
  Translations$stories$radio$discoveries$spool$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La bobine vide'
  @override
  String get name => 'La bobine vide';

  /// fr: 'Tu récupères une bobine en métal au fond d’une caisse étanche. Son moyeu est encore tiède.'
  @override
  String get text => 'Tu récupères une bobine en métal au fond d’une caisse étanche. Son moyeu est encore tiède.';
}

// Path: stories.radio.discoveries.buoy
class Translations$stories$radio$discoveries$buoy$fr with DiscoveryText {
  Translations$stories$radio$discoveries$buoy$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La bouée blanche'
  @override
  String get name => 'La bouée blanche';

  /// fr: 'La bouée porte cinq encoches. Un ancien a écrit dessous « On n’a jamais rappelé les prénoms ».'
  @override
  String get text => 'La bouée porte cinq encoches. Un ancien a écrit dessous « On n’a jamais rappelé les prénoms ».';
}

// Path: stories.radio.discoveries.window
class Translations$stories$radio$discoveries$window$fr with DiscoveryText {
  Translations$stories$radio$discoveries$window$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La fenêtre de trop'
  @override
  String get name => 'La fenêtre de trop';

  /// fr: 'Dans le reflet du lac, la fenêtre de trop est allumée. Un garçon y tient un micro sans fil et parle sans arrêt. Quand tu lèves les yeux vers la vraie façade, le mur est aveugle.'
  @override
  String get text =>
      'Dans le reflet du lac, la fenêtre de trop est allumée. Un garçon y tient un micro sans fil et parle sans arrêt. Quand tu lèves les yeux vers la vraie façade, le mur est aveugle.';
}

// Path: stories.radio.discoveries.tape
class Translations$stories$radio$discoveries$tape$fr with DiscoveryText {
  Translations$stories$radio$discoveries$tape$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’amorce magnétique'
  @override
  String get name => 'L’amorce magnétique';

  /// fr: 'Une bande magnétique se déroule sur le sol. Son extrémité porte un trait de crayon gras.'
  @override
  String get text => 'Une bande magnétique se déroule sur le sol. Son extrémité porte un trait de crayon gras.';
}

// Path: stories.radio.discoveries.headset
class Translations$stories$radio$discoveries$headset$fr with DiscoveryText {
  Translations$stories$radio$discoveries$headset$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le casque de permanence'
  @override
  String get name => 'Le casque de permanence';

  /// fr: 'Tu décroches le casque de permanence. Ses coussinets ont été recousus au fil rouge, à grands points d’enfant. Son cordon a été coupé net. Il n’a plus de fiche.'
  @override
  String get text => 'Tu décroches le casque de permanence. Ses coussinets ont été recousus au fil rouge, à grands points d’enfant. Son cordon a été coupé net. Il n’a plus de fiche.';
}

// Path: stories.radio.discoveries.switch
class Translations$stories$radio$discoveries$switch$fr with DiscoveryText {
  Translations$stories$radio$discoveries$switch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tableau d’appel'
  @override
  String get name => 'Le tableau d’appel';

  /// fr: 'Les trois postes répondent. La dernière voix provient des archives et non du studio. Un cordon court était resté branché entre deux petites prises hors service. Tu le récupères.'
  @override
  String get text =>
      'Les trois postes répondent. La dernière voix provient des archives et non du studio. Un cordon court était resté branché entre deux petites prises hors service. Tu le récupères.';

  /// fr: 'Au ponton, la plaque donne les canaux et le tour d’appel.'
  @override
  String? get hint => 'Au ponton, la plaque donne les canaux et le tour d’appel.';
}

// Path: stories.radio.discoveries.deck
class Translations$stories$radio$discoveries$deck$fr with DiscoveryText {
  Translations$stories$radio$discoveries$deck$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter la bande'
  @override
  String get name => 'Écouter la bande';

  /// fr: 'Une petite fille lit un inventaire. « Le lac avant le vent. Le vent avant la pluie. » Derrière sa voix quelqu’un joue lentement les trois notes d’un indicatif.'
  @override
  String get text => 'Une petite fille lit un inventaire. « Le lac avant le vent. Le vent avant la pluie. » Derrière sa voix quelqu’un joue lentement les trois notes d’un indicatif.';

  /// fr: 'Assemble la bande et le moyeu de la bobine.'
  @override
  String? get hint => 'Assemble la bande et le moyeu de la bobine.';
}

// Path: stories.radio.discoveries.catalog
class Translations$stories$radio$discoveries$catalog$fr with DiscoveryText {
  Translations$stories$radio$discoveries$catalog$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les fiches de prêt'
  @override
  String get name => 'Les fiches de prêt';

  /// fr: 'Lac est rangé au casier 3, Pluie au 1, Vent au 7. Le meuble obéit à l’ordre de diffusion, jamais à l’ordre des casiers.'
  @override
  String get text => 'Lac est rangé au casier 3, Pluie au 1, Vent au 7. Le meuble obéit à l’ordre de diffusion, jamais à l’ordre des casiers.';
}

// Path: stories.radio.discoveries.cabinet
class Translations$stories$radio$discoveries$cabinet$fr with DiscoveryText {
  Translations$stories$radio$discoveries$cabinet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le meuble de diffusion'
  @override
  String get name => 'Le meuble de diffusion';

  /// fr: 'Le casier central s’ouvre. L’ancien manuel de maintenance contient la fréquence de l’émetteur.'
  @override
  String get text => 'Le casier central s’ouvre. L’ancien manuel de maintenance contient la fréquence de l’émetteur.';

  /// fr: 'La voix sur la bobine indique l’ordre. Le catalogue donne les numéros.'
  @override
  String? get hint => 'La voix sur la bobine indique l’ordre. Le catalogue donne les numéros.';
}

// Path: stories.radio.discoveries.voices
class Translations$stories$radio$discoveries$voices$fr with DiscoveryText {
  Translations$stories$radio$discoveries$voices$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le revers de la bande'
  @override
  String get name => 'Le revers de la bande';

  /// fr: 'En retournant la bobine, tu entends quatre enfants et un silence à la place du cinquième prénom. La fille qui enregistre ajoute « Adrian, tu peux parler aussi ».'
  @override
  String get text => 'En retournant la bobine, tu entends quatre enfants et un silence à la place du cinquième prénom. La fille qui enregistre ajoute « Adrian, tu peux parler aussi ».';
}

// Path: stories.radio.discoveries.threshold
class Translations$stories$radio$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$radio$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La fiche sans date'
  @override
  String get name => 'La fiche sans date';

  /// fr: 'Coincée derrière le casier, une fiche de prêt porte le numéro de chacune des quatre pièces condamnées. Le premier studio y a gravé sa dernière émission sur cire. Tu peux encore y rejoindre la technicienne de garde.'
  @override
  String get text =>
      'Coincée derrière le casier, une fiche de prêt porte le numéro de chacune des quatre pièces condamnées. Le premier studio y a gravé sa dernière émission sur cire. Tu peux encore y rejoindre la technicienne de garde.';

  /// fr: 'Ouvre le meuble de diffusion des archives.'
  @override
  String? get hint => 'Ouvre le meuble de diffusion des archives.';
}

// Path: stories.radio.discoveries.manual
class Translations$stories$radio$discoveries$manual$fr with DiscoveryText {
  Translations$stories$radio$discoveries$manual$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le manuel de veille'
  @override
  String get name => 'Le manuel de veille';

  /// fr: 'Le réglage de veille est 2 · 0 · 3. Chaque molette avance d’un cran et entraîne celle à sa droite. La dernière tourne seule. Après 3 revient 0. Commencer par la gauche. À la page « Retour des archives », un dessin relie les deux prises du pupitre. Un adaptateur en laiton tient la page ouverte.'
  @override
  String get text =>
      'Le réglage de veille est 2 · 0 · 3. Chaque molette avance d’un cran et entraîne celle à sa droite. La dernière tourne seule. Après 3 revient 0. Commencer par la gauche. À la page « Retour des archives », un dessin relie les deux prises du pupitre. Un adaptateur en laiton tient la page ouverte.';
}

// Path: stories.radio.discoveries.tune
class Translations$stories$radio$discoveries$tune$fr with DiscoveryText {
  Translations$stories$radio$discoveries$tune$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Accorder la veille'
  @override
  String get name => 'Accorder la veille';

  /// fr: 'Le ronflement des tubes se fond en une seule note. La vitre du studio s’éclaire.'
  @override
  String get text => 'Le ronflement des tubes se fond en une seule note. La vitre du studio s’éclaire.';

  /// fr: 'Commence par fixer la première valeur, puis la deuxième, puis la dernière.'
  @override
  String? get hint => 'Commence par fixer la première valeur, puis la deuxième, puis la dernière.';
}

// Path: stories.radio.discoveries.weather
class Translations$stories$radio$discoveries$weather$fr with DiscoveryText {
  Translations$stories$radio$discoveries$weather$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le bulletin en attente'
  @override
  String get name => 'Le bulletin en attente';

  /// fr: '« Lac moins un, vent plus deux, pluie moins trois. » En marge, le technicien note que le canal de nuit utilise seulement la valeur absolue de chaque mesure, dans cet ordre.'
  @override
  String get text => '« Lac moins un, vent plus deux, pluie moins trois. » En marge, le technicien note que le canal de nuit utilise seulement la valeur absolue de chaque mesure, dans cet ordre.';
}

// Path: stories.radio.discoveries.mic
class Translations$stories$radio$discoveries$mic$fr with DiscoveryText {
  Translations$stories$radio$discoveries$mic$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le micro de retour'
  @override
  String get name => 'Le micro de retour';

  /// fr: 'Le voyant d’antenne passe au rouge. Dans le casque, tu entends la fille qui lisait l’inventaire. Quand elle reprend son souffle, le verrou du toit s’ouvre.'
  @override
  String get text => 'Le voyant d’antenne passe au rouge. Dans le casque, tu entends la fille qui lisait l’inventaire. Quand elle reprend son souffle, le verrou du toit s’ouvre.';

  /// fr: 'Sous le lecteur de bandes, deux prises portent les mots « Retour des archives » et « Antenne ». L’une est plus large que l’autre.'
  @override
  String? get hint => 'Sous le lecteur de bandes, deux prises portent les mots « Retour des archives » et « Antenne ». L’une est plus large que l’autre.';
}

// Path: stories.radio.discoveries.chair
class Translations$stories$radio$discoveries$chair$fr with DiscoveryText {
  Translations$stories$radio$discoveries$chair$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La chaise du second micro'
  @override
  String get name => 'La chaise du second micro';

  /// fr: 'Devant le micro qui rajeunit les voix, une chaise d’enfant. Sur le dossier, cinq prénoms gravés au compas. La sixième place est restée lisse, mais le siège est usé, comme si quelqu’un y avait attendu des années.'
  @override
  String get text =>
      'Devant le micro qui rajeunit les voix, une chaise d’enfant. Sur le dossier, cinq prénoms gravés au compas. La sixième place est restée lisse, mais le siège est usé, comme si quelqu’un y avait attendu des années.';
}

// Path: stories.radio.discoveries.final
class Translations$stories$radio$discoveries$final$fr with DiscoveryText {
  Translations$stories$radio$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Régler le canal de nuit'
  @override
  String get name => 'Régler le canal de nuit';

  /// fr: 'Un rectangle de ciel s’ouvre entre les haubans. Sur le canal que tu viens d’accorder, tu entends ta propre chaise grincer.'
  @override
  String get text => 'Un rectangle de ciel s’ouvre entre les haubans. Sur le canal que tu viens d’accorder, tu entends ta propre chaise grincer.';

  /// fr: 'Le bulletin du studio cache les trois valeurs de nuit.'
  @override
  String? get hint => 'Le bulletin du studio cache les trois valeurs de nuit.';
}

// Path: stories.radio.discoveries.engineer
class Translations$stories$radio$discoveries$engineer$fr with DiscoveryText {
  Translations$stories$radio$discoveries$engineer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter la technicienne'
  @override
  String get name => 'Écouter la technicienne';

  /// fr: 'Adrian attendait qu’on lui réserve une voie pour répondre. La voix qui revient dans les tubes est celle des quatre enfants, copiée assez souvent pour n’en faire qu’une. Une trace du premier enregistrement subsiste sous la cire.'
  @override
  String get text =>
      'Adrian attendait qu’on lui réserve une voie pour répondre. La voix qui revient dans les tubes est celle des quatre enfants, copiée assez souvent pour n’en faire qu’une. Une trace du premier enregistrement subsiste sous la cire.';
}

// Path: stories.radio.discoveries.curfew
class Translations$stories$radio$discoveries$curfew$fr with DiscoveryText {
  Translations$stories$radio$discoveries$curfew$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’heure de la fermeture'
  @override
  String get name => 'L’heure de la fermeture';

  /// fr: 'La technicienne pose la main sur la cire. « Minuit. Son tour tombait à minuit. » Elle regarde l’horloge arrêtée à moins une. « Personne ne l’a coupé exprès. C’est la règle qui l’a coupé. Lui, il retient l’aiguille depuis. »'
  @override
  String get text =>
      'La technicienne pose la main sur la cire. « Minuit. Son tour tombait à minuit. » Elle regarde l’horloge arrêtée à moins une. « Personne ne l’a coupé exprès. C’est la règle qui l’a coupé. Lui, il retient l’aiguille depuis. »';

  /// fr: 'La technicienne parle de la règle de fermeture. Au ponton, la plaque donne le tour d’appel.'
  @override
  String? get hint => 'La technicienne parle de la règle de fermeture. Au ponton, la plaque donne le tour d’appel.';
}

// Path: stories.radio.discoveries.wax
class Translations$stories$radio$discoveries$wax$fr with DiscoveryText {
  Translations$stories$radio$discoveries$wax$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le disque de cire'
  @override
  String get name => 'Le disque de cire';

  /// fr: 'Un mot est gravé au dos de la cire. « Écoute les intervalles ». La spirale commence côté étiquette et finit au bord.'
  @override
  String get text => 'Un mot est gravé au dos de la cire. « Écoute les intervalles ». La spirale commence côté étiquette et finit au bord.';
}

// Path: stories.radio.discoveries.calls
class Translations$stories$radio$discoveries$calls$fr with DiscoveryText {
  Translations$stories$radio$discoveries$calls$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cahier des lignes'
  @override
  String get name => 'Le cahier des lignes';

  /// fr: 'La cabine sous le lac reçoit la petite fiche. Les archives prennent la grosse. Le standard reçoit la moyenne. La dernière conversation a transité par le standard, les archives puis le lac.'
  @override
  String get text =>
      'La cabine sous le lac reçoit la petite fiche. Les archives prennent la grosse. Le standard reçoit la moyenne. La dernière conversation a transité par le standard, les archives puis le lac.';
}

// Path: stories.radio.discoveries.jack
class Translations$stories$radio$discoveries$jack$fr with DiscoveryText {
  Translations$stories$radio$discoveries$jack$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cordon arraché'
  @override
  String get name => 'Le cordon arraché';

  /// fr: 'Un cordon arraché pend du pupitre. Sa fiche moyenne porte une étiquette : « Écoute du courrier ». Tu la dévisses.'
  @override
  String get text => 'Un cordon arraché pend du pupitre. Sa fiche moyenne porte une étiquette : « Écoute du courrier ». Tu la dévisses.';
}

// Path: stories.radio.discoveries.patch
class Translations$stories$radio$discoveries$patch$fr with DiscoveryText {
  Translations$stories$radio$discoveries$patch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Établir la liaison'
  @override
  String get name => 'Établir la liaison';

  /// fr: 'Les écouteurs émettent trois déclics. Dans la cabine d’hydrophone, une ampoule s’allume sous l’eau.'
  @override
  String get text => 'Les écouteurs émettent trois déclics. Dans la cabine d’hydrophone, une ampoule s’allume sous l’eau.';

  /// fr: 'Le cahier associe chaque ligne à une taille de fiche et donne le trajet de la conversation.'
  @override
  String? get hint => 'Le cahier associe chaque ligne à une taille de fiche et donne le trajet de la conversation.';
}

// Path: stories.radio.discoveries.pulse
class Translations$stories$radio$discoveries$pulse$fr with DiscoveryText {
  Translations$stories$radio$discoveries$pulse$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La trace des impulsions'
  @override
  String get name => 'La trace des impulsions';

  /// fr: 'Le stylet a marqué les secondes 1, 4, 6 et 10 sur le papier. Le message est la durée des trois intervalles successifs, lus dans le sens de lecture de la cire.'
  @override
  String get text => 'Le stylet a marqué les secondes 1, 4, 6 et 10 sur le papier. Le message est la durée des trois intervalles successifs, lus dans le sens de lecture de la cire.';
}

// Path: stories.radio.discoveries.pulsecode
class Translations$stories$radio$discoveries$pulsecode$fr with DiscoveryText {
  Translations$stories$radio$discoveries$pulsecode$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Régler les intervalles'
  @override
  String get name => 'Régler les intervalles';

  /// fr: 'Dans la profondeur du lac, une veilleuse répond. Les tiroirs du courrier s’ouvrent d’un coup dans la pièce voisine.'
  @override
  String get text => 'Dans la profondeur du lac, une veilleuse répond. Les tiroirs du courrier s’ouvrent d’un coup dans la pièce voisine.';

  /// fr: 'Les marques donnent des instants. Le disque demande les écarts entre chaque paire de marques.'
  @override
  String? get hint => 'Les marques donnent des instants. Le disque demande les écarts entre chaque paire de marques.';
}

// Path: stories.radio.discoveries.envelope
class Translations$stories$radio$discoveries$envelope$fr with DiscoveryText {
  Translations$stories$radio$discoveries$envelope$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lettre inachevée'
  @override
  String get name => 'La lettre inachevée';

  /// fr: '« Si je ne peux pas raconter, je serai celui qui écoute. Si personne ne m’écoute, où est-ce que je vais ? » L’enveloppe est adressée aux quatre autres, poste restante. Au crayon, quatre signatures et leur indicatif de veille. Un bref, un long, un bref.'
  @override
  String get text =>
      '« Si je ne peux pas raconter, je serai celui qui écoute. Si personne ne m’écoute, où est-ce que je vais ? » L’enveloppe est adressée aux quatre autres, poste restante. Au crayon, quatre signatures et leur indicatif de veille. Un bref, un long, un bref.';
}

// Path: stories.radio.discoveries.letters
class Translations$stories$radio$discoveries$letters$fr with DiscoveryText {
  Translations$stories$radio$discoveries$letters$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La case sans fond'
  @override
  String get name => 'La case sans fond';

  /// fr: 'Sous la case d’Adrian, sur le plancher du studio, des lettres jamais ouvertes s’entassent. Toutes sont de sa main et adressées à lui-même. Sur chaque enveloppe : « Raconte-moi ta journée. »'
  @override
  String get text =>
      'Sous la case d’Adrian, sur le plancher du studio, des lettres jamais ouvertes s’entassent. Toutes sont de sa main et adressées à lui-même. Sur chaque enveloppe : « Raconte-moi ta journée. »';
}

// Path: stories.radio.discoveries.restore
class Translations$stories$radio$discoveries$restore$fr with DiscoveryText {
  Translations$stories$radio$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter les postes côtiers'
  @override
  String get name => 'Écouter les postes côtiers';

  /// fr: 'Le souffle cesse. Quatre coups sur le bois du micro. Tu les reconnais avant même d’entendre Freddy rire. Quelqu’un avait bien entendu la première émission. Adrian garde le casque sur les oreilles jusqu’au bout.'
  @override
  String get text =>
      'Le souffle cesse. Quatre coups sur le bois du micro. Tu les reconnais avant même d’entendre Freddy rire. Quelqu’un avait bien entendu la première émission. Adrian garde le casque sur les oreilles jusqu’au bout.';

  /// fr: 'Lis le courrier resté dans le casier, puis branche sur le récepteur un casque qui fonctionne.'
  @override
  String? get hint => 'Lis le courrier resté dans le casier, puis branche sur le récepteur un casque qui fonctionne.';
}

// Path: stories.radio.witnesses.engineer
class Translations$stories$radio$witnesses$engineer$fr with WitnessText {
  Translations$stories$radio$witnesses$engineer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La technicienne'
  @override
  String get name => 'La technicienne';

  /// fr: 'Pose ta paume sur la table. Tu sentiras la gravure avant de l’entendre.'
  @override
  String get aside => 'Pose ta paume sur la table. Tu sentiras la gravure avant de l’entendre.';

  /// fr: 'Adrian attendait son tour pour répondre. J’ai gravé les voix des quatre enfants tant de fois qu’elles se confondent. La toute première prise est encore sous la cire.'
  @override
  String get greeting => 'Adrian attendait son tour pour répondre. J’ai gravé les voix des quatre enfants tant de fois qu’elles se confondent. La toute première prise est encore sous la cire.';
}

// Path: stories.radio.puzzles.switch
class Translations$stories$radio$puzzles$switch$fr with PuzzleText {
  Translations$stories$radio$puzzles$switch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Effectue le tour de fermeture sur les canaux de la station.'
  @override
  String get prompt => 'Effectue le tour de fermeture sur les canaux de la station.';

  @override
  List<String> get labels => [
    '2',
    '4',
    '6',
    '8',
  ];
}

// Path: stories.radio.puzzles.cabinet
class Translations$stories$radio$puzzles$cabinet$fr with PuzzleText {
  Translations$stories$radio$puzzles$cabinet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Entre les trois casiers dans l’ordre entendu sur la bande.'
  @override
  String get prompt => 'Entre les trois casiers dans l’ordre entendu sur la bande.';

  @override
  List<String> get labels => [
    'Premier',
    'Deuxième',
    'Dernier',
  ];
  @override
  List<String>? get positions => [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
  ];
}

// Path: stories.radio.puzzles.tune
class Translations$stories$radio$puzzles$tune$fr with PuzzleText {
  Translations$stories$radio$puzzles$tune$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rétablis le réglage de veille du manuel. Les molettes sont couplées.'
  @override
  String get prompt => 'Rétablis le réglage de veille du manuel. Les molettes sont couplées.';

  @override
  List<String> get labels => [
    'Porteuse',
    'Retour',
    'Phase',
  ];
  @override
  List<String>? get positions => [
    '0',
    '1',
    '2',
    '3',
  ];
}

// Path: stories.radio.puzzles.final
class Translations$stories$radio$puzzles$final$fr with PuzzleText {
  Translations$stories$radio$puzzles$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Règle les trois molettes d’après le bulletin, comme sur l’émetteur de veille.'
  @override
  String get prompt => 'Règle les trois molettes d’après le bulletin, comme sur l’émetteur de veille.';

  @override
  List<String> get labels => [
    'Lac',
    'Vent',
    'Pluie',
  ];
  @override
  List<String>? get positions => [
    '0',
    '1',
    '2',
    '3',
  ];
}

// Path: stories.radio.puzzles.engineer
class Translations$stories$radio$puzzles$engineer$fr with PuzzleText {
  Translations$stories$radio$puzzles$engineer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écoute comment la sixième voix a été fabriquée.'
  @override
  String get prompt => 'Écoute comment la sixième voix a été fabriquée.';

  @override
  List<String> get labels => [
    'Qui était au micro ?',
    'Combien de prises ?',
    'Pourquoi Adrian attendait-il ?',
  ];
  @override
  List<String>? get positions => [
    'C’est une horloge parlante',
    'C’est le mélange des premières voix',
    'C’est la technicienne qui chante',
  ];
  @override
  List<String>? get replies => [
    '« Les quatre garçons ont lu les bulletins l’un après l’autre. Derrière la vitre Adrian levait la main. Le voyant rouge s’est éteint avant son tour. »',
    '« À chaque copie on superposait les bandes. Au bout d’un moment les silences eux-mêmes avaient pris une voix. Ce sont ces silences que tu entends. »',
    '« On lui avait promis qu’il pourrait dire son nom à l’antenne. Il avait répété toute la journée. Je l’ai entendu le murmurer dans l’escalier, en repartant. »',
  ];
}

// Path: stories.radio.puzzles.curfew
class Translations$stories$radio$puzzles$curfew$fr with PuzzleText {
  Translations$stories$radio$puzzles$curfew$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La technicienne était à la console le soir de la première émission. Rapproche son récit du tour d’appel de la plaque des marées.'
  @override
  String get prompt => 'La technicienne était à la console le soir de la première émission. Rapproche son récit du tour d’appel de la plaque des marées.';

  @override
  List<String> get labels => [
    'Qui tenait le bouton d’émission ?',
    'Que reste-t-il sur la bande ?',
    'Quand ferme l’antenne ?',
  ];
  @override
  List<String>? get positions => [
    'Quelqu’un a sauté le tour d’Adrian exprès.',
    'L’antenne a fermé à minuit, juste avant son tour.',
    'Adrian a refusé de parler.',
  ];
  @override
  List<String>? get replies => [
    '« La fille de l’inventaire. Elle passait le micro de main en main, dans l’ordre du tour. »',
    '« Quatre voix, puis un silence de la longueur d’un prénom. »',
    '« À minuit pile. Le dernier appel de la soirée, c’était toujours le studio. »',
  ];
}

// Path: stories.radio.puzzles.patch
class Translations$stories$radio$puzzles$patch$fr with PuzzleText {
  Translations$stories$radio$puzzles$patch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Bascule les relais : la conversation doit traverser les trois lignes dans son ordre de passage avant d’atteindre les écouteurs.'
  @override
  String get prompt => 'Bascule les relais : la conversation doit traverser les trois lignes dans son ordre de passage avant d’atteindre les écouteurs.';

  @override
  List<String> get labels => [
    'Relais 1',
    'Relais 2',
    'Relais 3',
    'Relais 4',
  ];
  @override
  List<String>? get positions => [
    'Petite fiche',
    'Moyenne fiche',
    'Grosse fiche',
  ];
}

// Path: stories.radio.puzzles.pulsecode
class Translations$stories$radio$puzzles$pulsecode$fr with PuzzleText {
  Translations$stories$radio$puzzles$pulsecode$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Saisis les trois intervalles en secondes.'
  @override
  String get prompt => 'Saisis les trois intervalles en secondes.';

  @override
  List<String> get labels => [
    'I',
    'II',
    'III',
  ];
  @override
  List<String>? get positions => [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
  ];
}

// Path: stories.radio.puzzles.restore
class Translations$stories$radio$puzzles$restore$fr with PuzzleText {
  Translations$stories$radio$puzzles$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le casque capte trois postes côtiers. Écoute leur indicatif, puis rappelle le poste qui veillait pour les enfants. Le voyant répète chaque impulsion.'
  @override
  String get prompt => 'Le casque capte trois postes côtiers. Écoute leur indicatif, puis rappelle le poste qui veillait pour les enfants. Le voyant répète chaque impulsion.';

  @override
  List<String> get labels => [
    '218 kHz',
    '236 kHz',
    '252 kHz',
    'Rappeler ce poste',
  ];
  @override
  List<String>? get positions => [
    'Un long, deux brefs',
    'Deux brefs, un long',
    'Un bref, un long, un bref',
  ];
}

// Path: stories.stage.rooms.foyer
class Translations$stories$stage$rooms$foyer$fr with RoomText {
  Translations$stories$stage$rooms$foyer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Foyer du théâtre'
  @override
  String get name => 'Foyer du théâtre';

  /// fr: 'Les portes de sortie n’ont de poignées que du côté de la rue. Un bouquet en papier attend son destinataire.'
  @override
  String get description => 'Les portes de sortie n’ont de poignées que du côté de la rue. Un bouquet en papier attend son destinataire.';
}

// Path: stories.stage.rooms.dressingRoom
class Translations$stories$stage$rooms$dressingRoom$fr with RoomText {
  Translations$stories$stage$rooms$dressingRoom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Loge de la doublure'
  @override
  String get name => 'Loge de la doublure';

  /// fr: 'L’ampoule du miroir chauffe encore. Le costume à ta taille a été repris plusieurs fois aux épaules.'
  @override
  String get description => 'L’ampoule du miroir chauffe encore. Le costume à ta taille a été repris plusieurs fois aux épaules.';
}

// Path: stories.stage.rooms.stage
class Translations$stories$stage$rooms$stage$fr with RoomText {
  Translations$stories$stage$rooms$stage$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Plateau des astres'
  @override
  String get name => 'Plateau des astres';

  /// fr: 'Un disque de lune en contreplaqué pend sur une ville de carton. La poussière garde les marques de deux petits souliers.'
  @override
  String get description => 'Un disque de lune en contreplaqué pend sur une ville de carton. La poussière garde les marques de deux petits souliers.';
}

// Path: stories.stage.rooms.flyLoft
class Translations$stories$stage$rooms$flyLoft$fr with RoomText {
  Translations$stories$stage$rooms$flyLoft$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Passerelle des cintres'
  @override
  String get name => 'Passerelle des cintres';

  /// fr: 'Les leviers de poursuite sont reliés par trois fils de cuivre. Un souffle les fait chanter au-dessus du vide.'
  @override
  String get description => 'Les leviers de poursuite sont reliés par trois fils de cuivre. Un souffle les fait chanter au-dessus du vide.';
}

// Path: stories.stage.rooms.pit
class Translations$stories$stage$rooms$pit$fr with RoomText {
  Translations$stories$stage$rooms$pit$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Fosse des musiciens'
  @override
  String get name => 'Fosse des musiciens';

  /// fr: 'Le piano est ouvert. Sur chaque touche repose un doigt de gant vide.'
  @override
  String get description => 'Le piano est ouvert. Sur chaque touche repose un doigt de gant vide.';
}

// Path: stories.stage.rooms.curtainCall
class Translations$stories$stage$rooms$curtainCall$fr with RoomText {
  Translations$stories$stage$rooms$curtainCall$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Dernier salut'
  @override
  String get name => 'Dernier salut';

  /// fr: 'Au milieu de la scène, le Masque porte maintenant ton costume. Un faisceau blanc le traverse.'
  @override
  String get description => 'Au milieu de la scène, le Masque porte maintenant ton costume. Un faisceau blanc le traverse.';
}

// Path: stories.stage.rooms.modelShop
class Translations$stories$stage$rooms$modelShop$fr with RoomText {
  Translations$stories$stage$rooms$modelShop$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Atelier des maquettes'
  @override
  String get name => 'Atelier des maquettes';

  /// fr: 'Chaque façade tient dans la paume de ta main. Au dernier rang du théâtre miniature, une spectatrice minuscule s’est retournée.'
  @override
  String get description => 'Chaque façade tient dans la paume de ta main. Au dernier rang du théâtre miniature, une spectatrice minuscule s’est retournée.';
}

// Path: stories.stage.rooms.seamstress
class Translations$stories$stage$rooms$seamstress$fr with RoomText {
  Translations$stories$stage$rooms$seamstress$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Couturière des ombres'
  @override
  String get name => 'Couturière des ombres';

  /// fr: 'Sous la table de coupe, un dé à coudre bascule d’un côté puis de l’autre. La couturière continue à travailler lorsque tu parles.'
  @override
  String get description => 'Sous la table de coupe, un dé à coudre bascule d’un côté puis de l’autre. La couturière continue à travailler lorsque tu parles.';
}

// Path: stories.stage.rooms.soundBooth
class Translations$stories$stage$rooms$soundBooth$fr with RoomText {
  Translations$stories$stage$rooms$soundBooth$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabine des bruits'
  @override
  String get name => 'Cabine des bruits';

  /// fr: 'Un rideau matelassé coupe le son des coulisses. Une boîte à cailloux a été posée sous une plaque de tonnerre.'
  @override
  String get description => 'Un rideau matelassé coupe le son des coulisses. Une boîte à cailloux a été posée sous une plaque de tonnerre.';
}

// Path: stories.stage.rooms.rehearsal
class Translations$stories$stage$rooms$rehearsal$fr with RoomText {
  Translations$stories$stage$rooms$rehearsal$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Studio de répétition'
  @override
  String get name => 'Studio de répétition';

  /// fr: 'Une ligne blanche partage le parquet entre Lise et son reflet. Des chaussures d’enfant sont restées de ton côté.'
  @override
  String get description => 'Une ligne blanche partage le parquet entre Lise et son reflet. Des chaussures d’enfant sont restées de ton côté.';
}

// Path: stories.stage.discoveries.bill
class Translations$stories$stage$discoveries$bill$fr with DiscoveryText {
  Translations$stories$stage$discoveries$bill$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Lire l’affiche'
  @override
  String get name => 'Lire l’affiche';

  /// fr: '« L’aube donne naissance à l’oiseau. L’oiseau réveille le roi. Le roi appelle la nuit. » Un machiniste a souligné les trois personnages. Au pied de l’affiche, tu ramasses un des petits aimants à anneau qui la tenaient.'
  @override
  String get text =>
      '« L’aube donne naissance à l’oiseau. L’oiseau réveille le roi. Le roi appelle la nuit. » Un machiniste a souligné les trois personnages. Au pied de l’affiche, tu ramasses un des petits aimants à anneau qui la tenaient.';
}

// Path: stories.stage.discoveries.bouquet
class Translations$stories$stage$discoveries$bouquet$fr with DiscoveryText {
  Translations$stories$stage$discoveries$bouquet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le bouquet en papier'
  @override
  String get name => 'Le bouquet en papier';

  /// fr: 'Sur le guéridon, un bouquet de fleurs de papier, plié avec soin. Le ruban attend une carte. Quelqu’un l’a détachée.'
  @override
  String get text => 'Sur le guéridon, un bouquet de fleurs de papier, plié avec soin. Le ruban attend une carte. Quelqu’un l’a détachée.';
}

// Path: stories.stage.discoveries.stub
class Translations$stories$stage$discoveries$stub$fr with DiscoveryText {
  Translations$stories$stage$discoveries$stub$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La souche de billet'
  @override
  String get name => 'La souche de billet';

  /// fr: 'Au vestiaire on a découpé ton billet en deux. La moitié gauche porte un soleil et le mot « doublure ».'
  @override
  String get text => 'Au vestiaire on a découpé ton billet en deux. La moitié gauche porte un soleil et le mot « doublure ».';
}

// Path: stories.stage.discoveries.cloak
class Translations$stories$stage$discoveries$cloak$fr with DiscoveryText {
  Translations$stories$stage$discoveries$cloak$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le manteau du crochet'
  @override
  String get name => 'Le manteau du crochet';

  /// fr: 'Au dernier crochet du vestiaire pend un manteau d’enfant que personne n’a réclamé. Son jeton porte le numéro 6. Dans la poche, une bobine de fil rouge à moitié dévidée.'
  @override
  String get text => 'Au dernier crochet du vestiaire pend un manteau d’enfant que personne n’a réclamé. Son jeton porte le numéro 6. Dans la poche, une bobine de fil rouge à moitié dévidée.';
}

// Path: stories.stage.discoveries.voice
class Translations$stories$stage$discoveries$voice$fr with DiscoveryText {
  Translations$stories$stage$discoveries$voice$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler à la guichetière'
  @override
  String get name => 'Parler à la guichetière';

  /// fr: 'La guichetière garde la loge de Lise telle qu’elle l’a laissée. Elle parle d’elle au présent, comme d’une collègue partie en tournée, et se souvient des fleurs qu’elle cousait dans ses doublures.'
  @override
  String get text =>
      'La guichetière garde la loge de Lise telle qu’elle l’a laissée. Elle parle d’elle au présent, comme d’une collègue partie en tournée, et se souvient des fleurs qu’elle cousait dans ses doublures.';
}

// Path: stories.stage.discoveries.testimony
class Translations$stories$stage$discoveries$testimony$fr with DiscoveryText {
  Translations$stories$stage$discoveries$testimony$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Confronter le souvenir de la guichetière'
  @override
  String get name => 'Confronter le souvenir de la guichetière';

  /// fr: 'La guichetière serre son carnet de recettes. « De la soie… Alors ce n’était pas elle. » Elle sort une petite carte de sous la caisse. « Elle allait avec le bouquet. Je n’ai jamais su à qui la donner. »'
  @override
  String get text =>
      'La guichetière serre son carnet de recettes. « De la soie… Alors ce n’était pas elle. » Elle sort une petite carte de sous la caisse. « Elle allait avec le bouquet. Je n’ai jamais su à qui la donner. »';

  /// fr: 'Avant de contredire la guichetière, il faut entendre la couturière et lire son nuancier.'
  @override
  String? get hint => 'Avant de contredire la guichetière, il faut entendre la couturière et lire son nuancier.';
}

// Path: stories.stage.discoveries.bell
class Translations$stories$stage$discoveries$bell$fr with DiscoveryText {
  Translations$stories$stage$discoveries$bell$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le carillon des actes'
  @override
  String get name => 'Le carillon des actes';

  /// fr: 'Les trois gongs résonnent derrière le velours. Le régisseur ouvre le plateau.'
  @override
  String get text => 'Les trois gongs résonnent derrière le velours. Le régisseur ouvre le plateau.';

  /// fr: 'Le machiniste a souligné les personnages sur l’affiche.'
  @override
  String? get hint => 'Le machiniste a souligné les personnages sur l’affiche.';
}

// Path: stories.stage.discoveries.moon
class Translations$stories$stage$discoveries$moon$fr with DiscoveryText {
  Translations$stories$stage$discoveries$moon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La poche du costume'
  @override
  String get name => 'La poche du costume';

  /// fr: 'Un demi-billet de lune glisse de la poche. La déchirure de son bord te semble familière.'
  @override
  String get text => 'Un demi-billet de lune glisse de la poche. La déchirure de son bord te semble familière.';
}

// Path: stories.stage.discoveries.chalk
class Translations$stories$stage$discoveries$chalk$fr with DiscoveryText {
  Translations$stories$stage$discoveries$chalk$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le pot de fard'
  @override
  String get name => 'Le pot de fard';

  /// fr: 'Le blanc de scène adhère au doigt. L’ancienne doublure s’en servait pour souligner ses marques.'
  @override
  String get text => 'Le blanc de scène adhère au doigt. L’ancienne doublure s’en servait pour souligner ses marques.';
}

// Path: stories.stage.discoveries.hem
class Translations$stories$stage$discoveries$hem$fr with DiscoveryText {
  Translations$stories$stage$discoveries$hem$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le revers brodé'
  @override
  String get name => 'Le revers brodé';

  /// fr: 'Le dé d’acier remonte par l’accroc. Lise y avait rangé une minuscule fleur de papier. Derrière chaque pétale, quelqu’un lui a écrit « Reviens ».'
  @override
  String get text => 'Le dé d’acier remonte par l’accroc. Lise y avait rangé une minuscule fleur de papier. Derrière chaque pétale, quelqu’un lui a écrit « Reviens ».';

  /// fr: 'Un dé d’acier roule entre le drap et la doublure. L’accroc laisse à peine passer le bout de ton doigt.'
  @override
  String? get hint => 'Un dé d’acier roule entre le drap et la doublure. L’accroc laisse à peine passer le bout de ton doigt.';
}

// Path: stories.stage.discoveries.mirror
class Translations$stories$stage$discoveries$mirror$fr with DiscoveryText {
  Translations$stories$stage$discoveries$mirror$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les notes au miroir'
  @override
  String get name => 'Les notes au miroir';

  /// fr: '« Côté jardin, mon reflet lève la main droite. Côté cour, il lève la gauche. Seule au centre, je peux baisser les deux. » Un lacet de rechange pend au cadre du miroir, à côté du dessin des trois ronds. Celui du milieu est blanc.'
  @override
  String get text =>
      '« Côté jardin, mon reflet lève la main droite. Côté cour, il lève la gauche. Seule au centre, je peux baisser les deux. » Un lacet de rechange pend au cadre du miroir, à côté du dessin des trois ronds. Celui du milieu est blanc.';
}

// Path: stories.stage.discoveries.lift
class Translations$stories$stage$discoveries$lift$fr with DiscoveryText {
  Translations$stories$stage$discoveries$lift$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tourniquet de régie'
  @override
  String get name => 'Le tourniquet de régie';

  /// fr: 'Le billet reconstitué s’ajuste dans le tourniquet. Au-dessus du plateau, la passerelle se déplie.'
  @override
  String get text => 'Le billet reconstitué s’ajuste dans le tourniquet. Au-dessus du plateau, la passerelle se déplie.';

  /// fr: 'La souche du foyer et celle de la loge appartiennent au même billet.'
  @override
  String? get hint => 'La souche du foyer et celle de la loge appartiennent au même billet.';
}

// Path: stories.stage.discoveries.marks
class Translations$stories$stage$discoveries$marks$fr with DiscoveryText {
  Translations$stories$stage$discoveries$marks$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les marques au sol'
  @override
  String get name => 'Les marques au sol';

  /// fr: 'Sous le blanc, trois rangées de places apparaissent. La Lune entre par la rangée 2, l’Oiseau par la 5, le Roi par la 3.'
  @override
  String get text => 'Sous le blanc, trois rangées de places apparaissent. La Lune entre par la rangée 2, l’Oiseau par la 5, le Roi par la 3.';

  /// fr: 'Les anciennes marques ne se voient que sous le fard.'
  @override
  String? get hint => 'Les anciennes marques ne se voient que sous le fard.';
}

// Path: stories.stage.discoveries.score
class Translations$stories$stage$discoveries$score$fr with DiscoveryText {
  Translations$stories$stage$discoveries$score$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le pupitre fermé'
  @override
  String get name => 'Le pupitre fermé';

  /// fr: 'Les chiffres cliquent. Dans le livret, les machinistes ont écrit « Avant le salut, laisse seulement le centre allumé ».'
  @override
  String get text => 'Les chiffres cliquent. Dans le livret, les machinistes ont écrit « Avant le salut, laisse seulement le centre allumé ».';

  /// fr: 'Les numéros de rangée ont marqué le sol.'
  @override
  String? get hint => 'Les numéros de rangée ont marqué le sol.';
}

// Path: stories.stage.discoveries.threshold
class Translations$stories$stage$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$stage$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le décor derrière la toile'
  @override
  String get name => 'Le décor derrière la toile';

  /// fr: 'En écartant la toile peinte tu découvres tout un petit théâtre à hauteur de tes genoux. Une femme travaille derrière le modèle. Sa blouse porte les mêmes reprises que ton costume.'
  @override
  String get text =>
      'En écartant la toile peinte tu découvres tout un petit théâtre à hauteur de tes genoux. Une femme travaille derrière le modèle. Sa blouse porte les mêmes reprises que ton costume.';

  /// fr: 'Fais ressortir les marques de la doublure.'
  @override
  String? get hint => 'Fais ressortir les marques de la doublure.';
}

// Path: stories.stage.discoveries.diagram
class Translations$stories$stage$discoveries$diagram$fr with DiscoveryText {
  Translations$stories$stage$discoveries$diagram$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le schéma des lampes'
  @override
  String get name => 'Le schéma des lampes';

  /// fr: 'Chaque touche inverse sa lampe et les lampes immédiatement voisines. Un point clair représente une lampe allumée. Le registre de fosse porte la consigne de répétition.'
  @override
  String get text => 'Chaque touche inverse sa lampe et les lampes immédiatement voisines. Un point clair représente une lampe allumée. Le registre de fosse porte la consigne de répétition.';
}

// Path: stories.stage.discoveries.practice
class Translations$stories$stage$discoveries$practice$fr with DiscoveryText {
  Translations$stories$stage$discoveries$practice$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Répéter le noir'
  @override
  String get name => 'Répéter le noir';

  /// fr: 'Le noir se fait. Dans la fosse, un escalier que la lumière cachait prend forme.'
  @override
  String get text => 'Le noir se fait. Dans la fosse, un escalier que la lumière cachait prend forme.';

  /// fr: 'Le centre commande les trois lampes. Les bords en commandent deux.'
  @override
  String? get hint => 'Le centre commande les trois lampes. Les bords en commandent deux.';
}

// Path: stories.stage.discoveries.reed
class Translations$stories$stage$discoveries$reed$fr with DiscoveryText {
  Translations$stories$stage$discoveries$reed$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La sourdine'
  @override
  String get name => 'La sourdine';

  /// fr: 'Entre les cordes, une sourdine en feutre porte encore une petite étiquette « SALUT ».'
  @override
  String get text => 'Entre les cordes, une sourdine en feutre porte encore une petite étiquette « SALUT ».';
}

// Path: stories.stage.discoveries.piano
class Translations$stories$stage$discoveries$piano$fr with DiscoveryText {
  Translations$stories$stage$discoveries$piano$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le piano qui applaudit'
  @override
  String get name => 'Le piano qui applaudit';

  /// fr: 'La sourdine étouffe les applaudissements mécaniques. À présent tu entends distinctement le pas du Masque qui vient saluer.'
  @override
  String get text => 'La sourdine étouffe les applaudissements mécaniques. À présent tu entends distinctement le pas du Masque qui vient saluer.';

  /// fr: 'Un morceau de feutre traîne entre les cordes.'
  @override
  String? get hint => 'Un morceau de feutre traîne entre les cordes.';
}

// Path: stories.stage.discoveries.lise
class Translations$stories$stage$discoveries$lise$fr with DiscoveryText {
  Translations$stories$stage$discoveries$lise$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cahier de Lise'
  @override
  String get name => 'Le cahier de Lise';

  /// fr: '« N’ayez pas honte d’applaudir quand vous avez peur. Moi aussi j’applaudis pour savoir si j’ai encore des mains. » La suite est de ta propre écriture.'
  @override
  String get text => '« N’ayez pas honte d’applaudir quand vous avez peur. Moi aussi j’applaudis pour savoir si j’ai encore des mains. » La suite est de ta propre écriture.';
}

// Path: stories.stage.discoveries.bench
class Translations$stories$stage$discoveries$bench$fr with DiscoveryText {
  Translations$stories$stage$discoveries$bench$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tabouret de l’accompagnateur'
  @override
  String get name => 'Le tabouret de l’accompagnateur';

  /// fr: 'Sous le coussin, une feuille d’écolier. Quelqu’un a compté les marches de l’escalier de scène, treize, et dessiné un bonhomme qui tombe à la neuvième. En bas : « Je l’ai vu tomber. Personne ne me l’a demandé. »'
  @override
  String get text =>
      'Sous le coussin, une feuille d’écolier. Quelqu’un a compté les marches de l’escalier de scène, treize, et dessiné un bonhomme qui tombe à la neuvième. En bas : « Je l’ai vu tomber. Personne ne me l’a demandé. »';
}

// Path: stories.stage.discoveries.final
class Translations$stories$stage$discoveries$final$fr with DiscoveryText {
  Translations$stories$stage$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Prendre la poursuite'
  @override
  String get name => 'Prendre la poursuite';

  /// fr: 'Une île de lumière se dessine au centre. Le Masque y avance et le reste du théâtre disparaît dans le noir.'
  @override
  String get text => 'Une île de lumière se dessine au centre. Le Masque y avance et le reste du théâtre disparaît dans le noir.';

  /// fr: 'Sur le plateau, le livret enfermé dans le pupitre donne la conduite du salut.'
  @override
  String? get hint => 'Sur le plateau, le livret enfermé dans le pupitre donne la conduite du salut.';
}

// Path: stories.stage.discoveries.tribute
class Translations$stories$stage$discoveries$tribute$fr with DiscoveryText {
  Translations$stories$stage$discoveries$tribute$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Offrir le bouquet'
  @override
  String get name => 'Offrir le bouquet';

  /// fr: 'Tu poses le bouquet sur la marque de Lise, là où elle aurait dû saluer. Le Masque s’arrête net. Il peut voler un rôle laissé dans l’ombre, pas une révérence qui a déjà reçu ses fleurs. Il recule jusque dans la poursuite.'
  @override
  String get text =>
      'Tu poses le bouquet sur la marque de Lise, là où elle aurait dû saluer. Le Masque s’arrête net. Il peut voler un rôle laissé dans l’ombre, pas une révérence qui a déjà reçu ses fleurs. Il recule jusque dans la poursuite.';

  /// fr: 'Le Masque attend un salut. Au foyer, un bouquet n’a jamais trouvé sa destinataire.'
  @override
  String? get hint => 'Le Masque attend un salut. Au foyer, un bouquet n’a jamais trouvé sa destinataire.';
}

// Path: stories.stage.discoveries.model
class Translations$stories$stage$discoveries$model$fr with DiscoveryText {
  Translations$stories$stage$discoveries$model$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Régler la rampe de la maquette'
  @override
  String get name => 'Régler la rampe de la maquette';

  /// fr: 'Les deux lampes des coulisses projettent chacune une ombre. Elles se rejoignent au milieu, sur la découpe d’une porte. Tu passes l’ongle dans la fente. Derrière, quelqu’un tire une aiguille.'
  @override
  String get text =>
      'Les deux lampes des coulisses projettent chacune une ombre. Elles se rejoignent au milieu, sur la découpe d’une porte. Tu passes l’ongle dans la fente. Derrière, quelqu’un tire une aiguille.';
}

// Path: stories.stage.discoveries.cast
class Translations$stories$stage$discoveries$cast$fr with DiscoveryText {
  Translations$stories$stage$discoveries$cast$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le registre des emplois'
  @override
  String get name => 'Le registre des emplois';

  /// fr: 'La Lune porte de l’argent, l’Oiseau de l’or et le Roi du cuivre. La couturière posait leur doublure dans des étoffes différentes pour pouvoir reconnaître les manteaux dans le noir.'
  @override
  String get text =>
      'La Lune porte de l’argent, l’Oiseau de l’or et le Roi du cuivre. La couturière posait leur doublure dans des étoffes différentes pour pouvoir reconnaître les manteaux dans le noir.';
}

// Path: stories.stage.discoveries.audience
class Translations$stories$stage$discoveries$audience$fr with DiscoveryText {
  Translations$stories$stage$discoveries$audience$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La boîte des figurines'
  @override
  String get name => 'La boîte des figurines';

  /// fr: 'Dans la boîte du théâtre miniature, une figurine est rangée à part. Un garçon peint à la main, plus petit que les autres, les mains déjà jointes pour applaudir. Son socle porte une date : le soir de ta générale.'
  @override
  String get text =>
      'Dans la boîte du théâtre miniature, une figurine est rangée à part. Un garçon peint à la main, plus petit que les autres, les mains déjà jointes pour applaudir. Son socle porte une date : le soir de ta générale.';
}

// Path: stories.stage.discoveries.seam
class Translations$stories$stage$discoveries$seam$fr with DiscoveryText {
  Translations$stories$stage$discoveries$seam$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter la couturière'
  @override
  String get name => 'Écouter la couturière';

  /// fr: 'La couturière a entendu Lise répéter depuis la loge, alors que le public voyait déjà la Lune sur scène. Le Masque avait volé son entrée. Une feuille de conduite se trouve à la cabine des bruits.'
  @override
  String get text =>
      'La couturière a entendu Lise répéter depuis la loge, alors que le public voyait déjà la Lune sur scène. Le Masque avait volé son entrée. Une feuille de conduite se trouve à la cabine des bruits.';
}

// Path: stories.stage.discoveries.lining
class Translations$stories$stage$discoveries$lining$fr with DiscoveryText {
  Translations$stories$stage$discoveries$lining$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le nuancier cousu'
  @override
  String get name => 'Le nuancier cousu';

  /// fr: 'Argent est doublé de lin, cuivre de soie, or de laine. Trois ourlets sont préparés de gauche à droite pour le Roi, l’Oiseau, la Lune.'
  @override
  String get text => 'Argent est doublé de lin, cuivre de soie, or de laine. Trois ourlets sont préparés de gauche à droite pour le Roi, l’Oiseau, la Lune.';
}

// Path: stories.stage.discoveries.coat
class Translations$stories$stage$discoveries$coat$fr with DiscoveryText {
  Translations$stories$stage$discoveries$coat$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Monter les doublures'
  @override
  String get name => 'Monter les doublures';

  /// fr: 'Au revers du manteau tu retrouves le tracé des pas de Lise. Le lin rêche marque le salut et la soie glissante indique les déplacements.'
  @override
  String get text => 'Au revers du manteau tu retrouves le tracé des pas de Lise. Le lin rêche marque le salut et la soie glissante indique les déplacements.';

  /// fr: 'Croise le registre des emplois et le nuancier de la couturière.'
  @override
  String? get hint => 'Croise le registre des emplois et le nuancier de la couturière.';
}

// Path: stories.stage.discoveries.foley
class Translations$stories$stage$discoveries$foley$fr with DiscoveryText {
  Translations$stories$stage$discoveries$foley$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les accessoires de l’orage'
  @override
  String get name => 'Les accessoires de l’orage';

  /// fr: 'Le sable roule pour la pluie, une plaque souple vibre pour le tonnerre, des cailloux tombent pour les pas. La feuille de Lise raconte « on entend l’averse, quelqu’un s’approche, le ciel éclate, les pas s’éloignent ».'
  @override
  String get text =>
      'Le sable roule pour la pluie, une plaque souple vibre pour le tonnerre, des cailloux tombent pour les pas. La feuille de Lise raconte « on entend l’averse, quelqu’un s’approche, le ciel éclate, les pas s’éloignent ».';
}

// Path: stories.stage.discoveries.cue
class Translations$stories$stage$discoveries$cue$fr with DiscoveryText {
  Translations$stories$stage$discoveries$cue$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Jouer le bruitage'
  @override
  String get name => 'Jouer le bruitage';

  /// fr: 'La scène invisible se déroule dans les enceintes. La porte du studio de danse s’entrouvre au son des derniers pas.'
  @override
  String get text => 'La scène invisible se déroule dans les enceintes. La porte du studio de danse s’entrouvre au son des derniers pas.';

  /// fr: 'Fais correspondre chaque bruit de la feuille à son accessoire.'
  @override
  String? get hint => 'Fais correspondre chaque bruit de la feuille à son accessoire.';
}

// Path: stories.stage.discoveries.steps
class Translations$stories$stage$discoveries$steps$fr with DiscoveryText {
  Translations$stories$stage$discoveries$steps$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La leçon au parquet'
  @override
  String get name => 'La leçon au parquet';

  /// fr: 'Lise s’est dessinée de face dans le miroir. Son reflet va à cour, salue, va à jardin, revient à jardin. La danseuse réelle échange les côtés, jamais le salut.'
  @override
  String get text => 'Lise s’est dessinée de face dans le miroir. Son reflet va à cour, salue, va à jardin, revient à jardin. La danseuse réelle échange les côtés, jamais le salut.';
}

// Path: stories.stage.discoveries.restore
class Translations$stories$stage$discoveries$restore$fr with DiscoveryText {
  Translations$stories$stage$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Endosser le rôle de Lise'
  @override
  String get name => 'Endosser le rôle de Lise';

  /// fr: 'Tu danses enfin son entrée réelle. Le vieux théâtre cesse de la garder en doublure. Il reste un Masque sur scène, privé de tous les pas qu’il lui avait pris.'
  @override
  String get text => 'Tu danses enfin son entrée réelle. Le vieux théâtre cesse de la garder en doublure. Il reste un Masque sur scène, privé de tous les pas qu’il lui avait pris.';

  /// fr: 'Retrouve le manteau de la couturière et lis la leçon au parquet.'
  @override
  String? get hint => 'Retrouve le manteau de la couturière et lis la leçon au parquet.';
}

// Path: stories.stage.witnesses.voice
class Translations$stories$stage$witnesses$voice$fr with WitnessText {
  Translations$stories$stage$witnesses$voice$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La guichetière'
  @override
  String get name => 'La guichetière';

  /// fr: 'Je reconnaissais Lise à ses pas avant même que le rideau ne se lève.'
  @override
  String get aside => 'Je reconnaissais Lise à ses pas avant même que le rideau ne se lève.';

  /// fr: 'Je garde sa loge comme elle l’a laissée. La Lune cousait des fleurs dans ses doublures. Si tu vois Lise, dis-lui que la recette a payé le chauffage.'
  @override
  String get greeting => 'Je garde sa loge comme elle l’a laissée. La Lune cousait des fleurs dans ses doublures. Si tu vois Lise, dis-lui que la recette a payé le chauffage.';
}

// Path: stories.stage.witnesses.final
class Translations$stories$stage$witnesses$final$fr with WitnessText {
  Translations$stories$stage$witnesses$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le Masque'
  @override
  String get name => 'Le Masque';

  /// fr: 'Regarde bien quelle main je lève.'
  @override
  String get aside => 'Regarde bien quelle main je lève.';

  /// fr: 'À ton tour, Billy. Si je vais à jardin, de quel côté s’ouvre ton reflet ?'
  @override
  String get greeting => 'À ton tour, Billy. Si je vais à jardin, de quel côté s’ouvre ton reflet ?';
}

// Path: stories.stage.witnesses.seam
class Translations$stories$stage$witnesses$seam$fr with WitnessText {
  Translations$stories$stage$witnesses$seam$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La couturière'
  @override
  String get name => 'La couturière';

  /// fr: 'Elle faisait ses ourlets de la main gauche. Montre-moi une doublure, je te dirai si elle est d’elle.'
  @override
  String get aside => 'Elle faisait ses ourlets de la main gauche. Montre-moi une doublure, je te dirai si elle est d’elle.';

  /// fr: 'J’entendais Lise répéter derrière cette porte. À la même seconde, la salle applaudissait la Lune. Tiens, la cabine des bruits a gardé la feuille de conduite.'
  @override
  String get greeting => 'J’entendais Lise répéter derrière cette porte. À la même seconde, la salle applaudissait la Lune. Tiens, la cabine des bruits a gardé la feuille de conduite.';
}

// Path: stories.stage.puzzles.bell
class Translations$stories$stage$puzzles$bell$fr with PuzzleText {
  Translations$stories$stage$puzzles$bell$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Annonce les trois rôles qui entrent après l’aube.'
  @override
  String get prompt => 'Annonce les trois rôles qui entrent après l’aube.';

  @override
  List<String> get labels => [
    'Nuit',
    'Roi',
    'Oiseau',
    'Lune',
  ];
}

// Path: stories.stage.puzzles.score
class Translations$stories$stage$puzzles$score$fr with PuzzleText {
  Translations$stories$stage$puzzles$score$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Règle chaque rangée sur l’entrée de son interprète.'
  @override
  String get prompt => 'Règle chaque rangée sur l’entrée de son interprète.';

  @override
  List<String> get labels => [
    'Roi',
    'Lune',
    'Oiseau',
  ];
  @override
  List<String>? get positions => [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
  ];
}

// Path: stories.stage.puzzles.practice
class Translations$stories$stage$puzzles$practice$fr with PuzzleText {
  Translations$stories$stage$puzzles$practice$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Répétition. Éteins les trois lampes de poursuite.'
  @override
  String get prompt => 'Répétition. Éteins les trois lampes de poursuite.';

  @override
  List<String> get labels => [
    'Jardin',
    'Centre',
    'Cour',
  ];
}

// Path: stories.stage.puzzles.final
class Translations$stories$stage$puzzles$final$fr with PuzzleText {
  Translations$stories$stage$puzzles$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le Masque vole les rôles laissés dans l’ombre. Reproduis l’éclairage du livret.'
  @override
  String get prompt => 'Le Masque vole les rôles laissés dans l’ombre. Reproduis l’éclairage du livret.';

  @override
  List<String> get labels => [
    'Jardin',
    'Centre',
    'Cour',
  ];
}

// Path: stories.stage.puzzles.model
class Translations$stories$stage$puzzles$model$fr with PuzzleText {
  Translations$stories$stage$puzzles$model$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Trois tirettes commandent la rampe de la maquette. Une tirette inverse sa lampe et celles qui la touchent. Sur le socle, deux marques de brûlure, une à jardin, une à cour. Le milieu doit rester dans le noir.'
  @override
  String get prompt =>
      'Trois tirettes commandent la rampe de la maquette. Une tirette inverse sa lampe et celles qui la touchent. Sur le socle, deux marques de brûlure, une à jardin, une à cour. Le milieu doit rester dans le noir.';

  @override
  List<String> get labels => [
    'Jardin',
    'Milieu',
    'Cour',
  ];
}

// Path: stories.stage.puzzles.seam
class Translations$stories$stage$puzzles$seam$fr with PuzzleText {
  Translations$stories$stage$puzzles$seam$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La couturière était là le soir où Lise a disparu. Quel détail de sa déposition dédouble le rôle ?'
  @override
  String get prompt => 'La couturière était là le soir où Lise a disparu. Quel détail de sa déposition dédouble le rôle ?';

  @override
  List<String> get labels => [
    'Où se trouvait Lise ?',
    'À qui était le manteau ?',
    'Qu’entendait le public ?',
  ];
  @override
  List<String>? get positions => [
    'Lise parlait en loge pendant son entrée',
    'Les fauteuils étaient numérotés',
    'Une manche était trop courte',
  ];
  @override
  List<String>? get replies => [
    '« Dans la loge. Elle m’a demandé si je pouvais refaire la manche. Elle parlait tout bas. Nous avons entendu les premiers applaudissements derrière le mur. »',
    '« Il n’y avait qu’un manteau de lune, mais j’avais cousu deux doublures. Je faisais toujours une réserve. Une nuit toute la réserve a disparu. »',
    '« Le souffle de l’orage, puis des pas. La première spectatrice a crié “La Lune !” avant que j’aie coupé le dernier fil. »',
  ];
}

// Path: stories.stage.puzzles.testimony
class Translations$stories$stage$puzzles$testimony$fr with PuzzleText {
  Translations$stories$stage$puzzles$testimony$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La guichetière a vu la Lune entrer ce soir-là. Compare son souvenir à la déposition de la couturière et à son nuancier.'
  @override
  String get prompt => 'La guichetière a vu la Lune entrer ce soir-là. Compare son souvenir à la déposition de la couturière et à son nuancier.';

  @override
  List<String> get labels => [
    'Qu’avez-vous vu entrer ?',
    'Que portait la Lune ?',
    'Qui a salué à la fin ?',
  ];
  @override
  List<String>? get positions => [
    'Lise est entrée en retard.',
    'Quelqu’un d’autre portait le manteau de la Lune.',
    'La guichetière a confondu la Lune et l’Oiseau.',
  ];
  @override
  List<String>? get replies => [
    '« La Lune, sur ses marques, à la seconde près. Lise n’a jamais raté une entrée. »',
    '« Son manteau d’argent. Quand elle a tourné, j’ai vu luire la doublure. De la soie, toute lisse. »',
    '« Personne. La salle a applaudi un cercle de lumière vide. »',
  ];
}

// Path: stories.stage.puzzles.coat
class Translations$stories$stage$puzzles$coat$fr with PuzzleText {
  Translations$stories$stage$puzzles$coat$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Choisis les trois doublures dans leur ordre sur la table.'
  @override
  String get prompt => 'Choisis les trois doublures dans leur ordre sur la table.';

  @override
  List<String> get labels => [
    'Lin',
    'Laine',
    'Soie',
  ];
}

// Path: stories.stage.puzzles.cue
class Translations$stories$stage$puzzles$cue$fr with PuzzleText {
  Translations$stories$stage$puzzles$cue$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Reporte la feuille de Lise sur la conduite : un accessoire par temps.'
  @override
  String get prompt => 'Reporte la feuille de Lise sur la conduite : un accessoire par temps.';

  @override
  List<String> get labels => [
    'Plaque',
    'Sable',
    'Cailloux',
  ];
}

// Path: stories.stage.puzzles.restore
class Translations$stories$stage$puzzles$restore$fr with PuzzleText {
  Translations$stories$stage$puzzles$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Danse la phrase réelle en inversant les côtés du reflet.'
  @override
  String get prompt => 'Danse la phrase réelle en inversant les côtés du reflet.';

  @override
  List<String> get labels => [
    'Jardin',
    'Salut',
    'Cour',
  ];
}
