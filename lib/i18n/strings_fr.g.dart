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
  late final Translations$inquiry$fr inquiry = Translations$inquiry$fr.internal(_root);
  late final Translations$journal$fr journal = Translations$journal$fr.internal(_root);
  late final Translations$juggling$fr juggling = Translations$juggling$fr.internal(_root);
  late final Translations$menu$fr menu = Translations$menu$fr.internal(_root);
  late final Translations$prologue$fr prologue = Translations$prologue$fr.internal(_root);
  late final Translations$rails$fr rails = Translations$rails$fr.internal(_root);
  late final Translations$response$fr response = Translations$response$fr.internal(_root);
  late final Translations$settings$fr settings = Translations$settings$fr.internal(_root);
  late final Translations$staging$fr staging = Translations$staging$fr.internal(_root);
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

  /// fr: 'Choisis l’objet à assembler avec « ${item} ».'
  String choosePartner({required Object item}) => 'Choisis l’objet à assembler avec « ${item} ».';

  /// fr: 'Le sac est vide. Examine les objets qui t’entourent.'
  String get empty => 'Le sac est vide. Examine les objets qui t’entourent.';

  /// fr: 'Ces deux objets ne s’assemblent pas.'
  String get cannotCombine => 'Ces deux objets ne s’assemblent pas.';
}

// Path: broadcast
class Translations$broadcast$fr {
  Translations$broadcast$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quatre coups sur le bois'
  String get title => 'Quatre coups sur le bois';

  /// fr: 'Un coup sur le bois, puis trois autres. Tu relèves la tête de la table de gravure. Freddy est là, devant toi, le poing posé sur un rondin. Billy lui retient le poignet. « Refais-le », souffle Adrian.'
  String get interruption =>
      'Un coup sur le bois, puis trois autres. Tu relèves la tête de la table de gravure. Freddy est là, devant toi, le poing posé sur un rondin. Billy lui retient le poignet. « Refais-le », souffle Adrian.';

  /// fr: 'Demander à Freddy de recommencer'
  String get askFreddy => 'Demander à Freddy de recommencer';

  /// fr: 'Demander à Billy pourquoi il le retient'
  String get askBilly => 'Demander à Billy pourquoi il le retient';

  /// fr: 'Freddy frappe quatre fois. « Papa travaillait de nuit au phare. On frappait sur le micro pour lui dire bonsoir. » Au dernier coup, une bague tinte. Pourtant, Freddy te montre ses mains : il n’en porte aucune. Adrian, lui, fait tourner la sienne autour de son doigt.'
  String get freddy =>
      'Freddy frappe quatre fois. « Papa travaillait de nuit au phare. On frappait sur le micro pour lui dire bonsoir. » Au dernier coup, une bague tinte. Pourtant, Freddy te montre ses mains : il n’en porte aucune. Adrian, lui, fait tourner la sienne autour de son doigt.';

  /// fr: 'Billy soulève le poignet de Freddy. « La première fois, Adrian avait frappé avec nous. Avec sa bague. Écoute le dernier coup. » Sur la cire, le petit tintement. Adrian sourit.'
  String get billy => 'Billy soulève le poignet de Freddy. « La première fois, Adrian avait frappé avec nous. Avec sa bague. Écoute le dernier coup. » Sur la cire, le petit tintement. Adrian sourit.';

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

  /// fr: 'La route du matin'
  String get morningRoad => 'La route du matin';

  /// fr: 'Revoir les récits'
  String get revisit => 'Revoir les récits';

  /// fr: 'La sixième histoire'
  String get sixthStory => 'La sixième histoire';

  /// fr: 'La voix au bout du fil'
  String get voiceOnLine => 'La voix au bout du fil';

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

  /// fr: 'Personne suivante'
  String get next => 'Personne suivante';

  /// fr: 'Personne précédente'
  String get previous => 'Personne précédente';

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
      '« Ta première veillée, hein ? Ici, chacun raconte une histoire de tueur, et c’est toi qui joues le héros. Si tu y laisses ta peau, on te garde ton rondin. »',
      '« Qui a mis mon banc dans le courant d’air ? » Billy se décale pour te faire une place. « Tiens, le meilleur siège de la salle. »',
      '« Garde tes chaussures cette nuit. Ça pique, les bogues de châtaigne. » Jason en décroche une de sa semelle.',
      '« Pile, Freddy fait le petit déjeuner. Face, on mange froid. » Michael lance sa pièce. « Ça revient au même », dit Billy.',
      '« Moi, je passerai en dernier. Comme ça, je vous aurai tous écoutés. »',
      'Ton sac tient tout juste sur le rondin, entre deux autres. Derrière les pins passe la route du car.',
    ],
    [
      'Freddy essore le bord de son chapeau. « Trois semaines sans une goutte. Alors, ce petit parapluie jaune avec les miens… On n’était que quatre dans la classe. »',
      '« À douze ans, je pleurais sur commande. Un soir, quelqu’un a applaudi avant même que je commence. »',
      'Jason te passe une tasse. « Attends un peu. L’an dernier, Billy s’est brûlé la langue. » « J’ai joué tout un acte comme ça ! » proteste Billy.',
      '« J’aime quand un comédien rate sa révérence. Pendant une seconde, on voit la personne derrière. »',
      'Adrian dessine un rideau dans la terre du bout du pied.',
      'Un premier moustique se pose sur ta manche.',
    ],
    [
      'Freddy tapote la poche de sa veste. « Ma photo n’a pas fini de se développer. »',
      'Billy relève le bas de son pantalon et te montre la cicatrice sur son tibia. « Freddy a signé mon plâtre avec son nom de détective. »',
      '« Quand ma mère tardait à rentrer, elle disait qu’elle avait pris le chemin long. Il n’y a jamais eu de chemin long. »',
      'Michael pose sa pièce sur le genou gauche de Billy. « Et cette jambe, ça va ? » Billy lève la jambe, la pièce tombe… et ressort de la poche de Michael. Les deux éclatent de rire.',
      '« Je me souviens du bac », dit Adrian. Jason lève le nez. « Tu venais déjà au lac, toi ? »',
      'Il fait nuit noire. Tu distingues encore la rive, mais plus son reflet dans le lac.',
    ],
    [
      'Freddy jette un œil sous le banc. « Bizarre. J’aurais juré entendre un tram. »',
      'Billy applaudit tout bas. « Je me réchauffe les mains, Michael. Ne te fais pas d’idées. »',
      '« Demain, je retourne à la pépinière. Je veux voir ce qui a poussé. »',
      '« C’est un clown qui m’a appris ce tour. Il rendait la monnaie à des gens qui n’avaient rien payé. »',
      'Adrian garde les mains dans ses manches. Pourtant, on entend une pièce tourner.',
      'Les braises ont pris la forme des pierres du gué.',
    ],
    [
      'Freddy a déjà remis son chapeau. « Et si on filait avant sa dernière histoire ? »',
      'Billy regarde Adrian. « Tu faisais partie de la troupe, toi ? »',
      'Jason tend l’oreille. Un poste de radio grésille derrière la ligne des arbres.',
      'Michael a perdu sa pièce. Il a cessé de la chercher dans l’herbe.',
      '« Qui sait à quoi ressemble sa propre voix quand il dort ? »',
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

  /// fr: 'Retrouver les autres'
  String get rejoinGroup => 'Retrouver les autres';

  Map<String, String> get enterStory => {
    'noir': 'Fouiller la ruelle',
    'stage': 'Répondre à l’appel',
    'forest': 'Suivre les balises',
    'circus': 'Approcher du guichet',
    'radio': 'Prendre ton tour de veille',
    'dawn': 'Chercher de l’aide',
  };

  /// fr: 'Appeler les autres'
  String get callFriends => 'Appeler les autres';

  List<String> get goodbyes => [
    'Tu soulèves le bord de son chapeau. « Freddy, le car arrive. » Une goutte glisse sur sa joue. Cette fois, c’est toi qui l’essuies.',
    '« Tu peux te relever, Billy. Le numéro est fini. » Tu attends encore un peu. D’habitude, c’est là qu’il ouvre un œil.',
    'Tu ramènes sa veste sur ses épaules. Une page de son carnet dépasse de la poche. Il a dessiné le chemin du retour pour toi.',
    'Tu déplies doucement ses doigts. La pièce a laissé un petit cercle blanc dans sa paume. « Demain, c’est moi qui fais le petit déjeuner. » Tu n’arrives pas à lui lâcher la main.',
  ];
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

  /// fr: 'Conception et scénario'
  String get author => 'Conception et scénario';

  /// fr: 'Image et son'
  String get artAndSound => 'Image et son';

  /// fr: 'Les personnages, les décors des récits et les bruitages ont été créés pour le jeu. Les musiques des six récits ont été composées pour le jeu avec les instruments de FluidR3, la banque de sons de Frank Wen. La clairière du lac et la photo du dépôt de tram ont été réalisées avec ImageGen.'
  String get artAndSoundCredits =>
      'Les personnages, les décors des récits et les bruitages ont été créés pour le jeu. Les musiques des six récits ont été composées pour le jeu avec les instruments de FluidR3, la banque de sons de Frank Wen. La clairière du lac et la photo du dépôt de tram ont été réalisées avec ImageGen.';

  /// fr: 'Typographie'
  String get fonts => 'Typographie';

  /// fr: 'Barlow Condensed de Jeremy Tribby Spectral de Production Type'
  String get fontCredits => 'Barlow Condensed de Jeremy Tribby\nSpectral de Production Type';

  /// fr: 'SIL Open Font License 1.1'
  String get fontLicense => 'SIL Open Font License 1.1';

  /// fr: 'À celles et ceux qui attendaient leur tour pour raconter une histoire.'
  String get dedication => 'À celles et ceux qui attendaient leur tour pour raconter une histoire.';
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

  /// fr: 'Recommencer'
  String get restart => 'Recommencer';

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

  /// fr: 'La mélodie se joue d’un bout à l’autre.'
  String get rollPlays => 'La mélodie se joue d’un bout à l’autre.';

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

  /// fr: 'Rien que du souffle. Essaie un autre poste.'
  String get noReply => 'Rien que du souffle. Essaie un autre poste.';

  /// fr: 'Le signal tient. Quelqu’un répond.'
  String get heardCall => 'Le signal tient. Quelqu’un répond.';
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

  /// fr: 'Le numéro d’Émile'
  String get circusTitle => 'Le numéro d’Émile';

  /// fr: 'Les flashs de Blanc'
  String get noirTitle => 'Les flashs de Blanc';

  /// fr: 'La marche de l’Ombre'
  String get forestTitle => 'La marche de l’Ombre';

  /// fr: 'Dans le miroir, le Masque danse une phrase. Réponds-lui geste par geste en inversant les côtés : jardin (à gauche, vu de la salle) devient cour (à droite), et inversement. Le salut, au centre, ne change pas.'
  String get stageRules =>
      'Dans le miroir, le Masque danse une phrase. Réponds-lui geste par geste en inversant les côtés : jardin (à gauche, vu de la salle) devient cour (à droite), et inversement. Le salut, au centre, ne change pas.';

  /// fr: 'Rejoins le septième porche. Blanc arme son appareil, vise, puis déclenche deux fois de suite. Avance pendant qu’il recharge. Quand il vise, ne bouge plus : immobile, tu te fonds dans la photo.'
  String get noirRules =>
      'Rejoins le septième porche. Blanc arme son appareil, vise, puis déclenche deux fois de suite. Avance pendant qu’il recharge. Quand il vise, ne bouge plus : immobile, tu te fonds dans la photo.';

  /// fr: 'Une voix brouille ton bulletin. Le ruban annonce comment le signal va bouger : une flèche le décale d’un cran vers le haut ou vers le bas, un trait plat le laisse en place. Suis chaque flèche sur le cadran (après 3, on revient à 0). Au bout de six réglages réussis, ton bulletin passe.'
  String get radioRules =>
      'Une voix brouille ton bulletin. Le ruban annonce comment le signal va bouger : une flèche le décale d’un cran vers le haut ou vers le bas, un trait plat le laisse en place. Suis chaque flèche sur le cadran (après 3, on revient à 0). Au bout de six réglages réussis, ton bulletin passe.';

  /// fr: 'Prends la cloche, puis gagne la sortie. Tous les deux pas, l’Ombre avance d’une case vers toi par le plus court chemin. Quand tu fais sonner la cloche, l’Ombre suit l’écho pendant quatre déplacements au lieu de te suivre.'
  String get forestRules =>
      'Prends la cloche, puis gagne la sortie. Tous les deux pas, l’Ombre avance d’une case vers toi par le plus court chemin. Quand tu fais sonner la cloche, l’Ombre suit l’écho pendant quatre déplacements au lieu de te suivre.';

  /// fr: 'Trois cercles sont tracés dans la sciure. Regarde la traînée de la balle qui redescend et place-toi dans le cercle où elle va tomber. Rien ne presse. Rattrape neuf balles pour finir le numéro.'
  String get circusRules =>
      'Trois cercles sont tracés dans la sciure. Regarde la traînée de la balle qui redescend et place-toi dans le cercle où elle va tomber. Rien ne presse. Rattrape neuf balles pour finir le numéro.';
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

  /// fr: 'Blanc arme'
  String get cocking => 'Blanc arme';

  /// fr: 'Blanc réarme'
  String get rearming => 'Blanc réarme';

  /// fr: 'Blanc observe'
  String get watching => 'Blanc observe';

  /// fr: 'Blanc vise · flash imminent'
  String get aiming => 'Blanc vise · flash imminent';

  /// fr: 'L’Ombre écoute.'
  String get listening => 'L’Ombre écoute.';

  /// fr: 'Écho · ${steps} pas'
  String echo({required Object steps}) => 'Écho · ${steps} pas';

  /// fr: 'Voir la fin du récit'
  String get finish => 'Voir la fin du récit';

  /// fr: 'Raté · la confrontation reprend au début'
  String get caught => 'Raté · la confrontation reprend au début';

  /// fr: 'Deux flashs d’affilée'
  String get doubleFlash => 'Deux flashs d’affilée';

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

  /// fr: 'Refais la phrase du Masque en inversant jardin et cour.'
  String get stageHint => 'Refais la phrase du Masque en inversant jardin et cour.';

  /// fr: 'Suis la première flèche du ruban de transmission.'
  String get radioHint => 'Suis la première flèche du ruban de transmission.';

  /// fr: 'Avance entre deux flashs. Fige-toi quand Blanc vise.'
  String get noirHint => 'Avance entre deux flashs. Fige-toi quand Blanc vise.';

  /// fr: 'Rapporte la cloche jusqu’à la sortie sans laisser l’Ombre te rejoindre.'
  String get forestHint => 'Rapporte la cloche jusqu’à la sortie sans laisser l’Ombre te rejoindre.';

  /// fr: 'Suis la balle qui redescend. Choisis son cercle d’arrivée.'
  String get circusHint => 'Suis la balle qui redescend. Choisis son cercle d’arrivée.';

  /// fr: 'Reflet : ${phrase} · geste ${step}'
  String reflection({required Object phrase, required Object step}) => 'Reflet : ${phrase}   ·   geste ${step}';

  /// fr: 'Canal ${channel} ${ribbon}'
  String channel({required Object channel, required Object ribbon}) => 'Canal ${channel}    ${ribbon}';

  /// fr: 'D’ici, tu vois la petite cloche, à deux pas vers l’est. La sortie, marquée d’un fanion, est au nord-est, de l’autre côté des ronces. Chaque fois que tu marches, l’Ombre avance aussi.'
  String get forestSurvey =>
      'D’ici, tu vois la petite cloche, à deux pas vers l’est. La sortie, marquée d’un fanion, est au nord-est, de l’autre côté des ronces. Chaque fois que tu marches, l’Ombre avance aussi.';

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

  /// fr: 'Tu appuies sur le bouton. Tu racontes le trajet, les masques, la clairière. Au dernier mot, le feu se rallume. Cinq amis se penchent vers toi. « Moi, je parlerai en dernier. » C’est la voix d’Adrian qui sort de ta bouche. Tu lâches le bouton. Ta propre voix appelle encore au secours dans le poste. Le car repart à vide.'
  String get trapped =>
      'Tu appuies sur le bouton. Tu racontes le trajet, les masques, la clairière. Au dernier mot, le feu se rallume. Cinq amis se penchent vers toi.\n\n« Moi, je parlerai en dernier. » C’est la voix d’Adrian qui sort de ta bouche. Tu lâches le bouton. Ta propre voix appelle encore au secours dans le poste. Le car repart à vide.';

  /// fr: '« Tu me prêtes ta place ? » Tu revois le garçon assis sur ta chaise. Si tu lui prêtes ta voix, qui restera dans le poste à sa place ? Par la porte ouverte, les phares du car éclairent le micro sur son crochet.'
  String get radioCall =>
      '« Tu me prêtes ta place ? »\n\nTu revois le garçon assis sur ta chaise. Si tu lui prêtes ta voix, qui restera dans le poste à sa place ?\n\nPar la porte ouverte, les phares du car éclairent le micro sur son crochet.';

  /// fr: ' Dans la vitre, cinq reflets. Émile tient sa photo par les coins. Rose a posé la sienne sur ses genoux.'
  String get reflections => '\n\nDans la vitre, cinq reflets. Émile tient sa photo par les coins. Rose a posé la sienne sur ses genoux.';

  /// fr: ' Quatre coups. Sa bague tinte sur le dernier. Sans appuyer sur le bouton d’émission, tu murmures : « Je t’ai écouté, Adrian. » Le grésillement s’interrompt.'
  String get understood => '\n\nQuatre coups. Sa bague tinte sur le dernier. Sans appuyer sur le bouton d’émission, tu murmures : « Je t’ai écouté, Adrian. » Le grésillement s’interrompt.';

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

  /// fr: 'Parler'
  String get speak => 'Parler';

  /// fr: 'Ouvrir le carnet'
  String get openNotebook => 'Ouvrir le carnet';

  /// fr: 'Ouvrir le sac'
  String get openBag => 'Ouvrir le sac';

  /// fr: 'Observer le lieu'
  String get observe => 'Observer le lieu';

  /// fr: 'Souvenir retrouvé'
  String get memento => 'Souvenir retrouvé';

  /// fr: 'Noté dans le carnet'
  String get noted => 'Noté dans le carnet';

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

  /// fr: 'Des pas approchent. Cache-toi ou quitte la pièce.'
  String get footsteps => 'Des pas approchent. Cache-toi ou quitte la pièce.';

  /// fr: 'Tu retiens ton souffle.'
  String get hidden => 'Tu retiens ton souffle.';

  /// fr: 'La silhouette t’a vu te cacher. Elle vient te chercher.'
  String get spotted => 'La silhouette t’a vu te cacher. Elle vient te chercher.';

  /// fr: 'La silhouette t’attrape. Tu reprends tes esprits un peu plus loin.'
  String get caught => 'La silhouette t’attrape. Tu reprends tes esprits un peu plus loin.';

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

  /// fr: 'La lanterne s’éteint. Approche-toi d’une lampe pour la recharger.'
  String get lanternOut => 'La lanterne s’éteint. Approche-toi d’une lampe pour la recharger.';

  /// fr: 'Il fait noir. F éteint ta lanterne pour te cacher.'
  String get darkKeyboardHint => 'Il fait noir. F éteint ta lanterne pour te cacher.';

  /// fr: 'Il fait noir. Éteins ta lanterne pour te cacher.'
  String get darkTouchHint => 'Il fait noir. Éteins ta lanterne pour te cacher.';

  /// fr: 'Lanterne : ${percent} %'
  String lanternLeft({required Object percent}) => 'Lanterne : ${percent} %';

  /// fr: 'Une forme, dans le noir'
  String get inTheDark => 'Une forme, dans le noir';

  /// fr: 'Rien à examiner à proximité.'
  String get nothingNearby => 'Rien à examiner à proximité.';

  /// fr: 'Détail troublant'
  String get clue => 'Détail troublant';

  /// fr: 'Page du souffleur'
  String get cameo => 'Page du souffleur';

  /// fr: 'Objectifs accomplis · ${done}/${total}'
  String steps({required Object done, required Object total}) => 'Objectifs accomplis · ${done}/${total}';

  /// fr: 'Le billet est à tes pieds. Appuie sur E pour le lire.'
  String get readKeyboard => 'Le billet est à tes pieds. Appuie sur E pour le lire.';

  /// fr: 'Touche le billet à tes pieds pour le lire.'
  String get readTouch => 'Touche le billet à tes pieds pour le lire.';

  /// fr: 'Le billet de Rose est resté dans le caniveau de la ruelle.'
  String get returnForTicket => 'Le billet de Rose est resté dans le caniveau de la ruelle.';

  Map<String, String> get huntStart => {
    'noir': 'Blanc s’est aperçu que son insigne avait disparu. Il fouille ton bureau, l’immeuble de Rose et le dépôt de la veille.',
    'stage': 'Au dernier rang, un fauteuil se relève. Le Masque cherche sa doublure, sur le plateau et en coulisses.',
    'forest': 'Quand tu te retournes, l’îlot est vide. L’Ombre a traversé la rivière : elle rôde dans les bois et autour des postes de garde.',
    'circus': 'Un rire passe derrière la toile. Le grand clown a quitté son cadre : il arpente la piste, les ateliers et la cour des forains.',
    'radio': 'Les tubes chauffent. Dans les couloirs de la station, quelqu’un marche avec ton pas et s’arrête quand tu t’arrêtes.',
  };
  Map<String, String> get huntEnd => {
    'noir': 'Blanc ne fouille plus. Il t’attend dans la ruelle, sous son parapluie.',
    'stage': 'Les coulisses se taisent. Le Masque t’attend sur scène pour le salut.',
    'forest': 'Les pas de l’Ombre s’éloignent vers la rivière. Le sentier est libre.',
    'circus': 'Le rire s’éteint dans les allées. Le grand clown t’attend au cercle du dernier rire.',
    'radio': 'Le souffle cesse dans les haut-parleurs. Les couloirs de la station se taisent.',
  };

  /// fr: 'Des pas approchent. Aucune cachette ici. Sors vite !'
  String get footstepsFlee => 'Des pas approchent. Aucune cachette ici. Sors vite !';

  /// fr: 'Quelqu’un est entré. Cours vers la sortie !'
  String get prowlerFlee => 'Quelqu’un est entré. Cours vers la sortie !';

  /// fr: 'La clé de la chambre est dans ton sac.'
  String get keyInBag => 'La clé de la chambre est dans ton sac.';

  /// fr: 'Utiliser la clé'
  String get useKey => 'Utiliser la clé';

  /// fr: 'Retrouver le billet de Rose.'
  String get trace => 'Retrouver le billet de Rose.';

  /// fr: 'Parler au lieutenant dans la ruelle.'
  String get report => 'Parler au lieutenant dans la ruelle.';

  /// fr: 'Freddy ! C’est le billet de Rose ?'
  String get hail => 'Freddy ! C’est le billet de Rose ?';

  /// fr: 'Le lieutenant est resté dans la ruelle. C’est lui qui a reçu le dernier appel du tram.'
  String get missingOfficer => 'Le lieutenant est resté dans la ruelle. C’est lui qui a reçu le dernier appel du tram.';

  /// fr: 'Le plan du tram est au mur du bureau.'
  String get missingMap => 'Le plan du tram est au mur du bureau.';

  /// fr: 'Dans le sac, choisis « Combiner » pour assembler deux objets.'
  String get combineHint => 'Dans le sac, choisis « Combiner » pour assembler deux objets.';

  /// fr: 'Retourner le billet'
  String get turn => 'Retourner le billet';

  /// fr: 'TRAMWAY · ALLER SIMPLE'
  String get tram => 'TRAMWAY  ·  ALLER SIMPLE';

  List<String> get stops => [
    'Ormes',
    'Pont',
    'Cloches',
    'Dépôt',
  ];
  List<String> get landmarks => [
    'Théâtre',
    'Halle',
  ];

  /// fr: '« Je descends au dernier arrêt avant le dépôt. »'
  String get hand => '« Je descends au dernier arrêt avant le dépôt. »';

  /// fr: 'Revoir la scène'
  String get replayScene => 'Revoir la scène';

  /// fr: 'Les bulles orange signalent de nouvelles questions à poser autour du feu.'
  String get returnHint => 'Les bulles orange signalent de nouvelles questions à poser autour du feu.';

  /// fr: 'Essaie de réveiller un de tes amis.'
  String get checkFriend => 'Essaie de réveiller un de tes amis.';

  List<String> get cast => [
    'L’aube réveille l’Oiseau',
    'L’Oiseau réveille le Roi',
    'Le Roi appelle la Nuit',
  ];
  List<String> get trees => [
    'A    Aulne · au bord de l’eau',
    'B    Bouleau · au milieu',
    'C    Cèdre · sur l’autre rive',
  ];
  List<String> get fares => [
    'Étoile   3 sous',
    'Lune   2 sous',
    'Soleil   5 sous',
    'Artistes   2 lunes et 1 étoile',
  ];
  List<String> get channels => [
    '1   Météo    ·    Canal 2',
    '2   Port    ·    Canal 4',
    '3   Studio    ·    Canal 6',
  ];
  List<String> get lights => [
    'Salut de Billy',
    'Seul le centre reste allumé.',
    'Suivre la craie jusqu’à la tente.',
  ];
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

  /// fr: 'Certaines pièces sont plongées dans le noir. Tu n’y vois que sous les lampes et dans le halo de ta lanterne. Elle faiblit quand tu marches et se recharge sous une lampe. Éteinte, elle te cache du monstre, mais tu dois chercher les objets à tâtons.'
  String get lantern =>
      'Certaines pièces sont plongées dans le noir. Tu n’y vois que sous les lampes et dans le halo de ta lanterne. Elle faiblit quand tu marches et se recharge sous une lampe. Éteinte, elle te cache du monstre, mais tu dois chercher les objets à tâtons.';

  /// fr: 'rejoindre un indice numéroté'
  String get reachKey => 'rejoindre un indice numéroté';

  /// fr: 'Veillée au lac de Bluestock'
  String get lake => 'Veillée au lac de Bluestock';

  /// fr: 'Ta progression est enregistrée au fur et à mesure. Après ton premier retour au feu, le menu « Récits entendus » permet de rejouer une histoire.'
  String get save => 'Ta progression est enregistrée au fur et à mesure. Après ton premier retour au feu, le menu « Récits entendus » permet de rejouer une histoire.';

  /// fr: 'Ce que tu trouves va dans ton sac. Touche un objet du sac pour le prendre en main, puis touche ce sur quoi tu veux l’utiliser. « Combiner » assemble deux objets.'
  String get items => 'Ce que tu trouves va dans ton sac. Touche un objet du sac pour le prendre en main, puis touche ce sur quoi tu veux l’utiliser. « Combiner » assemble deux objets.';

  /// fr: 'Chaque conteur a son monstre. Pendant une confrontation, rien ne bouge tant que tu n’agis pas : lis les signes, puis joue. Si ça tourne mal, la confrontation reprend aussitôt.'
  String get duels => 'Chaque conteur a son monstre. Pendant une confrontation, rien ne bouge tant que tu n’agis pas : lis les signes, puis joue. Si ça tourne mal, la confrontation reprend aussitôt.';

  /// fr: 'Le carnet garde tes observations et ton objectif du moment. Tu peux recommencer chaque énigme autant de fois que tu veux. Chaque récit cache aussi un souvenir personnel.'
  String get journal => 'Le carnet garde tes observations et ton objectif du moment. Tu peux recommencer chaque énigme autant de fois que tu veux. Chaque récit cache aussi un souvenir personnel.';

  /// fr: 'Touche un objet ou un personnage pour t’en approcher. Touche l’œil pour examiner ce qui t’entoure. Dans les réglages, les losanges signalent les objets à examiner.'
  String get inspect => 'Touche un objet ou un personnage pour t’en approcher. Touche l’œil pour examiner ce qui t’entoure. Dans les réglages, les losanges signalent les objets à examiner.';

  /// fr: 'Touche le sol pour marcher. Au feu, touche un ami pour aller le voir. Dans les récits, les portes et les bords du décor mènent aux lieux voisins. Quand personne ne te poursuit, le menu « Lieux » te ramène dans un lieu déjà visité.'
  String get walk =>
      'Touche le sol pour marcher. Au feu, touche un ami pour aller le voir. Dans les récits, les portes et les bords du décor mènent aux lieux voisins. Quand personne ne te poursuit, le menu « Lieux » te ramène dans un lieu déjà visité.';

  /// fr: 'À un moment de chaque récit, le monstre se met à te chercher dans les lieux où il n’y a pas de témoin. Le carnet indique où il rôde. Des pas derrière une porte l’annoncent, puis le bord de l’écran rougit. Cache-toi (les cachettes sont marquées par des coins clairs) ou quitte la pièce. S’il te voit te cacher, il viendra t’en tirer. Tu peux désactiver la traque dans les réglages.'
  String get chase =>
      'À un moment de chaque récit, le monstre se met à te chercher dans les lieux où il n’y a pas de témoin. Le carnet indique où il rôde. Des pas derrière une porte l’annoncent, puis le bord de l’écran rougit. Cache-toi (les cachettes sont marquées par des coins clairs) ou quitte la pièce. S’il te voit te cacher, il viendra t’en tirer. Tu peux désactiver la traque dans les réglages.';

  /// fr: 'Q D'
  String get walkKeys => 'Q D';

  /// fr: 'Marche avec les flèches. Au feu, approche-toi d’un ami pour lui parler. Dans les récits, les portes relient les pièces. Quand personne ne te poursuit, le menu « Lieux » te ramène dans un lieu déjà visité.'
  String get walkKeyboard =>
      'Marche avec les flèches. Au feu, approche-toi d’un ami pour lui parler. Dans les récits, les portes relient les pièces. Quand personne ne te poursuit, le menu « Lieux » te ramène dans un lieu déjà visité.';

  /// fr: 'Approche-toi et appuie sur E pour examiner un objet ou parler à quelqu’un. L’œil examine ce qui t’entoure. Dans les réglages, les losanges signalent les objets et affichent leur numéro.'
  String get inspectKeyboard =>
      'Approche-toi et appuie sur E pour examiner un objet ou parler à quelqu’un. L’œil examine ce qui t’entoure. Dans les réglages, les losanges signalent les objets et affichent leur numéro.';

  /// fr: 'Le principe'
  String get principleTitle => 'Le principe';

  /// fr: 'Autour du feu, cinq amis racontent chacun une histoire de tueur. Chaque conteur te prête son rôle : tu explores son récit, résous ses énigmes et affrontes son monstre. Entre deux récits, parle aux autres. Les détails troublants relevés dans les histoires t’ouvrent de nouvelles questions.'
  String get principle =>
      'Autour du feu, cinq amis racontent chacun une histoire de tueur. Chaque conteur te prête son rôle : tu explores son récit, résous ses énigmes et affrontes son monstre. Entre deux récits, parle aux autres. Les détails troublants relevés dans les histoires t’ouvrent de nouvelles questions.';

  /// fr: 'Échap'
  String get escapeKey => 'Échap';
}

// Path: inquiry
class Translations$inquiry$fr {
  Translations$inquiry$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  Map<String, ExchangeText> get cases => {
    'alibi': Translations$inquiry$cases$alibi$fr.internal(_root),
    'rose': Translations$inquiry$cases$rose$fr.internal(_root),
    'seam': Translations$inquiry$cases$seam$fr.internal(_root),
    'testimony': Translations$inquiry$cases$testimony$fr.internal(_root),
    'ferry': Translations$inquiry$cases$ferry$fr.internal(_root),
    'passenger': Translations$inquiry$cases$passenger$fr.internal(_root),
    'photographer': Translations$inquiry$cases$photographer$fr.internal(_root),
    'convoy': Translations$inquiry$cases$convoy$fr.internal(_root),
    'engineer': Translations$inquiry$cases$engineer$fr.internal(_root),
    'curfew': Translations$inquiry$cases$curfew$fr.internal(_root),
    'radio': Translations$inquiry$cases$radio$fr.internal(_root),
  };

  /// fr: 'Présenter ce détail'
  String get show => 'Présenter ce détail';

  /// fr: 'Ce que j’en déduis…'
  String get consider => 'Ce que j’en déduis…';

  /// fr: 'Réécouter'
  String get back => 'Réécouter';

  /// fr: 'Copie'
  String get copy => 'Copie';

  /// fr: 'Cire'
  String get wax => 'Cire';

  /// fr: 'Écouter les trois passages'
  String get listen => 'Écouter les trois passages';

  /// fr: 'Le poste de secours'
  String get operatorName => 'Le poste de secours';

  /// fr: 'Pièces à conviction'
  String get pocket => 'Pièces à conviction';

  /// fr: 'Ta voix dans le poste'
  String get tape => 'Ta voix dans le poste';

  List<List<String>> get returns => [
    [
      'Billy, Jason, Michael et moi. On y est tous.',
      'Montrer la place découpée',
      'Un, deux, trois, quatre… Non. On était quatre. Pourquoi Blanc a découpé ce petit ?',
      'Pour qu’on dise qu’il n’était pas là. Rose a refusé. C’est pour ça qu’il l’a tuée.',
    ],
    [
      'Tu étais où, Adrian ? Le théâtre était fermé au public.',
      'Rejouer la chute de Billy',
      'Au premier rang. Tu as raté la neuvième. Tu as ri avant de pleurer.',
      'Attends… Le petit de la photo, au premier rang… C’était toi ?',
    ],
    [
      'Maman m’a sauvé de la crue. J’étais seul dans la barque.',
      'Rapprocher les deux tailles',
      'Jason, tu viens de dire son nom. Adrian. Il est assis là.',
      'Adrian ? Je… Pourquoi je n’arrive plus à te voir sur le quai ?',
    ],
    [
      'Je lui ai rendu son portrait. Maintenant, où est passé mon sou ?',
      'Suivre le sou dans les mains',
      'Rose a gardé ta photo. Émile t’a caché dans sa caisse. Ils te protégeaient tous les deux, Adrian.',
      'Et toi, Michael ? Tu me le laisses, ce sou ?',
    ],
    [
      'À minuit, ils ont coupé avant mon prénom. Tu m’écoutes, toi ?',
      'Ôter le doigt d’Adrian du bouton',
      '… et demain, ciel clair sur le lac…',
      'Tu m’as prêté ta place. Maintenant, même quand tu te tais, je peux raconter avec ta voix.',
    ],
  ];

  /// fr: 'Montrer la pointe cassée'
  String get badge => 'Montrer la pointe cassée';

  /// fr: 'Une silhouette et un reflet. Vous avez mieux que ça, Freddy ?'
  String get deny => 'Une silhouette et un reflet. Vous avez mieux que ça, Freddy ?';

  /// fr: 'Les heures, Freddy. Lisez les heures.'
  String get order => 'Les heures, Freddy. Lisez les heures.';

  /// fr: 'Une pointe en moins, d’accord. Vous avez l’insigne pour comparer, Freddy ?'
  String get point => 'Une pointe en moins, d’accord. Vous avez l’insigne pour comparer, Freddy ?';

  List<String> get sounds => [
    'Même souffle de fond sur les deux prises.',
    'Un souffle sur la copie. Quatre sur la cire.',
    'La copie s’arrête. Quatre coups sur la cire, le dernier tinte.',
  ];
  Map<String, String> get after => {
    'blanc': 'Montrez-moi une pointe cassée sur un bout de papier, si vous y tenez. Moi, je rentre.',
    'rose': 'Tu as retrouvé son visage… Ne le laisse plus sortir du cadre.',
    'usher': 'Tu as sa carte. Je te laisse lui porter les fleurs, Billy.',
    'ferry': 'Adrian. Cette fois, son nom, je vais le peindre sur le quai.',
    'tailor': 'Ne referme pas la porte. Laisse-lui de l’air, comme Émile.',
    'engineer': 'Je n’ai jamais effacé cette dernière prise. Même quand on me l’a demandé.',
  };

  /// fr: 'Déplier la page'
  String get unfold => 'Déplier la page';

  /// fr: 'Replier'
  String get fold => 'Replier';

  Map<String, List<String>> get papers => {
    'noir_clock': [
      'Dernier départ  ·  18 h 10',
      'Après le dernier arrêt, renvoyer le tram au dépôt. Sinon, plus moyen d’entrer dans l’atelier.\nRose',
    ],
    'noir_signals': [
      'Ormes    •\nPont    • •\nCloches    ━',
      'Dernier trajet     ━      •      • •',
    ],
    'stage_mirror': [
      'Je lève la main droite. Mon reflet lève la gauche.',
      'Au centre, nous saluons ensemble.\nLise',
    ],
    'stage_lise': [
      'N’ayez pas honte d’applaudir quand vous avez peur.',
      'Moi aussi, j’applaudis pour savoir si j’ai encore des mains.\nLise',
    ],
    'stage_lining': [
      'Argent    ·    lin\nCuivre    ·    soie\nOr    ·    laine',
      'Ourlets, de gauche à droite\nRoi   ·   Oiseau   ·   Lune',
    ],
    'forest_ledger': [
      'Passerelle noyée. Passer par les pierres.',
      'D’abord l’aulne, puis le cèdre. Ne jamais toucher le bouleau de l’îlot.',
    ],
    'forest_wind': [
      'Girouettes de la pépinière\nÀ chaque arbre son vent.',
      'Bouleau   ↑   nord\nAulne   ←   ouest\nCèdre   →   est',
    ],
    'circus_diary': [
      'Qu’on me laisse une photo où je fais la tête.',
      'Une seule.',
    ],
    'radio_manual': [
      'Réglage de nuit\n2   ·   0   ·   3',
      'Retour des archives\n○ ─────── ○',
    ],
    'radio_weather': [
      'Lac   −1\nVent   +2\nPluie   −3',
      'Pour le canal de nuit, ignorer les signes.',
    ],
    'radio_calls': [
      'Petite fiche   ·   lac\nMoyenne   ·   standard\nGrosse   ·   archives',
      'Dernier appel\nStandard → Archives → Lac',
    ],
    'dawn_label': [
      'Deux lignes rediffusent encore les essais de minuit.',
      'Avant d’envoyer quelqu’un sur la route, demandez à votre correspondant ce qu’il voit par sa fenêtre.',
    ],
  };

  /// fr: 'J’ai tué Rose pour faire disparaître ce tirage. Et vous, vous en faites un autre.'
  String get confession => 'J’ai tué Rose pour faire disparaître ce tirage. Et vous, vous en faites un autre.';

  List<String> get stations => [
    'La jetée',
    'La vigie',
    'Les studios',
  ];

  /// fr: 'La suite… C’est mon écriture.'
  String get handwriting => 'La suite… C’est mon écriture.';

  /// fr: 'Quelqu’un lui a repeint le sourire. Sur toutes les photos.'
  String get paint => 'Quelqu’un lui a repeint le sourire. Sur toutes les photos.';
}

// Path: journal
class Translations$journal$fr {
  Translations$journal$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'EN COURS'
  String get current => 'EN COURS';

  /// fr: 'CE QUE TU AS COMPRIS'
  String get understood => 'CE QUE TU AS COMPRIS';

  Map<String, String> get insights => {
    'tales': 'Au feu, chacun raconte une histoire. Tu entres dans le rôle qu’on te confie.',
    'photo': 'Au dos de la photo de classe, cinq prénoms. Le dernier est presque effacé.',
    'rose': 'Blanc voulait découper le garçon. Rose a refusé et comptait le dénoncer.',
    'motive': 'Blanc a tué Rose pour effacer le tirage qui prouvait la présence du petit.',
    'four': 'Freddy ne compte que quatre camarades, lui compris. La photo en montre cinq.',
    'missing': 'Quelqu’un a-t-il aussi effacé le garçon de leurs souvenirs ?',
    'fall': 'Billy croyait être seul. Adrian connaît la marche exacte où il est tombé.',
    'witness': 'Le garçon de la photo aurait-il vu Billy tomber ?',
    'passenger': 'La passeuse a ramené deux garçons au quai, Jason et Adrian.',
    'forgot': 'Au feu, Jason ne se souvient plus d’Adrian dans la barque.',
    'hidden': 'Rose a gardé son visage sur la photo. Émile l’a caché dans la caisse de l’orgue.',
    'silence': 'À minuit, l’antenne a coupé juste avant le prénom d’Adrian. La cire a continué de tourner.',
    'borrow': 'Adrian garde les lèvres closes. Ta voix continue dans le poste.',
    'seat': 'Si tu lui prêtes ta voix, qui restera dans le poste ?',
    'umbrella': 'Le parapluie jaune du bureau de Freddy est aussi au cirque.',
    'thread': 'Une bobine de fil rouge au dépôt et dans le manteau n° 5.',
    'prompter': 'Le souffleur change de métier et compte toujours une personne de trop.',
  };

  /// fr: 'SOUVENIRS DE LA VEILLÉE'
  String get keepsakes => 'SOUVENIRS DE LA VEILLÉE';

  /// fr: 'Tes premières observations seront consignées ici.'
  String get empty => 'Tes premières observations seront consignées ici.';

  /// fr: 'CE QUI NE COLLE PAS'
  String get remarks => 'CE QUI NE COLLE PAS';

  /// fr: 'ON TE CHERCHE'
  String get hunt => 'ON TE CHERCHE';

  /// fr: 'LE CARNET DU SOUFFLEUR · ${met}/${total}'
  String prompter({required Object met, required Object total}) => 'LE CARNET DU SOUFFLEUR · ${met}/${total}';

  List<String> get groups => [
    'Faits',
    'Contradictions',
    'Hypothèses',
  ];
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

  /// fr: 'Passer le prologue'
  String get skip => 'Passer le prologue';

  /// fr: 'Rejoindre le feu'
  String get join => 'Rejoindre le feu';

  /// fr: '« Dernier arrêt ! Je repasse à l’aube. »'
  String get bus => '« Dernier arrêt ! Je repasse à l’aube. »';

  /// fr: 'Maintiens ↑ ou → pour rejoindre le feu.'
  String get walk => 'Maintiens ↑ ou → pour rejoindre le feu.';

  /// fr: 'Touche le feu pour rejoindre les autres.'
  String get touch => 'Touche le feu pour rejoindre les autres.';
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

  /// fr: 'Un mot de ton bulletin passe sur les ondes.'
  String get transmitted => 'Un mot de ton bulletin passe sur les ondes.';

  /// fr: 'L’obturateur claque. Ta silhouette reste invisible.'
  String get escapedFlash => 'L’obturateur claque. Ta silhouette reste invisible.';

  /// fr: 'L’écho de la cloche part dans la direction opposée.'
  String get bellEcho => 'L’écho de la cloche part dans la direction opposée.';

  /// fr: 'Le Masque prend ta place. Souviens-toi : jardin répond à cour, et cour à jardin.'
  String get maskCaught => 'Le Masque prend ta place. Souviens-toi : jardin répond à cour, et cour à jardin.';

  /// fr: 'L’Ombre te rattrape. Fais sonner la cloche pour prendre de l’avance.'
  String get shadowCaught => 'L’Ombre te rattrape. Fais sonner la cloche pour prendre de l’avance.';

  /// fr: 'La balle rebondit dans la sciure. Sa traînée indique de quel côté elle descend.'
  String get droppedBall => 'La balle rebondit dans la sciure. Sa traînée indique de quel côté elle descend.';

  /// fr: 'La voix couvre ton appel. Regarde la première flèche du ruban : elle annonce le prochain décalage.'
  String get jammed => 'La voix couvre ton appel. Regarde la première flèche du ruban : elle annonce le prochain décalage.';

  /// fr: 'L’éclair te fixe sur le papier. La prochaine fois, ne bouge plus quand Blanc vise ou prépare son second flash.'
  String get exposed => 'L’éclair te fixe sur le papier. La prochaine fois, ne bouge plus quand Blanc vise ou prépare son second flash.';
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

  /// fr: 'Losanges sur les objets'
  String get markers => 'Losanges sur les objets';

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

// Path: staging
class Translations$staging$fr {
  Translations$staging$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'S’arrêter'
  String get stop => 'S’arrêter';

  /// fr: 'Retourner la photo'
  String get turn => 'Retourner la photo';

  /// fr: 'Superposer le portrait'
  String get fit => 'Superposer le portrait';

  /// fr: 'Soulever le portrait'
  String get lift => 'Soulever le portrait';

  /// fr: 'Faire tourner le disque'
  String get wind => 'Faire tourner le disque';

  /// fr: 'Avancer'
  String get advance => 'Avancer';

  /// fr: 'Reculer'
  String get retreat => 'Reculer';

  /// fr: 'Traverser'
  String get cross => 'Traverser';

  /// fr: 'Entrer dans la photographie'
  String get enterPhoto => 'Entrer dans la photographie';

  /// fr: 'Rejoindre Rose'
  String get joinRose => 'Rejoindre Rose';

  /// fr: 'Marche vers le micro ou vers les phares.'
  String get walk => 'Marche vers le micro ou vers les phares.';

  /// fr: 'Relire la scène'
  String get recall => 'Relire la scène';

  /// fr: 'Essaie encore. Le premier geste est sans risque.'
  String get tryAgain => 'Essaie encore. Le premier geste est sans risque.';

  /// fr: 'Elle était seule ?'
  String get question => 'Elle était seule ?';

  /// fr: 'Je n’ai vu personne.'
  String get denial => 'Je n’ai vu personne.';

  /// fr: '« Rose… ? »'
  String get rose => '« Rose… ? »';

  /// fr: 'Toi'
  String get hero => 'Toi';

  Map<String, String> get lines => {
    'noir_phone': 'Halle des Cloches, bien reçu. Le 17 est ouvert.',
    'noir_clip': 'La photo glisse…',
    'noir_key': 'Rose a écrit « Pour celui qui recommence ».',
    'noir_letter': 'Un mot de Rose : fermer les volets avant de lire.',
    'noir_door': 'Cette odeur de produits photo…',
    'noir_shutters': 'Quatre points sur le papier.',
    'noir_foot': 'Les traces continuent sur le palier.',
    'noir_breaker': 'La lumière revient.',
    'noir_latch': 'Ça coulisse !',
    'noir_badge': 'L’insigne de Blanc. Il manque une pointe.',
    'noir_mirror': 'Blanc a entouré 18 h 11. « Avant le sifflet. »',
    'noir_jar': 'Rose veut quatre unités dans A.',
    'noir_bath': 'Une autre rangée de fenêtres… Je garde la plaque.',
    'noir_caption': 'Une petite main sur la vitre arrière. « À refaire avec la plaque. »',
    'noir_dispatch': 'Le tram rentre au dépôt. L’atelier est libre.',
    'noir_camera': 'Le col tombe pile dans le cadre.',
    'noir_chair': 'Une chaise d’enfant, au nom d’Adrian.',
    'stage_bell': 'Levez le rideau !',
    'stage_moon': 'La lune… L’autre moitié du billet !',
    'stage_lift': 'Doublure ? Vas-y, je te descends l’échelle.',
    'stage_marks': 'Lune, rang 2. Oiseau, rang 5. Roi, rang 3.',
    'stage_score': 'Au salut, seul le centre reste allumé.',
    'stage_diagram': 'Ils répètent dans le noir complet.',
    'stage_practice': 'Là, l’escalier de la fosse !',
    'stage_piano': 'Qui monte saluer ?',
    'stage_tribute': 'Le Masque s’arrête… Il ne peut plus voler le salut de Lise.',
    'stage_model': 'Une porte, entre les deux ombres.',
    'stage_cast': 'Lune d’argent. Oiseau d’or. Roi de cuivre.',
    'stage_coat': 'Les pas de Lise, cousus dans la doublure !',
    'stage_cue': 'La porte du studio s’entrouvre.',
    'forest_boots': 'Les semelles de maman sont sèches.',
    'forest_drawer': 'Au nord, le chemin du gué.',
    'forest_cross': 'Sur l’îlot… On dirait le bras de maman.',
    'forest_whistle': 'Mon écho répond avant que j’aie fini.',
    'forest_call': 'Les geais s’envolent de la vigie.',
    'forest_bearings': 'L’échelle est là, entre les branches.',
    'forest_lure': 'L’Ombre regarde la rivière.',
    'forest_depth': 'La crue montait jusqu’à ma poitrine.',
    'forest_level': 'Le flotteur a gardé les couleurs des balises.',
    'forest_seed': 'Dans l’ordre : aulne, bouleau, cèdre.',
    'forest_plant': 'L’allée du refuge est au sec.',
    'circus_till': 'Reste après la dernière.',
    'circus_palette': 'Lune porte une larme, Soleil une couronne, Pluie une spirale.',
    'circus_pendulum': 'Les tabourets tournent !',
    'circus_rehearse': 'Une trappe sous la piste…',
    'circus_strip': 'Deux larmes, une spirale, une couronne.',
    'circus_box': 'La galerie des glaces s’ouvre.',
    'circus_nose': 'Dans le nez rouge, un nom. Émile.',
    'circus_name': 'Je termine mon numéro.',
    'circus_ticket': 'Bleu pour les costumes, jaune pour les gradins, rouge pour l’orgue.',
    'circus_pipes': 'Sur la partition du départ, « Pour le petit ».',
    'circus_song': 'Un négatif dans la caisse de l’orgue !',
    'circus_silks': 'D’abord l’orgue, puis les costumes et les gradins.',
    'circus_wagons': 'Le train file vers le terminus.',
    'radio_buoy': 'Cinq encoches. « Un des prénoms n’est jamais passé à l’antenne. »',
    'radio_switch': 'La dernière voix vient des archives.',
    'radio_headset': 'Du fil rouge sur le casque. La fiche a été coupée.',
    'radio_catalog': 'Lac, casier 3. Pluie, 1. Vent, 7.',
    'radio_cabinet': 'Le manuel de veille !',
    'radio_tune': 'Le studio s’allume.',
    'radio_mic': 'Ici Radio Bluestock… La trappe du mât vient de s’ouvrir.',
    'radio_patch': 'Une lumière sous l’eau.',
    'radio_pulse': 'Des impulsions à 1, 4, 6 et 10 secondes.',
    'radio_pulsecode': 'Les tiroirs du courrier viennent de s’ouvrir.',
    'dawn_embers': 'À chaque fois, il manque un mot.',
    'dawn_play': 'L’ombre montre le sentier de Jason.',
    'dawn_cross': 'La roulotte de Michael !',
    'dawn_wheel': 'Le sou de Michael. Pile.',
  };
  Map<String, String> get voices => {
    'noir_phone': 'Le central',
    'stage_lift': 'Le machiniste',
    'circus_till': 'La marionnette',
    'circus_name': 'Émile',
  };

  /// fr: '« Écoute les intervalles, du centre vers le bord. »'
  String get grooves => '« Écoute les intervalles, du centre vers le bord. »';

  Map<String, String> get challenge => {
    'noir': '« J’ai tué Rose pour effacer ce tirage, Freddy. »',
    'stage': '« Billy, montre-moi ton reflet. »',
    'forest': 'La cloche de maman… L’Ombre revient !',
    'circus': '« Aide-moi, Michael. Tant qu’une balle vole, ils croient que je souris. »',
    'radio': 'Mes lèvres bougent. Les siennes aussi.',
  };
  List<String> get times => [
    '18 h 11',
    '18 h 12',
    '18 h 13',
  ];
  List<String> get revelation => [
    '« Cette fois, Blanc, tu ne pourras plus le découper. »',
    '« Lise… C’est ton pas. »',
    'La cloche de maman, derrière l’if creux.',
    'Sur ce tirage, personne ne lui a repeint son sourire.',
    '« Adrian ? Tu es toujours là ? »\n« Il m’avait entendu. »',
  ];

  /// fr: 'Rapprocher les deux marques'
  String get compare => 'Rapprocher les deux marques';

  /// fr: 'Écarter les marques'
  String get separate => 'Écarter les marques';

  /// fr: 'Faire le pas suivant'
  String get nextStep => 'Faire le pas suivant';

  /// fr: 'Recommencer'
  String get again => 'Recommencer';

  /// fr: 'Lise fait l’inverse de son reflet, sauf au salut.'
  String get mirrorNote => 'Lise fait l’inverse de son reflet, sauf au salut.';

  /// fr: 'Pour Michael.'
  String get inscription => 'Pour Michael.';

  /// fr: 'Lire la face B'
  String get playTape => 'Lire la face B';

  /// fr: '« Adrian, tu peux parler, toi aussi. »'
  String get invite => '« Adrian, tu peux parler, toi aussi. »';

  /// fr: 'Déplier la lettre'
  String get unfold => 'Déplier la lettre';

  /// fr: 'Replier la lettre'
  String get fold => 'Replier la lettre';

  /// fr: 'Pour Freddy, Billy, Jason et Michael'
  String get address => 'Pour Freddy, Billy, Jason et Michael';

  /// fr: 'Si je ne peux pas raconter, je serai celui qui écoute. Si personne ne m’écoute, où est-ce que je vais ?'
  String get unfinished => 'Si je ne peux pas raconter, je serai celui qui écoute. Si personne ne m’écoute, où est-ce que je vais ?';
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

  /// fr: '« Chez ma mère, au-dessus du buffet. De gauche à droite, Billy, Jason, Michael et moi. Je peux même te dire qui avait oublié de se peigner. »'
  @override
  String get reply => '« Chez ma mère, au-dessus du buffet. De gauche à droite, Billy, Jason, Michael et moi. Je peux même te dire qui avait oublié de se peigner. »';

  /// fr: 'Freddy dit que sa photo de classe montre quatre enfants. Dans son récit, elle portait cinq prénoms.'
  @override
  String? get note => 'Freddy dit que sa photo de classe montre quatre enfants. Dans son récit, elle portait cinq prénoms.';
}

// Path: camp.talks.noir_crockery
class Translations$camp$talks$noir_crockery$fr with CampTalkText {
  Translations$camp$talks$noir_crockery$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rose attendait un enfant à dîner ?'
  @override
  String get ask => 'Rose attendait un enfant à dîner ?';

  /// fr: '« Tous les soirs à sept heures, elle mettait le couvert pour deux. J’habitais en face. Je n’ai jamais vu le petit venir. »'
  @override
  String get reply => '« Tous les soirs à sept heures, elle mettait le couvert pour deux. J’habitais en face. Je n’ai jamais vu le petit venir. »';

  /// fr: 'Rose mettait le couvert pour un enfant que Freddy n’a jamais vu venir.'
  @override
  String? get note => 'Rose mettait le couvert pour un enfant que Freddy n’a jamais vu venir.';
}

// Path: camp.talks.noir_versions
class Translations$camp$talks$noir_versions$fr with CampTalkText {
  Translations$camp$talks$noir_versions$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Freddy raconte toujours la même histoire ?'
  @override
  String get ask => 'Freddy raconte toujours la même histoire ?';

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

  /// fr: '« Je compte les vagues. Ma mère disait que la septième rapporte toujours quelque chose. » Jason compte tout bas et s’arrête à six.'
  @override
  String get reply => '« Je compte les vagues. Ma mère disait que la septième rapporte toujours quelque chose. » Jason compte tout bas et s’arrête à six.';
}

// Path: camp.talks.noir_rain
class Translations$camp$talks$noir_rain$fr with CampTalkText {
  Translations$camp$talks$noir_rain$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu as eu peur ?'
  @override
  String get ask => 'Tu as eu peur ?';

  /// fr: '« Surtout qu’il nous fasse tous les arrêts du tram. L’été dernier, on a eu droit au trajet retour en entier. » Freddy lui lance une brindille.'
  @override
  String get reply => '« Surtout qu’il nous fasse tous les arrêts du tram. L’été dernier, on a eu droit au trajet retour en entier. » Freddy lui lance une brindille.';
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

  /// fr: 'Michael se souvient du parapluie jaune d’Adrian, à l’école. Celui que Freddy a trouvé dans son bureau était parfaitement sec.'
  @override
  String? get note => 'Michael se souvient du parapluie jaune d’Adrian, à l’école. Celui que Freddy a trouvé dans son bureau était parfaitement sec.';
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

  /// fr: '« À la générale. Pour une fois, je n’avais pas eu besoin du souffleur. J’étais si fier que j’ai couru saluer. » Billy grimace. « J’ai toujours cru que c’était la dernière marche. »'
  @override
  String get reply =>
      '« À la générale. Pour une fois, je n’avais pas eu besoin du souffleur. J’étais si fier que j’ai couru saluer. » Billy grimace. « J’ai toujours cru que c’était la dernière marche. »';

  /// fr: 'Billy croyait être tombé à la dernière marche. Adrian se souvient de la neuvième.'
  @override
  String? get note => 'Billy croyait être tombé à la dernière marche. Adrian se souvient de la neuvième.';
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

  /// fr: '« On l’a tous signé. » Freddy fronce les sourcils. « Trois signatures, les nôtres. Je me rappelle avoir pensé qu’il restait la place d’une quatrième. »'
  @override
  String get reply => '« On l’a tous signé. » Freddy fronce les sourcils. « Trois signatures, les nôtres. Je me rappelle avoir pensé qu’il restait la place d’une quatrième. »';
}

// Path: camp.talks.stage_mask
class Translations$camp$talks$stage_mask$fr with CampTalkText {
  Translations$camp$talks$stage_mask$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le Masque, c’était qui ?'
  @override
  String get ask => 'Le Masque, c’était qui ?';

  /// fr: '« Un acteur qui n’a jamais eu de rôle. » Michael rit trop fort. « Il y en a un dans chaque théâtre. »'
  @override
  String get reply => '« Un acteur qui n’a jamais eu de rôle. » Michael rit trop fort. « Il y en a un dans chaque théâtre. »';
}

// Path: camp.talks.stage_fall
class Translations$camp$talks$stage_fall$fr with CampTalkText {
  Translations$camp$talks$stage_fall$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quelqu’un a vu Billy tomber ?'
  @override
  String get ask => 'Quelqu’un a vu Billy tomber ?';

  /// fr: '« Moi, je tenais le rideau. Freddy et Jason essayaient de me faire rire. » Michael plisse les yeux. « Quelqu’un a crié à Billy de faire attention. La voix venait de la salle. »'
  @override
  String get reply =>
      '« Moi, je tenais le rideau. Freddy et Jason essayaient de me faire rire. » Michael plisse les yeux. « Quelqu’un a crié à Billy de faire attention. La voix venait de la salle. »';

  /// fr: 'Michael a entendu quelqu’un, dans la salle, crier à Billy de faire attention. Sur la feuille cachée sous le tabouret du piano, un témoin a dessiné la chute.'
  @override
  String? get note => 'Michael a entendu quelqu’un, dans la salle, crier à Billy de faire attention. Sur la feuille cachée sous le tabouret du piano, un témoin a dessiné la chute.';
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

  /// fr: 'Le manteau n° 5 du vestiaire, c’était le tien ?'
  @override
  String get ask => 'Le manteau n° 5 du vestiaire, c’était le tien ?';

  /// fr: '« Je n’ai jamais eu de manteau à ma taille. » Adrian tire sur ses manches trop courtes. « Tu dois confondre. »'
  @override
  String get reply => '« Je n’ai jamais eu de manteau à ma taille. » Adrian tire sur ses manches trop courtes. « Tu dois confondre. »';

  /// fr: 'Adrian nie avoir laissé un manteau au vestiaire. Le manteau d’enfant n° 5 cachait pourtant une bobine de fil rouge.'
  @override
  String? get note => 'Adrian nie avoir laissé un manteau au vestiaire. Le manteau d’enfant n° 5 cachait pourtant une bobine de fil rouge.';
}

// Path: camp.talks.forest_mother
class Translations$camp$talks$forest_mother$fr with CampTalkText {
  Translations$camp$talks$forest_mother$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ta mère a vraiment disparu pendant la crue ?'
  @override
  String get ask => 'Ta mère a vraiment disparu pendant la crue ?';

  /// fr: '« Oui. Elle est restée sur la berge à sonner sa cloche. La passeuse nous a ramenés, le petit et moi. » Jason remue une bûche. « J’aimerais bien savoir comment il s’appelait. » À côté de toi, Adrian tourne la tête.'
  @override
  String get reply =>
      '« Oui. Elle est restée sur la berge à sonner sa cloche. La passeuse nous a ramenés, le petit et moi. » Jason remue une bûche. « J’aimerais bien savoir comment il s’appelait. » À côté de toi, Adrian tourne la tête.';

  /// fr: 'Jason ne se rappelle pas le nom du petit garçon de la barque. Adrian a tourné la tête quand Jason en a parlé.'
  @override
  String? get note => 'Jason ne se rappelle pas le nom du petit garçon de la barque. Adrian a tourné la tête quand Jason en a parlé.';
}

// Path: camp.talks.forest_vest
class Translations$camp$talks$forest_vest$fr with CampTalkText {
  Translations$camp$talks$forest_vest$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le petit gilet du quai, il était à qui ?'
  @override
  String get ask => 'Le petit gilet du quai, il était à qui ?';

  /// fr: '« Le mien était orange, avec un sifflet que maman avait cousu dessus. Le jaune, c’était celui du petit. Il fallait serrer ses sangles à fond. »'
  @override
  String get reply => '« Le mien était orange, avec un sifflet que maman avait cousu dessus. Le jaune, c’était celui du petit. Il fallait serrer ses sangles à fond. »';

  /// fr: 'Jason se souvient des sangles du gilet jaune, mais pas du prénom effacé dans le col.'
  @override
  String? get note => 'Jason se souvient des sangles du gilet jaune, mais pas du prénom effacé dans le col.';
}

// Path: camp.talks.forest_flood
class Translations$camp$talks$forest_flood$fr with CampTalkText {
  Translations$camp$talks$forest_flood$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu étais au lac, l’année de la crue ?'
  @override
  String get ask => 'Tu étais au lac, l’année de la crue ?';

  /// fr: '« J’étais au phare avec mon père. À six heures, il m’a fait rentrer les chaises. À six heures dix, on ne voyait plus le ponton. »'
  @override
  String get reply => '« J’étais au phare avec mon père. À six heures, il m’a fait rentrer les chaises. À six heures dix, on ne voyait plus le ponton. »';
}

// Path: camp.talks.forest_fish
class Translations$camp$talks$forest_fish$fr with CampTalkText {
  Translations$camp$talks$forest_fish$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Qui gravait des poissons sur les arbres ?'
  @override
  String get ask => 'Qui gravait des poissons sur les arbres ?';

  /// fr: '« Adrian. Il en dessinait partout, jusque sur mes textes. Il disait que c’étaient les seuls à savoir se taire pendant une pièce. »'
  @override
  String get reply => '« Adrian. Il en dessinait partout, jusque sur mes textes. Il disait que c’étaient les seuls à savoir se taire pendant une pièce. »';

  /// fr: 'Billy dit que c’est Adrian qui gravait des poissons. Sous celui du sentier, les copeaux étaient frais.'
  @override
  String? get note => 'Billy dit que c’est Adrian qui gravait des poissons. Sous celui du sentier, les copeaux étaient frais.';
}

// Path: camp.talks.forest_boat
class Translations$camp$talks$forest_boat$fr with CampTalkText {
  Translations$camp$talks$forest_boat$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu as déjà pris la barque de la passeuse ?'
  @override
  String get ask => 'Tu as déjà pris la barque de la passeuse ?';

  /// fr: '« Je n’aime pas l’eau. » Adrian regarde le lac. « Elle m’a fait traverser, une fois. Ensuite, personne n’est venu me chercher. »'
  @override
  String get reply => '« Je n’aime pas l’eau. » Adrian regarde le lac. « Elle m’a fait traverser, une fois. Ensuite, personne n’est venu me chercher. »';
}

// Path: camp.talks.forest_seedling
class Translations$camp$talks$forest_seedling$fr with CampTalkText {
  Translations$camp$talks$forest_seedling$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tu y es déjà allé, à la pépinière ?'
  @override
  String get ask => 'Tu y es déjà allé, à la pépinière ?';

  /// fr: '« Est-ce qu’il tient encore ? » Tu lui demandes de quoi il parle. « Le fil rouge. Là où devrait battre le cœur. »'
  @override
  String get reply => '« Est-ce qu’il tient encore ? » Tu lui demandes de quoi il parle. « Le fil rouge. Là où devrait battre le cœur. »';

  /// fr: 'Il a suffi de parler de la pépinière pour qu’Adrian demande si le fil rouge tenait encore à la place du cœur.'
  @override
  String? get note => 'Il a suffi de parler de la pépinière pour qu’Adrian demande si le fil rouge tenait encore à la place du cœur.';
}

// Path: camp.talks.circus_emile
class Translations$camp$talks$circus_emile$fr with CampTalkText {
  Translations$camp$talks$circus_emile$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Émile a existé ?'
  @override
  String get ask => 'Émile a existé ?';

  /// fr: '« Oui. Il m’a appris ce tour quand le cirque est passé au lac. Regarde. » Le pouce de Michael roule sur ses jointures, sans rien à faire rouler. « Ah. Il me manque la pièce. »'
  @override
  String get reply => '« Oui. Il m’a appris ce tour quand le cirque est passé au lac. Regarde. » Le pouce de Michael roule sur ses jointures, sans rien à faire rouler. « Ah. Il me manque la pièce. »';
}

// Path: camp.talks.circus_wagon
class Translations$camp$talks$circus_wagon$fr with CampTalkText {
  Translations$camp$talks$circus_wagon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Qui dormait dans le dernier wagon ?'
  @override
  String get ask => 'Qui dormait dans le dernier wagon ?';

  /// fr: '« Le petit qu’Émile avait caché dans la caisse. Après le départ, il lui a fait un lit avec deux vestes de clown. » Michael sourit. « Il dormait le nez dans une boutonnière grande comme ma main. »'
  @override
  String get reply =>
      '« Le petit qu’Émile avait caché dans la caisse. Après le départ, il lui a fait un lit avec deux vestes de clown. » Michael sourit. « Il dormait le nez dans une boutonnière grande comme ma main. »';

  /// fr: 'Michael se souvient du lit de fortune du wagon. Sur la couverture encore tiède, il restait une bobine de fil rouge.'
  @override
  String? get note => 'Michael se souvient du lit de fortune du wagon. Sur la couverture encore tiède, il restait une bobine de fil rouge.';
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

  /// fr: 'Tu as vu le parapluie jaune sous le chapiteau ?'
  @override
  String get ask => 'Tu as vu le parapluie jaune sous le chapiteau ?';

  /// fr: '« Sous le chapiteau ? » Freddy regarde Adrian. « Je l’avais rangé dans mon bureau, derrière la porte, avec les noirs. »'
  @override
  String get reply => '« Sous le chapiteau ? » Freddy regarde Adrian. « Je l’avais rangé dans mon bureau, derrière la porte, avec les noirs. »';

  /// fr: 'Freddy reconnaît le parapluie du cirque. Il se souvient même de l’endroit où il l’avait rangé dans son bureau.'
  @override
  String? get note => 'Freddy reconnaît le parapluie du cirque. Il se souvient même de l’endroit où il l’avait rangé dans son bureau.';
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

  /// fr: '« Émile avait la bouche fermée. C’étaient les masques qui riaient. » Jason tend l’oreille. « Tu l’entends encore, toi aussi ? »'
  @override
  String get reply => '« Émile avait la bouche fermée. C’étaient les masques qui riaient. » Jason tend l’oreille. « Tu l’entends encore, toi aussi ? »';
}

// Path: inquiry.cases.alibi
class Translations$inquiry$cases$alibi$fr with ExchangeText {
  Translations$inquiry$cases$alibi$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'J’ai déjà tout dit au lieutenant.'
  @override
  String get opening => 'J’ai déjà tout dit au lieutenant.';

  /// fr: 'Sortir les négatifs du sac'
  @override
  String get object => 'Sortir les négatifs du sac';

  @override
  List<String> get details => [
    'Rose debout',
    'Le parapluie',
    'L’insigne au flash',
  ];

  /// fr: 'Rose, son parapluie… Et moi, où suis-je là-dessus ?'
  @override
  String get refusal => 'Rose, son parapluie… Et moi, où suis-je là-dessus ?';

  /// fr: 'Un reflet. Ces insignes, on en a vingt au poste.'
  @override
  String get recognition => 'Un reflet. Ces insignes, on en a vingt au poste.';

  /// fr: 'Regardez mieux ce qui brille en face d’elle.'
  @override
  String get objection => 'Regardez mieux ce qui brille en face d’elle.';

  /// fr: 'Vous ne prouverez jamais que cet insigne est à moi.'
  @override
  String get closing => 'Vous ne prouverez jamais que cet insigne est à moi.';
}

// Path: inquiry.cases.rose
class Translations$inquiry$cases$rose$fr with ExchangeText {
  Translations$inquiry$cases$rose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Freddy ! Tu as encore mon billet ?'
  @override
  String get opening => 'Freddy ! Tu as encore mon billet ?';

  /// fr: 'Rapprocher le billet et les souches'
  @override
  String get object => 'Rapprocher le billet et les souches';

  @override
  List<String> get details => [
    '16 et 17',
    '17 et 17',
    '17 et 18',
  ];

  /// fr: 'Il n’a pas avancé le compteur entre les deux.'
  @override
  String get refusal => 'Il n’a pas avancé le compteur entre les deux.';

  /// fr: 'Même numéro. Et deux petites mains qui me réclament leur billet.'
  @override
  String get recognition => 'Même numéro. Et deux petites mains qui me réclament leur billet.';

  /// fr: 'Le receveur avait bien son compte. Regarde qui manque.'
  @override
  String get objection => 'Le receveur avait bien son compte. Regarde qui manque.';

  /// fr: 'Blanc m’a demandé de découper le petit sur la photo. J’ai refusé. Demain, je le dénonce.'
  @override
  String get closing => 'Blanc m’a demandé de découper le petit sur la photo. J’ai refusé. Demain, je le dénonce.';
}

// Path: inquiry.cases.seam
class Translations$inquiry$cases$seam$fr with ExchangeText {
  Translations$inquiry$cases$seam$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'J’avais encore l’aiguille en main. Je l’entends comme si c’était hier.'
  @override
  String get opening => 'J’avais encore l’aiguille en main. Je l’entends comme si c’était hier.';

  /// fr: 'Superposer les bruits de la première'
  @override
  String get object => 'Superposer les bruits de la première';

  @override
  List<String> get details => [
    'Voix et applaudissements',
    'Orage et pas',
    'Aiguille et fil',
  ];

  /// fr: 'Qu’est-ce qu’on entendait des deux côtés du mur à la fois ?'
  @override
  String get refusal => 'Qu’est-ce qu’on entendait des deux côtés du mur à la fois ?';

  /// fr: 'La main de Lise était dans la mienne quand la salle a crié son nom.'
  @override
  String get recognition => 'La main de Lise était dans la mienne quand la salle a crié son nom.';

  /// fr: 'Alors qui me tendait sa manche ?'
  @override
  String get objection => 'Alors qui me tendait sa manche ?';

  /// fr: 'Deux Lunes… Sa feuille de bruitages est encore dans la cabine.'
  @override
  String get closing => 'Deux Lunes… Sa feuille de bruitages est encore dans la cabine.';
}

// Path: inquiry.cases.testimony
class Translations$inquiry$cases$testimony$fr with ExchangeText {
  Translations$inquiry$cases$testimony$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Je reconnaîtrais le manteau de Lise entre mille.'
  @override
  String get opening => 'Je reconnaîtrais le manteau de Lise entre mille.';

  /// fr: 'Déplier le nuancier de la couturière'
  @override
  String get object => 'Déplier le nuancier de la couturière';

  @override
  List<String> get details => [
    'Laine · or',
    'Soie · cuivre',
    'Lin · argent',
  ];

  /// fr: 'Et pour la Lune ? Je te parle du manteau d’argent.'
  @override
  String get refusal => 'Et pour la Lune ? Je te parle du manteau d’argent.';

  /// fr: 'Du lin ? Mais je l’ai vue briller, cette doublure !'
  @override
  String get recognition => 'Du lin ? Mais je l’ai vue briller, cette doublure !';

  /// fr: 'La Lune était à l’heure. J’en mettrais ma main au feu.'
  @override
  String get objection => 'La Lune était à l’heure. J’en mettrais ma main au feu.';

  /// fr: 'Alors ce n’était pas Lise… Tiens, la carte de son bouquet.'
  @override
  String get closing => 'Alors ce n’était pas Lise… Tiens, la carte de son bouquet.';
}

// Path: inquiry.cases.ferry
class Translations$inquiry$cases$ferry$fr with ExchangeText {
  Translations$inquiry$cases$ferry$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La nuit de la crue ? Tu as vraiment envie de savoir ?'
  @override
  String get opening => 'La nuit de la crue ? Tu as vraiment envie de savoir ?';

  /// fr: 'Situer le son de la cloche'
  @override
  String get object => 'Situer le son de la cloche';

  @override
  List<String> get details => [
    'Sur la berge',
    'Dans la barque',
    'Au milieu du lac',
  ];

  /// fr: 'J’ai vu son bras, à terre. Elle nous faisait signe.'
  @override
  String get refusal => 'J’ai vu son bras, à terre. Elle nous faisait signe.';

  /// fr: 'Oui. C’est vers cette cloche que l’Ombre a plongé.'
  @override
  String get recognition => 'Oui. C’est vers cette cloche que l’Ombre a plongé.';

  /// fr: 'Les petits et moi, on était serrés dans la barque.'
  @override
  String get objection => 'Les petits et moi, on était serrés dans la barque.';

  /// fr: 'Ta mère nous a sauvés. Je voudrais pouvoir te dire qu’elle est montée aussi.'
  @override
  String get closing => 'Ta mère nous a sauvés. Je voudrais pouvoir te dire qu’elle est montée aussi.';
}

// Path: inquiry.cases.passenger
class Translations$inquiry$cases$passenger$fr with ExchangeText {
  Translations$inquiry$cases$passenger$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le petit… Je ne lui ai jamais demandé son nom.'
  @override
  String get opening => 'Le petit… Je ne lui ai jamais demandé son nom.';

  /// fr: 'Montrer le relevé des tailles de la vigie'
  @override
  String get object => 'Montrer le relevé des tailles de la vigie';

  @override
  List<String> get details => [
    'Même taille',
    'Une main de moins',
    'Une main de plus',
  ];

  /// fr: 'Enlève-lui ses bottes. Il t’arrivait à peine au front.'
  @override
  String get refusal => 'Enlève-lui ses bottes. Il t’arrivait à peine au front.';

  /// fr: 'Là, sous ton trait. C’est le prénom qu’elle a écrit ?'
  @override
  String get recognition => 'Là, sous ton trait. C’est le prénom qu’elle a écrit ?';

  /// fr: 'Relis le nom près du trait du bas.'
  @override
  String get objection => 'Relis le nom près du trait du bas.';

  /// fr: 'Adrian… Je l’ai laissé sur le quai. Je croyais que quelqu’un viendrait le chercher.'
  @override
  String get closing => 'Adrian… Je l’ai laissé sur le quai. Je croyais que quelqu’un viendrait le chercher.';
}

// Path: inquiry.cases.photographer
class Translations$inquiry$cases$photographer$fr with ExchangeText {
  Translations$inquiry$cases$photographer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les affiches ? On ne me laissait jamais signer.'
  @override
  String get opening => 'Les affiches ? On ne me laissait jamais signer.';

  /// fr: 'Examiner le tirage à la loupe'
  @override
  String get object => 'Examiner le tirage à la loupe';

  @override
  List<String> get details => [
    'Les yeux',
    'Le nez',
    'La bouche',
  ];

  /// fr: 'Plus bas, là où le pinceau a débordé.'
  @override
  String get refusal => 'Plus bas, là où le pinceau a débordé.';

  /// fr: 'Tu vois le croissant rouge sur les lèvres fermées ?'
  @override
  String get recognition => 'Tu vois le croissant rouge sur les lèvres fermées ?';

  /// fr: 'Il restait assis, sans bouger. Le peintre arrivait le lendemain.'
  @override
  String get objection => 'Il restait assis, sans bouger. Le peintre arrivait le lendemain.';

  /// fr: 'Garde la lentille. Le négatif d’Émile est caché dans la caisse de l’orgue.'
  @override
  String get closing => 'Garde la lentille. Le négatif d’Émile est caché dans la caisse de l’orgue.';
}

// Path: inquiry.cases.convoy
class Translations$inquiry$cases$convoy$fr with ExchangeText {
  Translations$inquiry$cases$convoy$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'J’ai cousu les rideaux des trois wagons. Pourquoi ?'
  @override
  String get opening => 'J’ai cousu les rideaux des trois wagons. Pourquoi ?';

  /// fr: 'Déplier les bons de chargement'
  @override
  String get object => 'Déplier les bons de chargement';

  @override
  List<String> get details => [
    'Bleu · costumes',
    'Jaune · gradins',
    'Rouge · orgue',
  ];

  /// fr: 'Dans celui-là, rien qui puisse jouer une berceuse.'
  @override
  String get refusal => 'Dans celui-là, rien qui puisse jouer une berceuse.';

  /// fr: 'La caisse bougeait toute seule. Et ces petits doigts…'
  @override
  String get recognition => 'La caisse bougeait toute seule. Et ces petits doigts…';

  /// fr: 'Émile avait la clé. C’est lui qui a laissé entrer l’air.'
  @override
  String get objection => 'Émile avait la clé. C’est lui qui a laissé entrer l’air.';

  /// fr: 'Cinq places vendues, quatre gamins dans les gradins. Il a fait sortir le cinquième sous leur nez.'
  @override
  String get closing => 'Cinq places vendues, quatre gamins dans les gradins. Il a fait sortir le cinquième sous leur nez.';
}

// Path: inquiry.cases.engineer
class Translations$inquiry$cases$engineer$fr with ExchangeText {
  Translations$inquiry$cases$engineer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ce que tu as entendu, c’est ma copie. La cire, c’est l’original.'
  @override
  String get opening => 'Ce que tu as entendu, c’est ma copie. La cire, c’est l’original.';

  /// fr: 'Comparer la copie et la cire'
  @override
  String get object => 'Comparer la copie et la cire';

  @override
  List<String> get details => [
    'Amorce',
    'Les voix',
    'Dernier sillon',
  ];

  /// fr: 'Écoute la respiration des garçons, juste avant le silence.'
  @override
  String get refusal => 'Écoute la respiration des garçons, juste avant le silence.';

  /// fr: 'Sur la cire, quatre souffles séparés. Sur la copie, un seul.'
  @override
  String get recognition => 'Sur la cire, quatre souffles séparés. Sur la copie, un seul.';

  /// fr: 'À chaque passage, une voix de plus restait sur la bande.'
  @override
  String get objection => 'À chaque passage, une voix de plus restait sur la bande.';

  /// fr: 'Et quand vient le tour d’Adrian… Écoute les coups.'
  @override
  String get closing => 'Et quand vient le tour d’Adrian… Écoute les coups.';
}

// Path: inquiry.cases.curfew
class Translations$inquiry$cases$curfew$fr with ExchangeText {
  Translations$inquiry$cases$curfew$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Je tenais la console ce soir-là. La pendule était juste.'
  @override
  String get opening => 'Je tenais la console ce soir-là. La pendule était juste.';

  /// fr: 'Repérer le dernier appel sur la plaque'
  @override
  String get object => 'Repérer le dernier appel sur la plaque';

  @override
  List<String> get details => [
    'Météo · 2',
    'Port · 4',
    'Studio · 6',
  ];

  /// fr: 'Il restait encore un appel avant la coupure.'
  @override
  String get refusal => 'Il restait encore un appel avant la coupure.';

  /// fr: 'Le studio. Le voyant rouge s’est éteint au dernier mot.'
  @override
  String get recognition => 'Le studio. Le voyant rouge s’est éteint au dernier mot.';

  /// fr: 'Il avait le micro en main. Mais le voyant ?'
  @override
  String get objection => 'Il avait le micro en main. Mais le voyant ?';

  /// fr: 'Depuis, il bloque l’horloge à une minute de minuit. Il veut encore son tour.'
  @override
  String get closing => 'Depuis, il bloque l’horloge à une minute de minuit. Il veut encore son tour.';
}

// Path: inquiry.cases.radio
class Translations$inquiry$cases$radio$fr with ExchangeText {
  Translations$inquiry$cases$radio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Trois lignes. Laquelle répond ce matin ?'
  @override
  String get opening => 'Trois lignes. Laquelle répond ce matin ?';

  /// fr: 'Isoler le son de la route'
  @override
  String get object => 'Isoler le son de la route';

  @override
  List<String> get details => [
    'Minuit en boucle',
    'Le car au virage',
    'Une bande qui tourne',
  ];

  /// fr: '… Minuit pile… Minuit pile…'
  @override
  String get refusal => '… Minuit pile… Minuit pile…';

  /// fr: 'Les phares viennent de balayer ma fenêtre !'
  @override
  String get recognition => 'Les phares viennent de balayer ma fenêtre !';

  /// fr: '… Essai de nuit… Essai…'
  @override
  String get objection => '… Essai de nuit… Essai…';

  /// fr: 'Je vois ta lumière. J’envoie les secours au lac. Le chauffeur du car va t’attendre.'
  @override
  String get closing => 'Je vois ta lumière. J’envoie les secours au lac. Le chauffeur du car va t’attendre.';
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

  /// fr: '« Michael ! En piste, petit auguste ! » Derrière la toile, le grand clown éclate de rire. Au guichet, une marionnette te barre le passage : « Même les artistes paient leur entrée. »'
  @override
  String get opening =>
      '« Michael ! En piste, petit auguste ! »\n\nDerrière la toile, le grand clown éclate de rire. Au guichet, une marionnette te barre le passage : « Même les artistes paient leur entrée. »';

  /// fr: '« Merci, petit. Tu peux arrêter de sourire. » Sous le nez rouge d’Émile, c’est ton propre visage, un jour de chagrin. Au feu, Adrian tient le sou de Michael dans sa paume. Il ne projette aucune ombre.'
  @override
  String get ending =>
      '« Merci, petit. Tu peux arrêter de sourire. » Sous le nez rouge d’Émile, c’est ton propre visage, un jour de chagrin.\n\nAu feu, Adrian tient le sou de Michael dans sa paume. Il ne projette aucune ombre.';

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
    'prompter': Translations$stories$circus$discoveries$prompter$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': Translations$stories$circus$witnesses$final$fr.internal(_root),
    'photographer': Translations$stories$circus$witnesses$photographer$fr.internal(_root),
    'tailor': Translations$stories$circus$witnesses$tailor$fr.internal(_root),
    'prompter': Translations$stories$circus$witnesses$prompter$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'till': Translations$stories$circus$puzzles$till$fr.internal(_root),
    'rehearse': Translations$stories$circus$puzzles$rehearse$fr.internal(_root),
    'box': Translations$stories$circus$puzzles$box$fr.internal(_root),
    'final': Translations$stories$circus$puzzles$final$fr.internal(_root),
    'photographer': Translations$stories$circus$puzzles$photographer$fr.internal(_root),
    'convoy': Translations$stories$circus$puzzles$convoy$fr.internal(_root),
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
    'hangingSou': 'Tu passes le fil bleu dans le trou du sou. Il pend comme le poids d’un petit pendule.',
    'viewer': 'La lentille s’emboîte dans le manchon de carton. Par l’œilleton, ton pouce paraît énorme devant la fente.',
    'loadedViewer': 'La bande glisse dans la fente. Contre la lumière, tu distingues les mains d’Émile sur trois vues de suite.',
    'emilePortrait': 'L’épreuve glisse dans le cadre comme si elle avait été tirée à sa mesure.',
  };
  @override
  Map<String, String> get objectives => {
    'till': 'Payer l’entrée des artistes pour rejoindre la piste.',
    'rehearse': 'Placer les artistes pour la répétition.',
    'box': 'Faire jouer le carton perforé.',
    'name': 'Trouver le vrai nom du grand clown.',
    'photographer': 'Comprendre qui repeignait les sourires.',
    'convoy': 'Que cachait Émile dans l’orgue ? Demande au tailleur.',
    'wagons': 'Reconstituer le trajet du convoi.',
    'restore': 'Qui était avec Émile sur le négatif ?',
    'gift': 'Rendre à Émile la photo qu’il réclamait.',
    'final': 'Remettre les trois masques dans le bon ordre.',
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

  /// fr: 'Autour du feu éteint, Freddy, Billy, Jason et Michael ne respirent plus. Sur la dernière page du cahier posé près des cendres, il y a ton nom. Adrian garde les lèvres closes, mais sa voix d’enfant sort du poste de radio. « Raconte la fin au micro. Après, je pourrai rentrer. »'
  @override
  String get opening =>
      'Autour du feu éteint, Freddy, Billy, Jason et Michael ne respirent plus. Sur la dernière page du cahier posé près des cendres, il y a ton nom. Adrian garde les lèvres closes, mais sa voix d’enfant sort du poste de radio.\n\n« Raconte la fin au micro. Après, je pourrai rentrer. »';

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
    'prompter': Translations$stories$dawn$discoveries$prompter$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'driver': Translations$stories$dawn$witnesses$driver$fr.internal(_root),
    'prompter': Translations$stories$dawn$witnesses$prompter$fr.internal(_root),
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
    'litTorch': 'La pile tient. Le faisceau traverse le papier comme celui de la torche de Freddy.',
  };
  @override
  Map<String, String> get objectives => {
    'page': 'Déchiffrer la page laissée près des cendres.',
    'play': 'Trouver le bon éclairage.',
    'cross': 'Traverser le bois.',
    'wheel': 'Ouvrir la roulotte de Michael.',
    'radio': 'Quelle ligne répond encore en direct ?',
    'exit': 'Qui te demande de prendre sa place ?',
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

  /// fr: 'Tu es Jason. Ta mère, la garde forestière, a disparu la nuit de la crue. Ce soir, sa voix t’appelle depuis l’autre rive. « Jason ? Tu te souviens des balises ? La carte est dans ma cabane. »'
  @override
  String get opening =>
      'Tu es Jason. Ta mère, la garde forestière, a disparu la nuit de la crue. Ce soir, sa voix t’appelle depuis l’autre rive.\n\n« Jason ? Tu te souviens des balises ? La carte est dans ma cabane. »';

  /// fr: '« Vous êtes passés tous les deux ? » « Oui, maman. Adrian et moi. » Au feu, quelqu’un a tracé les trois balises du sentier sur le sac d’Adrian.'
  @override
  String get ending => '« Vous êtes passés tous les deux ? »\n« Oui, maman. Adrian et moi. »\n\nAu feu, quelqu’un a tracé les trois balises du sentier sur le sac d’Adrian.';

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
    'prompter': Translations$stories$forest$discoveries$prompter$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': Translations$stories$forest$witnesses$final$fr.internal(_root),
    'ferry': Translations$stories$forest$witnesses$ferry$fr.internal(_root),
    'prompter': Translations$stories$forest$witnesses$prompter$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'cross': Translations$stories$forest$puzzles$cross$fr.internal(_root),
    'bearings': Translations$stories$forest$puzzles$bearings$fr.internal(_root),
    'final': Translations$stories$forest$puzzles$final$fr.internal(_root),
    'ferry': Translations$stories$forest$puzzles$ferry$fr.internal(_root),
    'passenger': Translations$stories$forest$puzzles$passenger$fr.internal(_root),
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
    'strappedCompass': 'Tu noues le ruban autour du boîtier. Le couvercle tient, et l’aiguille cesse de trembler.',
    'strappedClapper': 'Tu passes la lanière dans l’anneau du battant et serres le nœud de ta mère. Le laiton heurte ta paume. Quelque part dans le bois, quelque chose tourne la tête.',
  };
  @override
  Map<String, String> get objectives => {
    'drawer': 'Retrouver la piste de ta mère sur le plan de la cabane.',
    'cross': 'Franchir le gué sur les pas de la garde.',
    'call': 'Faire taire la fausse voix.',
    'ferry': 'Qui a sauvé les enfants ? Retrouve la passeuse.',
    'passenger': 'Qui était avec toi ? Montre les tailles à la passeuse.',
    'level': 'Relever la hauteur de l’eau.',
    'restore': 'Suivre le dernier relevé de ta mère.',
    'lure': 'Éloigner l’Ombre du sentier comme ta mère l’avait fait.',
    'final': 'Traverser la clairière de l’if.',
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

  /// fr: 'Tu es Freddy, détective. Trois semaines sans une goutte de pluie, et pourtant ton chapeau ruisselle. Le lieutenant t’appelle depuis la ruelle : « Freddy ! On a tué Rose, la photographe. Elle gardait toujours un billet de tram sur elle. Tu le vois quelque part ? »'
  @override
  String get opening =>
      'Tu es Freddy, détective. Trois semaines sans une goutte de pluie, et pourtant ton chapeau ruisselle.\n\nLe lieutenant t’appelle depuis la ruelle : « Freddy ! On a tué Rose, la photographe. Elle gardait toujours un billet de tram sur elle. Tu le vois quelque part ? »';

  /// fr: 'Le lieutenant regarde longtemps le tirage. « Tu avais raison, Freddy. Il y avait bien un garçon. » « Tu as encore la photo de classe, Freddy ? » Adrian fait tourner sa bobine de fil rouge.'
  @override
  String get ending =>
      'Le lieutenant regarde longtemps le tirage. « Tu avais raison, Freddy. Il y avait bien un garçon. »\n\n« Tu as encore la photo de classe, Freddy ? » Adrian fait tourner sa bobine de fil rouge.';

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
    'prompter': Translations$stories$noir$discoveries$prompter$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'blanc': Translations$stories$noir$witnesses$blanc$fr.internal(_root),
    'lieutenant': Translations$stories$noir$witnesses$lieutenant$fr.internal(_root),
    'rose': Translations$stories$noir$witnesses$rose$fr.internal(_root),
    'prompter': Translations$stories$noir$witnesses$prompter$fr.internal(_root),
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
    'litTorch': 'La pile tient. Le faisceau découpe un rond net sur le mur.',
    'wholeClassPhoto': 'Le petit visage reprend sa place, tout à droite. Cinq enfants, maintenant. Le dernier est le seul à regarder en dehors du cadre.',
  };
  @override
  Map<String, String> get objectives => {
    'phone': 'Où Rose descendait-elle ? Préviens le central.',
    'door': 'Que cachait Rose dans sa chambre ?',
    'foot': 'Suivre la trace que le jour efface.',
    'breaker': 'Rétablir le courant sur le palier.',
    'badge': 'Découvrir à qui appartient l’uniforme.',
    'threshold': 'Qui Rose a-t-elle vu au dépôt ? Examine sa photo.',
    'bath': 'Développer la plaque de Rose.',
    'dispatch': 'Faire rentrer le dernier tram au dépôt.',
    'camera': 'Cadrer le garçon dans la chambre photographique.',
    'restore': 'Ramener le garçon dans la photographie.',
    'alibi': 'Quand Blanc est-il arrivé ? Compare les négatifs.',
    'show': 'À qui est l’insigne du dernier cliché ?',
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

  /// fr: 'Cette fois, c’est Adrian qui raconte, et tu gardes ton propre nom. Tu es de veille à Radio Bluestock, avec trois postes à appeler avant minuit. Mais depuis une heure, l’horloge indique 23 h 59. « Je peux raconter mon histoire, cette fois ? »'
  @override
  String get opening =>
      'Cette fois, c’est Adrian qui raconte, et tu gardes ton propre nom. Tu es de veille à Radio Bluestock, avec trois postes à appeler avant minuit. Mais depuis une heure, l’horloge indique 23 h 59.\n\n« Je peux raconter mon histoire, cette fois ? »';

  /// fr: '« Merci de m’avoir prêté ta place. » Adrian tient le bouton enfoncé. « C’est moi qui les ai fait taire. Pour une fois, je voulais qu’ils m’écoutent jusqu’au bout. »'
  @override
  String get ending => '« Merci de m’avoir prêté ta place. »\n\nAdrian tient le bouton enfoncé. « C’est moi qui les ai fait taire. Pour une fois, je voulais qu’ils m’écoutent jusqu’au bout. »';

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
    'prompter': Translations$stories$radio$discoveries$prompter$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'engineer': Translations$stories$radio$witnesses$engineer$fr.internal(_root),
    'prompter': Translations$stories$radio$witnesses$prompter$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'switch': Translations$stories$radio$puzzles$switch$fr.internal(_root),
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
    'lakeReel': 'Tu enroules l’amorce sur la bobine. La bande peut passer sur un lecteur.',
    'patchCord': 'L’adaptateur s’emboîte sur une des fiches. Tu as maintenant une petite prise à un bout du cordon, une grosse à l’autre.',
    'watchHeadset': 'Tu dénudes le cordon et serres la fiche dessus. Dans les coussinets, un souffle arrive déjà, comme une respiration retenue.',
  };
  @override
  Map<String, String> get objectives => {
    'switch': 'Appeler les trois postes avant minuit.',
    'deck': 'Écouter la bande du lac.',
    'tune': 'Régler les trois molettes de veille.',
    'engineer': 'À qui appartient la voix sur la copie ?',
    'curfew': 'Pourquoi Adrian n’a-t-il pas parlé à minuit ?',
    'patch': 'Rétablir la liaison avec le lac.',
    'pulsecode': 'Mesurer les silences entre les impulsions.',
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

  /// fr: '« Billy ! Lise a disparu le soir de la première, et c’est toi sa doublure. Frappe les trois coups et annonce les entrées pour qu’on lève le rideau. Et si le Masque te salue… c’est qu’il veut ton rôle. »'
  @override
  String get opening =>
      '« Billy ! Lise a disparu le soir de la première, et c’est toi sa doublure. Frappe les trois coups et annonce les entrées pour qu’on lève le rideau. Et si le Masque te salue… c’est qu’il veut ton rôle. »';

  /// fr: '« À toi, Lise. Ce salut est le tien. » « Six semaines de plâtre pour une révérence », soupire Billy. « Tu as glissé à la neuvième marche », dit Adrian. « On m’avait dit que personne n’avait vu », murmure Billy.'
  @override
  String get ending =>
      '« À toi, Lise. Ce salut est le tien. »\n\n« Six semaines de plâtre pour une révérence », soupire Billy.\n« Tu as glissé à la neuvième marche », dit Adrian.\n« On m’avait dit que personne n’avait vu », murmure Billy.';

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
    'prompter': Translations$stories$stage$discoveries$prompter$fr.internal(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'voice': Translations$stories$stage$witnesses$voice$fr.internal(_root),
    'final': Translations$stories$stage$witnesses$final$fr.internal(_root),
    'seam': Translations$stories$stage$witnesses$seam$fr.internal(_root),
    'prompter': Translations$stories$stage$witnesses$prompter$fr.internal(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'bell': Translations$stories$stage$puzzles$bell$fr.internal(_root),
    'score': Translations$stories$stage$puzzles$score$fr.internal(_root),
    'practice': Translations$stories$stage$puzzles$practice$fr.internal(_root),
    'final': Translations$stories$stage$puzzles$final$fr.internal(_root),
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
    'wholeTicket': 'Les deux moitiés se rejoignent. Sur la jointure, le tampon « doublure » est complet.',
    'magnetOnLace': 'Tu noues le lacet à l’anneau de l’aimant. Il pend bien droit au bout du cordon.',
    'liseBouquet': 'Tu glisses la carte sous le ruban. « Pour Lise, qui n’a jamais eu son salut. » Quatre signatures de la troupe, et une cinquième, effacée à la gomme.',
  };
  @override
  Map<String, String> get objectives => {
    'bell': 'Annoncer les trois entrées pour lever le rideau.',
    'lift': 'Monter aux cintres.',
    'practice': 'Faire le noir sur scène.',
    'piano': 'Qui monte sur scène quand le piano se tait ?',
    'model': 'Trouver la porte cachée dans la maquette.',
    'coat': 'Retrouver les doublures du manteau.',
    'testimony': 'Qui portait le manteau de Lise ? Demande à la guichetière.',
    'cue': 'Qu’a entendu la salle le soir de la disparition ?',
    'restore': 'Rendre son entrée à Lise.',
    'tribute': 'Offrir à Lise le salut qu’on lui a volé.',
    'final': 'Régler la lumière du salut.',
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

  /// fr: 'Des ampoules bleues encadrent le guichet. Derrière la vitre, une marionnette remue les lèvres en même temps que toi.'
  @override
  String get description => 'Des ampoules bleues encadrent le guichet. Derrière la vitre, une marionnette remue les lèvres en même temps que toi.';
}

// Path: stories.circus.rooms.caravan
class Translations$stories$circus$rooms$caravan$fr with RoomText {
  Translations$stories$circus$rooms$caravan$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Roulotte du clown'
  @override
  String get name => 'Roulotte du clown';

  /// fr: 'Sur le miroir, des sourires peints finissent de sécher. Le clown se maquillait toujours dos à la porte.'
  @override
  String get description => 'Sur le miroir, des sourires peints finissent de sécher. Le clown se maquillait toujours dos à la porte.';
}

// Path: stories.circus.rooms.ring
class Translations$stories$circus$rooms$ring$fr with RoomText {
  Translations$stories$circus$rooms$ring$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Piste aux trois tabourets'
  @override
  String get name => 'Piste aux trois tabourets';

  /// fr: 'La sciure tourne lentement avec la piste. Trois tabourets attendent sous un pendule immobile.'
  @override
  String get description => 'La sciure tourne lentement avec la piste. Trois tabourets attendent sous un pendule immobile.';
}

// Path: stories.circus.rooms.workshop
class Translations$stories$circus$rooms$workshop$fr with RoomText {
  Translations$stories$circus$rooms$workshop$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Atelier des automates'
  @override
  String get name => 'Atelier des automates';

  /// fr: 'Une boîte à musique est posée sur l’établi, à côté de son carton perforé.'
  @override
  String get description => 'Une boîte à musique est posée sur l’établi, à côté de son carton perforé.';
}

// Path: stories.circus.rooms.mirrors
class Translations$stories$circus$rooms$mirrors$fr with RoomText {
  Translations$stories$circus$rooms$mirrors$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Galerie des glaces'
  @override
  String get name => 'Galerie des glaces';

  /// fr: 'Des dizaines de miroirs déformants. Un seul est un vrai miroir, et il renvoie tout à l’envers.'
  @override
  String get description => 'Des dizaines de miroirs déformants. Un seul est un vrai miroir, et il renvoie tout à l’envers.';
}

// Path: stories.circus.rooms.lastLaugh
class Translations$stories$circus$rooms$lastLaugh$fr with RoomText {
  Translations$stories$circus$rooms$lastLaugh$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cercle du dernier rire'
  @override
  String get name => 'Cercle du dernier rire';

  /// fr: 'Au centre d’une petite piste, le clown salue tour à tour trois chaises vides. Elles lui répondent en grinçant.'
  @override
  String get description => 'Au centre d’une petite piste, le clown salue tour à tour trois chaises vides. Elles lui répondent en grinçant.';
}

// Path: stories.circus.rooms.photoTent
class Translations$stories$circus$rooms$photoTent$fr with RoomText {
  Translations$stories$circus$rooms$photoTent$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tente du photographe · l’été du cirque'
  @override
  String get name => 'Tente du photographe · l’été du cirque';

  /// fr: 'C’est l’été où le cirque s’est arrêté au lac. Le photographe porte autour du cou une boîte vide. Sur son tabouret, une veste de clown attend son propriétaire.'
  @override
  String get description => 'C’est l’été où le cirque s’est arrêté au lac. Le photographe porte autour du cou une boîte vide. Sur son tabouret, une veste de clown attend son propriétaire.';
}

// Path: stories.circus.rooms.organ
class Translations$stories$circus$rooms$organ$fr with RoomText {
  Translations$stories$circus$rooms$organ$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Orgue de parade · l’été du cirque'
  @override
  String get name => 'Orgue de parade · l’été du cirque';

  /// fr: 'Les tuyaux de cuivre reflètent les guirlandes éteintes. Sur le soufflet, un chat a laissé des traces de pattes.'
  @override
  String get description => 'Les tuyaux de cuivre reflètent les guirlandes éteintes. Sur le soufflet, un chat a laissé des traces de pattes.';
}

// Path: stories.circus.rooms.tailor
class Translations$stories$circus$rooms$tailor$fr with RoomText {
  Translations$stories$circus$rooms$tailor$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Échoppe du tailleur · l’été du cirque'
  @override
  String get name => 'Échoppe du tailleur · l’été du cirque';

  /// fr: 'Trois coupons de tissu pendent à la fenêtre. Au fond, la maquette du petit train du cirque.'
  @override
  String get description => 'Trois coupons de tissu pendent à la fenêtre. Au fond, la maquette du petit train du cirque.';
}

// Path: stories.circus.rooms.railway
class Translations$stories$circus$rooms$railway$fr with RoomText {
  Translations$stories$circus$rooms$railway$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Petit train du terminus · l’été du cirque'
  @override
  String get name => 'Petit train du terminus · l’été du cirque';

  /// fr: 'Chaque wagon transporte le décor d’un numéro. Le dernier est resté ouvert, comme si quelqu’un devait y revenir en vitesse.'
  @override
  String get description => 'Chaque wagon transporte le décor d’un numéro. Le dernier est resté ouvert, comme si quelqu’un devait y revenir en vitesse.';
}

// Path: stories.circus.discoveries.poster
class Translations$stories$circus$discoveries$poster$fr with DiscoveryText {
  Translations$stories$circus$discoveries$poster$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le programme délavé'
  @override
  String get name => 'Le programme délavé';

  /// fr: 'Sur le programme, les places se paient en figures : une étoile vaut trois sous, une lune deux, un soleil cinq. L’entrée des artistes coûte deux lunes et une étoile.'
  @override
  String get text => 'Sur le programme, les places se paient en figures : une étoile vaut trois sous, une lune deux, un soleil cinq. L’entrée des artistes coûte deux lunes et une étoile.';
}

// Path: stories.circus.discoveries.coin
class Translations$stories$circus$discoveries$coin$fr with DiscoveryText {
  Translations$stories$circus$discoveries$coin$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La monnaie trouée'
  @override
  String get name => 'La monnaie trouée';

  /// fr: 'Sous la caisse, un vieux sou percé. Les enfants y passaient un fil pour le faire danser.'
  @override
  String get text => 'Sous la caisse, un vieux sou percé. Les enfants y passaient un fil pour le faire danser.';
}

// Path: stories.circus.discoveries.till
class Translations$stories$circus$discoveries$till$fr with DiscoveryText {
  Translations$stories$circus$discoveries$till$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La caisse des artistes'
  @override
  String get name => 'La caisse des artistes';

  /// fr: 'La caisse sonne, et la porte de la piste se déverrouille. La marionnette murmure : « Reste après la dernière. »'
  @override
  String get text => 'La caisse sonne, et la porte de la piste se déverrouille. La marionnette murmure : « Reste après la dernière. »';

  /// fr: 'La caisse attend le prix de l’entrée des artistes, écrit sur le programme.'
  @override
  String? get hint => 'La caisse attend le prix de l’entrée des artistes, écrit sur le programme.';
}

// Path: stories.circus.discoveries.puppet
class Translations$stories$circus$discoveries$puppet$fr with DiscoveryText {
  Translations$stories$circus$discoveries$puppet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La marionnette du guichet'
  @override
  String get name => 'La marionnette du guichet';

  /// fr: 'Même quand tu te tais, la marionnette remue les lèvres. On entend la voix d’un garçon qui répète « À moi, à moi », sans que personne ne lui donne la parole.'
  @override
  String get text => 'Même quand tu te tais, la marionnette remue les lèvres. On entend la voix d’un garçon qui répète « À moi, à moi », sans que personne ne lui donne la parole.';
}

// Path: stories.circus.discoveries.thread
class Translations$stories$circus$discoveries$thread$fr with DiscoveryText {
  Translations$stories$circus$discoveries$thread$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le fil de marionnette'
  @override
  String get name => 'Le fil de marionnette';

  /// fr: 'Un fil bleu de marionnettiste s’est déroulé sur le tapis.'
  @override
  String get text => 'Un fil bleu de marionnettiste s’est déroulé sur le tapis.';
}

// Path: stories.circus.discoveries.diary
class Translations$stories$circus$discoveries$diary$fr with DiscoveryText {
  Translations$stories$circus$discoveries$diary$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le dos du miroir'
  @override
  String get name => 'Le dos du miroir';

  /// fr: 'Le miroir de la roulotte'
  @override
  String? get target => 'Le miroir de la roulotte';

  /// fr: 'Derrière le miroir, un mot du clown : « Qu’on me laisse une photo où je fais la tête. Une seule. » Sur toutes les photos de la roulotte, quelqu’un a repeint son sourire au pinceau. Coincé derrière le miroir, tu trouves aussi un manchon de carton noir, percé d’une fente.'
  @override
  String get text =>
      'Derrière le miroir, un mot du clown : « Qu’on me laisse une photo où je fais la tête. Une seule. » Sur toutes les photos de la roulotte, quelqu’un a repeint son sourire au pinceau. Coincé derrière le miroir, tu trouves aussi un manchon de carton noir, percé d’une fente.';
}

// Path: stories.circus.discoveries.photo
class Translations$stories$circus$discoveries$photo$fr with DiscoveryText {
  Translations$stories$circus$discoveries$photo$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La boîte au sol'
  @override
  String get name => 'La boîte au sol';

  /// fr: 'Le sou glisse dans la fente de la boîte, et le double fond s’ouvre. Dedans, une seule photo : le clown sans maquillage, les sourcils froncés. Au dos : « Pour Michael. »'
  @override
  String get text => 'Le sou glisse dans la fente de la boîte, et le double fond s’ouvre. Dedans, une seule photo : le clown sans maquillage, les sourcils froncés. Au dos : « Pour Michael. »';

  /// fr: 'Au fond de la fente, une languette de cuivre. Il manque un bon centimètre pour l’atteindre du bout de l’ongle.'
  @override
  String? get hint => 'Au fond de la fente, une languette de cuivre. Il manque un bon centimètre pour l’atteindre du bout de l’ongle.';
}

// Path: stories.circus.discoveries.palette
class Translations$stories$circus$discoveries$palette$fr with DiscoveryText {
  Translations$stories$circus$discoveries$palette$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les boîtes de fard'
  @override
  String get name => 'Les boîtes de fard';

  /// fr: 'Trois boîtes de fard, une par maquillage : Lune porte une larme, Soleil une couronne, Pluie une spirale.'
  @override
  String get text => 'Trois boîtes de fard, une par maquillage : Lune porte une larme, Soleil une couronne, Pluie une spirale.';
}

// Path: stories.circus.discoveries.frame
class Translations$stories$circus$discoveries$frame$fr with DiscoveryText {
  Translations$stories$circus$discoveries$frame$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cadre doré'
  @override
  String get name => 'Le cadre doré';

  /// fr: 'Près du miroir, un petit cadre doré, vide. Au dos, le clown a écrit : « Pour la vraie photo. »'
  @override
  String get text => 'Près du miroir, un petit cadre doré, vide. Au dos, le clown a écrit : « Pour la vraie photo. »';
}

// Path: stories.circus.discoveries.pendulum
class Translations$stories$circus$discoveries$pendulum$fr with DiscoveryText {
  Translations$stories$circus$discoveries$pendulum$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le petit balancier'
  @override
  String get name => 'Le petit balancier';

  /// fr: 'Le sou suspendu remet le pendule en marche. Les tabourets se mettent à tourner.'
  @override
  String get text => 'Le sou suspendu remet le pendule en marche. Les tabourets se mettent à tourner.';

  /// fr: 'Il ne reste qu’un crochet au bas du balancier. Quand tu tires dessus, un tabouret tourne d’un cran.'
  @override
  String? get hint => 'Il ne reste qu’un crochet au bas du balancier. Quand tu tires dessus, un tabouret tourne d’un cran.';
}

// Path: stories.circus.discoveries.stools
class Translations$stories$circus$discoveries$stools$fr with DiscoveryText {
  Translations$stories$circus$discoveries$stools$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le refrain des places'
  @override
  String get name => 'Le refrain des places';

  /// fr: 'Sur la peau du tambour, le refrain du numéro : « La première révérence à la couronne, la deuxième à la spirale, la dernière à la larme. »'
  @override
  String get text => 'Sur la peau du tambour, le refrain du numéro : « La première révérence à la couronne, la deuxième à la spirale, la dernière à la larme. »';
}

// Path: stories.circus.discoveries.rehearse
class Translations$stories$circus$discoveries$rehearse$fr with DiscoveryText {
  Translations$stories$circus$discoveries$rehearse$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Répétition du carrousel'
  @override
  String get name => 'Répétition du carrousel';

  /// fr: 'Le carrousel'
  @override
  String? get target => 'Le carrousel';

  /// fr: 'Les trois artistes sont à leur place. Une trappe s’ouvre sous la piste, vers l’atelier.'
  @override
  String get text => 'Les trois artistes sont à leur place. Une trappe s’ouvre sous la piste, vers l’atelier.';

  /// fr: 'Le refrain du tambour donne l’ordre des saluts. Les boîtes de fard disent quel artiste porte quel dessin.'
  @override
  String? get hint => 'Le refrain du tambour donne l’ordre des saluts. Les boîtes de fard disent quel artiste porte quel dessin.';
}

// Path: stories.circus.discoveries.umbrella
class Translations$stories$circus$discoveries$umbrella$fr with DiscoveryText {
  Translations$stories$circus$discoveries$umbrella$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Contre la caisse aux accessoires'
  @override
  String get name => 'Contre la caisse aux accessoires';

  /// fr: 'Contre la caisse aux accessoires, un parapluie jaune à la taille d’un enfant. Ce n’est pas un accessoire de clown. Le manche est poli à force d’avoir été serré.'
  @override
  String get text => 'Contre la caisse aux accessoires, un parapluie jaune à la taille d’un enfant. Ce n’est pas un accessoire de clown. Le manche est poli à force d’avoir été serré.';
}

// Path: stories.circus.discoveries.strip
class Translations$stories$circus$discoveries$strip$fr with DiscoveryText {
  Translations$stories$circus$discoveries$strip$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le ruban perforé'
  @override
  String get name => 'Le ruban perforé';

  /// fr: 'Le carton perforé de la boîte à musique. À la place des notes, quatre dessins : une larme, une larme, une spirale, une couronne.'
  @override
  String get text => 'Le carton perforé de la boîte à musique. À la place des notes, quatre dessins : une larme, une larme, une spirale, une couronne.';
}

// Path: stories.circus.discoveries.box
class Translations$stories$circus$discoveries$box$fr with DiscoveryText {
  Translations$stories$circus$discoveries$box$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Remonter la boîte'
  @override
  String get name => 'Remonter la boîte';

  /// fr: 'La boîte à musique'
  @override
  String? get target => 'La boîte à musique';

  /// fr: 'La boîte joue sa berceuse. Au fond de l’atelier, une porte s’ouvre sur la galerie des glaces.'
  @override
  String get text => 'La boîte joue sa berceuse. Au fond de l’atelier, une porte s’ouvre sur la galerie des glaces.';

  /// fr: 'Les boîtes de fard de la roulotte disent quel artiste porte chaque dessin.'
  @override
  String? get hint => 'Les boîtes de fard de la roulotte disent quel artiste porte chaque dessin.';
}

// Path: stories.circus.discoveries.nose
class Translations$stories$circus$discoveries$nose$fr with DiscoveryText {
  Translations$stories$circus$discoveries$nose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le nez de liège'
  @override
  String get name => 'Le nez de liège';

  /// fr: 'Un nez rouge en liège, marqué de traces de dents. À l’intérieur, une étiquette porte le vrai nom du clown : Émile.'
  @override
  String get text => 'Un nez rouge en liège, marqué de traces de dents. À l’intérieur, une étiquette porte le vrai nom du clown : Émile.';
}

// Path: stories.circus.discoveries.threshold
class Translations$stories$circus$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$circus$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La tente dessinée'
  @override
  String get name => 'La tente dessinée';

  /// fr: 'Au bout du carton perforé, une tente est dessinée. Tu t’en approches : c’est l’été où le cirque est venu au lac.'
  @override
  String get text => 'Au bout du carton perforé, une tente est dessinée. Tu t’en approches : c’est l’été où le cirque est venu au lac.';

  /// fr: 'Regarde le carton perforé jusqu’au bout.'
  @override
  String? get hint => 'Regarde le carton perforé jusqu’au bout.';
}

// Path: stories.circus.discoveries.glass
class Translations$stories$circus$discoveries$glass$fr with DiscoveryText {
  Translations$stories$circus$discoveries$glass$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les trois reflets'
  @override
  String get name => 'Les trois reflets';

  /// fr: 'Dans le vrai miroir, tu lis de gauche à droite : Soleil, Lune, Pluie. Mais ce miroir renvoie tout à l’envers.'
  @override
  String get text => 'Dans le vrai miroir, tu lis de gauche à droite : Soleil, Lune, Pluie. Mais ce miroir renvoie tout à l’envers.';
}

// Path: stories.circus.discoveries.name
class Translations$stories$circus$discoveries$name$fr with DiscoveryText {
  Translations$stories$circus$discoveries$name$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Appeler Émile'
  @override
  String get name => 'Appeler Émile';

  /// fr: 'Le miroir étroit'
  @override
  String? get target => 'Le miroir étroit';

  /// fr: 'Tu prononces le nom écrit dans le nez. Derrière les miroirs, une voix d’homme répond : « Je termine mon numéro. » Un passage s’ouvre vers une petite piste.'
  @override
  String get text => 'Tu prononces le nom écrit dans le nez. Derrière les miroirs, une voix d’homme répond : « Je termine mon numéro. » Un passage s’ouvre vers une petite piste.';

  /// fr: 'Personne ne connaît le vrai nom du clown. Il le gardait sur lui, dans un accessoire.'
  @override
  String? get hint => 'Personne ne connaît le vrai nom du clown. Il le gardait sur lui, dans un accessoire.';
}

// Path: stories.circus.discoveries.final
class Translations$stories$circus$discoveries$final$fr with DiscoveryText {
  Translations$stories$circus$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tourner la piste'
  @override
  String get name => 'Tourner la piste';

  /// fr: 'La piste se met à tourner avec les masques. Leurs bouches peintes rient toutes seules. Émile se place entre eux et la photo, puis te lance la première balle.'
  @override
  String get text => 'La piste se met à tourner avec les masques. Leurs bouches peintes rient toutes seules. Émile se place entre eux et la photo, puis te lance la première balle.';

  /// fr: 'Le vrai miroir de la galerie montre les artistes à l’envers.'
  @override
  String? get hint => 'Le vrai miroir de la galerie montre les artistes à l’envers.';
}

// Path: stories.circus.discoveries.gift
class Translations$stories$circus$discoveries$gift$fr with DiscoveryText {
  Translations$stories$circus$discoveries$gift$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Poser le portrait'
  @override
  String get name => 'Poser le portrait';

  /// fr: 'La chaise au bord de la piste'
  @override
  String? get target => 'La chaise au bord de la piste';

  /// fr: 'Tu poses le portrait sur la première chaise. Émile cesse de saluer. Il regarde longtemps la photo : sa main, et une petite main dans la sienne. « C’est la vraie », dit-il. Puis il reprend ses balles, sans sourire.'
  @override
  String get text =>
      'Tu poses le portrait sur la première chaise. Émile cesse de saluer. Il regarde longtemps la photo : sa main, et une petite main dans la sienne. « C’est la vraie », dit-il. Puis il reprend ses balles, sans sourire.';

  /// fr: 'Sur la première chaise, un rectangle de bois clair se détache dans la poussière. Émile y jette un coup d’œil après chaque salut.'
  @override
  String? get hint => 'Sur la première chaise, un rectangle de bois clair se détache dans la poussière. Émile y jette un coup d’œil après chaque salut.';
}

// Path: stories.circus.discoveries.photographer
class Translations$stories$circus$discoveries$photographer$fr with DiscoveryText {
  Translations$stories$circus$discoveries$photographer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Interroger le photographe'
  @override
  String get name => 'Interroger le photographe';

  /// fr: 'Le photographe t’explique que le directeur faisait repeindre les sourires sur chaque tirage. Il te confie une lentille de verre : Émile gardait le reste de la visionneuse dans sa roulotte. Le négatif, lui, a voyagé caché dans la caisse de l’orgue.'
  @override
  String get text =>
      'Le photographe t’explique que le directeur faisait repeindre les sourires sur chaque tirage. Il te confie une lentille de verre : Émile gardait le reste de la visionneuse dans sa roulotte. Le négatif, lui, a voyagé caché dans la caisse de l’orgue.';
}

// Path: stories.circus.discoveries.ticket
class Translations$stories$circus$discoveries$ticket$fr with DiscoveryText {
  Translations$stories$circus$discoveries$ticket$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les bons de chargement'
  @override
  String get name => 'Les bons de chargement';

  /// fr: 'Les bons de chargement : le wagon bleu pour les costumes, le jaune pour les gradins en bois, le rouge pour l’orgue.'
  @override
  String get text => 'Les bons de chargement : le wagon bleu pour les costumes, le jaune pour les gradins en bois, le rouge pour l’orgue.';
}

// Path: stories.circus.discoveries.pipes
class Translations$stories$circus$discoveries$pipes$fr with DiscoveryText {
  Translations$stories$circus$discoveries$pipes$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La partition du départ'
  @override
  String get name => 'La partition du départ';

  /// fr: 'Sur le pupitre de l’orgue, la partition jouée au départ du convoi. Émile a écrit dans la marge : « Pour le petit. »'
  @override
  String get text => 'Sur le pupitre de l’orgue, la partition jouée au départ du convoi. Émile a écrit dans la marge : « Pour le petit. »';
}

// Path: stories.circus.discoveries.song
class Translations$stories$circus$discoveries$song$fr with DiscoveryText {
  Translations$stories$circus$discoveries$song$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Jouer le départ du convoi'
  @override
  String get name => 'Jouer le départ du convoi';

  /// fr: 'Le clavier de l’orgue'
  @override
  String? get target => 'Le clavier de l’orgue';

  /// fr: 'Tu joues l’air du départ. Le soufflet se replie et libère une boîte à charnières, cachée dans la caisse. Dedans, une bande de négatif aux silhouettes minuscules.'
  @override
  String get text => 'Tu joues l’air du départ. Le soufflet se replie et libère une boîte à charnières, cachée dans la caisse. Dedans, une bande de négatif aux silhouettes minuscules.';

  /// fr: 'La partition du départ est sur le pupitre.'
  @override
  String? get hint => 'La partition du départ est sur le pupitre.';
}

// Path: stories.circus.discoveries.silks
class Translations$stories$circus$discoveries$silks$fr with DiscoveryText {
  Translations$stories$circus$discoveries$silks$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le carnet du tailleur'
  @override
  String get name => 'Le carnet du tailleur';

  /// fr: 'Le carnet du tailleur note l’ordre de chargement, ce matin-là : l’orgue d’abord, puis les costumes, puis les gradins.'
  @override
  String get text => 'Le carnet du tailleur note l’ordre de chargement, ce matin-là : l’orgue d’abord, puis les costumes, puis les gradins.';
}

// Path: stories.circus.discoveries.wagons
class Translations$stories$circus$discoveries$wagons$fr with DiscoveryText {
  Translations$stories$circus$discoveries$wagons$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Reformer le convoi'
  @override
  String get name => 'Reformer le convoi';

  /// fr: 'Les wagons miniatures'
  @override
  String? get target => 'Les wagons miniatures';

  /// fr: 'Le petit train repart dans le bon ordre. Les fanions montent, et la maquette se met en route vers le terminus.'
  @override
  String get text => 'Le petit train repart dans le bon ordre. Les fanions montent, et la maquette se met en route vers le terminus.';

  /// fr: 'Le carnet du tailleur donne l’ordre de chargement, les bons la couleur de chaque wagon.'
  @override
  String? get hint => 'Le carnet du tailleur donne l’ordre de chargement, les bons la couleur de chaque wagon.';
}

// Path: stories.circus.discoveries.tailor
class Translations$stories$circus$discoveries$tailor$fr with DiscoveryText {
  Translations$stories$circus$discoveries$tailor$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au tailleur'
  @override
  String get name => 'Parler au tailleur';

  /// fr: '« Du plus lourd au plus léger. Si on charge les gradins avant l’orgue, on casse les roues. » Le tailleur enroule son mètre autour de ses doigts.'
  @override
  String get text => '« Du plus lourd au plus léger. Si on charge les gradins avant l’orgue, on casse les roues. » Le tailleur enroule son mètre autour de ses doigts.';
}

// Path: stories.circus.discoveries.convoy
class Translations$stories$circus$discoveries$convoy$fr with DiscoveryText {
  Translations$stories$circus$discoveries$convoy$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le chargement du dernier matin'
  @override
  String get name => 'Le chargement du dernier matin';

  /// fr: '« Alors c’est dans la caisse de l’orgue qu’Émile avait caché un enfant ! Cinq places vendues, quatre gamins dans les gradins… » Le tailleur soulève la barrière de la maquette. « Ce cinquième-là, personne n’est jamais venu le chercher. »'
  @override
  String get text =>
      '« Alors c’est dans la caisse de l’orgue qu’Émile avait caché un enfant ! Cinq places vendues, quatre gamins dans les gradins… » Le tailleur soulève la barrière de la maquette. « Ce cinquième-là, personne n’est jamais venu le chercher. »';

  /// fr: 'Le tailleur garde la maquette. Les bons de chargement et la trouvaille dans l’orgue pourraient lui rappeler le départ.'
  @override
  String? get hint => 'Le tailleur garde la maquette. Les bons de chargement et la trouvaille dans l’orgue pourraient lui rappeler le départ.';
}

// Path: stories.circus.discoveries.restore
class Translations$stories$circus$discoveries$restore$fr with DiscoveryText {
  Translations$stories$circus$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Choisir une vue sur le négatif'
  @override
  String get name => 'Choisir une vue sur le négatif';

  /// fr: 'Les wagons du cirque'
  @override
  String? get target => 'Les wagons du cirque';

  /// fr: 'Sous la loupe, tu reconnais une main d’enfant dans celle d’Émile. De l’autre main, il retient la porte de la roulotte. Tu tires l’épreuve. Sur le papier qui sèche, personne n’a repeint son sourire.'
  @override
  String get text =>
      'Sous la loupe, tu reconnais une main d’enfant dans celle d’Émile. De l’autre main, il retient la porte de la roulotte. Tu tires l’épreuve. Sur le papier qui sèche, personne n’a repeint son sourire.';

  /// fr: 'Il faut regarder le négatif de près. Le photographe et Émile se partageaient la visionneuse.'
  @override
  String? get hint => 'Il faut regarder le négatif de près. Le photographe et Émile se partageaient la visionneuse.';
}

// Path: stories.circus.discoveries.horse
class Translations$stories$circus$discoveries$horse$fr with DiscoveryText {
  Translations$stories$circus$discoveries$horse$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cheval plié'
  @override
  String get name => 'Le cheval plié';

  /// fr: 'Un cheval en papier est tombé du train. Le garçon qui le ramasse ressemble à Adrian, mais il rit, la bouche pleine de sucre.'
  @override
  String get text => 'Un cheval en papier est tombé du train. Le garçon qui le ramasse ressemble à Adrian, mais il rit, la bouche pleine de sucre.';
}

// Path: stories.circus.discoveries.wagon
class Translations$stories$circus$discoveries$wagon$fr with DiscoveryText {
  Translations$stories$circus$discoveries$wagon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le wagon ouvert'
  @override
  String get name => 'Le wagon ouvert';

  /// fr: 'Dans le dernier wagon, une couverture d’enfant encore tiède, et une bobine de fil rouge entamée. Celui qui dormait là est parti sans rien emporter.'
  @override
  String get text => 'Dans le dernier wagon, une couverture d’enfant encore tiède, et une bobine de fil rouge entamée. Celui qui dormait là est parti sans rien emporter.';
}

// Path: stories.circus.discoveries.prompter
class Translations$stories$circus$discoveries$prompter$fr with DiscoveryText {
  Translations$stories$circus$discoveries$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au souffleur'
  @override
  String get name => 'Parler au souffleur';

  /// fr: 'Près du guichet, un petit homme en chapeau melon déchire des billets sans les vendre. Son carnet est ouvert sur le comptoir. Sur la page : « Ce soir, complet. Au premier rang : quelqu’un qui n’a pas payé. » Il souligne la ligne et te fait un clin d’œil.'
  @override
  String get text =>
      'Près du guichet, un petit homme en chapeau melon déchire des billets sans les vendre. Son carnet est ouvert sur le comptoir. Sur la page : « Ce soir, complet. Au premier rang : quelqu’un qui n’a pas payé. » Il souligne la ligne et te fait un clin d’œil.';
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

  /// fr: 'Michael, regarde bien mes mains. Tant qu’une balle est en l’air, ils croient que je souris. Aide-moi à finir le numéro.'
  @override
  String get greeting => 'Michael, regarde bien mes mains. Tant qu’une balle est en l’air, ils croient que je souris. Aide-moi à finir le numéro.';
}

// Path: stories.circus.witnesses.photographer
class Translations$stories$circus$witnesses$photographer$fr with WitnessText {
  Translations$stories$circus$witnesses$photographer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le photographe'
  @override
  String get name => 'Le photographe';

  /// fr: 'Sur la planche, entre deux sourires, il y a une seconde où il ne joue plus. C’est celle-là que je cherche.'
  @override
  String get aside => 'Sur la planche, entre deux sourires, il y a une seconde où il ne joue plus. C’est celle-là que je cherche.';

  /// fr: 'Tiens le verre par le bord, Michael. Émile gardait le carton de la visionneuse, moi la lentille. Son négatif est caché dans la caisse de l’orgue.'
  @override
  String get greeting => 'Tiens le verre par le bord, Michael. Émile gardait le carton de la visionneuse, moi la lentille. Son négatif est caché dans la caisse de l’orgue.';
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

  /// fr: 'L’orgue d’abord, ensuite les costumes. Si tu mets les gradins au fond, le timon se soulève et personne ne part.'
  @override
  String get greeting => 'L’orgue d’abord, ensuite les costumes. Si tu mets les gradins au fond, le timon se soulève et personne ne part.';
}

// Path: stories.circus.witnesses.prompter
class Translations$stories$circus$witnesses$prompter$fr with WitnessText {
  Translations$stories$circus$witnesses$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le souffleur'
  @override
  String get name => 'Le souffleur';

  /// fr: 'Michael va encore rire de sa propre blague avant la chute. Faites semblant d’être surpris.'
  @override
  String get aside => 'Michael va encore rire de sa propre blague avant la chute. Faites semblant d’être surpris.';

  /// fr: 'Vous ne payez jamais, vous. Vous étiez chez Freddy, chez Billy, chez Jason. Toujours au premier rang, jamais de billet.'
  @override
  String get greeting => 'Vous ne payez jamais, vous. Vous étiez chez Freddy, chez Billy, chez Jason. Toujours au premier rang, jamais de billet.';
}

// Path: stories.circus.puzzles.till
class Translations$stories$circus$puzzles$till$fr with PuzzleText {
  Translations$stories$circus$puzzles$till$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Compose le prix d’une entrée des artistes.'
  @override
  String get prompt => 'Compose le prix d’une entrée des artistes.';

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

  /// fr: 'Place les artistes dans l’ordre du refrain. Tu peux faire tourner les trois tabourets d’un cran, ou échanger les deux premiers.'
  @override
  String get prompt => 'Place les artistes dans l’ordre du refrain. Tu peux faire tourner les trois tabourets d’un cran, ou échanger les deux premiers.';

  @override
  List<String> get labels => [
    'Tourner les tabourets',
    'Échanger les deux premiers',
  ];
}

// Path: stories.circus.puzzles.box
class Translations$stories$circus$puzzles$box$fr with PuzzleText {
  Translations$stories$circus$puzzles$box$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Perce le carton : une note par colonne, sur la ligne de l’artiste qui porte le dessin.'
  @override
  String get prompt => 'Perce le carton : une note par colonne, sur la ligne de l’artiste qui porte le dessin.';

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

  /// fr: 'Remets les artistes dans leur ordre réel, pas dans celui du miroir.'
  @override
  String get prompt => 'Remets les artistes dans leur ordre réel, pas dans celui du miroir.';

  @override
  List<String> get labels => [
    'Tourner les tabourets',
    'Échanger les deux premiers',
  ];
}

// Path: stories.circus.puzzles.photographer
class Translations$stories$circus$puzzles$photographer$fr with PuzzleText {
  Translations$stories$circus$puzzles$photographer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'D’après le photographe, qu’est-ce que les affiches cachaient du vrai visage d’Émile ?'
  @override
  String get prompt => 'D’après le photographe, qu’est-ce que les affiches cachaient du vrai visage d’Émile ?';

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
    'La photo a été prise pendant une chute',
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

  /// fr: 'Le tailleur a vu partir le convoi. Rapproche son récit des bons de chargement et de ce que t’a dit le photographe. Que s’est-il passé ?'
  @override
  String get prompt => 'Le tailleur a vu partir le convoi. Rapproche son récit des bons de chargement et de ce que t’a dit le photographe. Que s’est-il passé ?';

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
    '« Émile, tout seul. Je lui ai proposé un coup de main. Il m’a fait signe de me taire et il s’est mis à chanter une berceuse. »',
    '« J’ai vu quatre petits doigts sous le couvercle de la caisse. Émile a calé la porte du wagon pour laisser passer l’air. »',
    '« Il comptait la recette, pas les enfants. Cinq places vendues, quatre gamins dans les gradins. »',
  ];
}

// Path: stories.circus.puzzles.wagons
class Translations$stories$circus$puzzles$wagons$fr with PuzzleText {
  Translations$stories$circus$puzzles$wagons$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Au terminus, les wagons arrivent dans l’ordre inverse du chargement. Forme le train dans cet ordre d’arrivée, en t’aidant de la voie de garage.'
  @override
  String get prompt => 'Au terminus, les wagons arrivent dans l’ordre inverse du chargement. Forme le train dans cet ordre d’arrivée, en t’aidant de la voie de garage.';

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

  /// fr: 'Le négatif contient trois vues à la suite. Le directeur voulait le salut pour son affiche. Émile, lui, voulait garder celle où un enfant passe la porte. Laquelle tires-tu ?'
  @override
  String get prompt => 'Le négatif contient trois vues à la suite. Le directeur voulait le salut pour son affiche. Émile, lui, voulait garder celle où un enfant passe la porte. Laquelle tires-tu ?';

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

  /// fr: 'Le feu est mort. Le chapeau de Freddy sent la laine mouillée. Entre les pins se dressent les décors des cinq récits.'
  @override
  String get description => 'Le feu est mort. Le chapeau de Freddy sent la laine mouillée. Entre les pins se dressent les décors des cinq récits.';
}

// Path: stories.dawn.rooms.costumes
class Translations$stories$dawn$rooms$costumes$fr with RoomText {
  Translations$stories$dawn$rooms$costumes$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Tente des costumes'
  @override
  String get name => 'Tente des costumes';

  /// fr: 'Une tente de théâtre a poussé entre les pins, pleine des accessoires de Billy. Au plafond, trois petites lampes de poursuite.'
  @override
  String get description => 'Une tente de théâtre a poussé entre les pins, pleine des accessoires de Billy. Au plafond, trois petites lampes de poursuite.';
}

// Path: stories.dawn.rooms.trail
class Translations$stories$dawn$rooms$trail$fr with RoomText {
  Translations$stories$dawn$rooms$trail$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Sentier des gardes'
  @override
  String get name => 'Sentier des gardes';

  /// fr: 'Derrière toi, la tente se dégonfle. Les arbres portent les balises de la mère de Jason.'
  @override
  String get description => 'Derrière toi, la tente se dégonfle. Les arbres portent les balises de la mère de Jason.';
}

// Path: stories.dawn.rooms.mirrors
class Translations$stories$dawn$rooms$mirrors$fr with RoomText {
  Translations$stories$dawn$rooms$mirrors$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Roulotte des miroirs'
  @override
  String get name => 'Roulotte des miroirs';

  /// fr: 'La roulotte du cirque de Michael s’est arrêtée au bout de l’allée. Sur les marches, sa pièce tourne encore. Trois masques gardent la petite porte du fond.'
  @override
  String get description => 'La roulotte du cirque de Michael s’est arrêtée au bout de l’allée. Sur les marches, sa pièce tourne encore. Trois masques gardent la petite porte du fond.';
}

// Path: stories.dawn.rooms.rescue
class Translations$stories$dawn$rooms$rescue$fr with RoomText {
  Translations$stories$dawn$rooms$rescue$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Poste des secours'
  @override
  String get name => 'Poste des secours';

  /// fr: 'Une borne de secours, comme on en trouve au bord des routes. Son antenne porte le numéro six. La voix d’Adrian sort de chaque haut-parleur. Derrière elle, tu entends le jour se lever.'
  @override
  String get description =>
      'Une borne de secours, comme on en trouve au bord des routes. Son antenne porte le numéro six. La voix d’Adrian sort de chaque haut-parleur. Derrière elle, tu entends le jour se lever.';
}

// Path: stories.dawn.rooms.road
class Translations$stories$dawn$rooms$road$fr with RoomText {
  Translations$stories$dawn$rooms$road$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Route du matin'
  @override
  String get name => 'Route du matin';

  /// fr: 'La route du matin. Le premier car descend vers la vallée.'
  @override
  String get description => 'La route du matin. Le premier car descend vers la vallée.';
}

// Path: stories.dawn.discoveries.lamp
class Translations$stories$dawn$discoveries$lamp$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$lamp$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La torche de Freddy'
  @override
  String get name => 'La torche de Freddy';

  /// fr: 'La torche de Freddy, tombée dans l’herbe. Elle n’a plus de pile.'
  @override
  String get text => 'La torche de Freddy, tombée dans l’herbe. Elle n’a plus de pile.';
}

// Path: stories.dawn.discoveries.cell
class Translations$stories$dawn$discoveries$cell$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$cell$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le poste de poche'
  @override
  String get name => 'Le poste de poche';

  /// fr: 'Sous le couvercle du poste de poche, une pile de secours.'
  @override
  String get text => 'Sous le couvercle du poste de poche, une pile de secours.';
}

// Path: stories.dawn.discoveries.page
class Translations$stories$dawn$discoveries$page$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$page$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Lire la dernière page'
  @override
  String get name => 'Lire la dernière page';

  /// fr: 'La page épinglée'
  @override
  String? get target => 'La page épinglée';

  /// fr: 'Tu éclaires la dernière page par transparence. Au dos, on a recopié la consigne du salut de Billy : « Seul le centre reste allumé. » Une ligne de craie mène à une tente.'
  @override
  String get text => 'Tu éclaires la dernière page par transparence. Au dos, on a recopié la consigne du salut de Billy : « Seul le centre reste allumé. » Une ligne de craie mène à une tente.';

  /// fr: 'Tu devines des lettres au verso. La lueur des braises passe à travers le papier, juste assez pour en lire une ou deux.'
  @override
  String? get hint => 'Tu devines des lettres au verso. La lueur des braises passe à travers le papier, juste assez pour en lire une ou deux.';
}

// Path: stories.dawn.discoveries.embers
class Translations$stories$dawn$discoveries$embers$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$embers$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter les braises'
  @override
  String get name => 'Écouter les braises';

  /// fr: 'Les braises'
  @override
  String? get target => 'Les braises';

  /// fr: 'Entre deux craquements, les braises répètent la phrase d’Adrian. À chaque fois, il manque un mot.'
  @override
  String get text => 'Entre deux craquements, les braises répètent la phrase d’Adrian. À chaque fois, il manque un mot.';
}

// Path: stories.dawn.discoveries.play
class Translations$stories$dawn$discoveries$play$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$play$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Donner la lumière'
  @override
  String get name => 'Donner la lumière';

  /// fr: 'Les projecteurs'
  @override
  String? get target => 'Les projecteurs';

  /// fr: 'Il ne reste qu’une ombre sur la toile de la tente. Elle désigne le sentier de Jason.'
  @override
  String get text => 'Il ne reste qu’une ombre sur la toile de la tente. Elle désigne le sentier de Jason.';

  /// fr: 'La dernière page du cahier dit quelle lampe laisser allumée.'
  @override
  String? get hint => 'La dernière page du cahier dit quelle lampe laisser allumée.';
}

// Path: stories.dawn.discoveries.map
class Translations$stories$dawn$discoveries$map$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$map$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La doublure du manteau'
  @override
  String get name => 'La doublure du manteau';

  /// fr: 'Dans la doublure d’un manteau, Jason a brodé un itinéraire : d’abord l’aulne (A), puis le bouleau (B). Le cèdre (C) est tombé cette nuit.'
  @override
  String get text => 'Dans la doublure d’un manteau, Jason a brodé un itinéraire : d’abord l’aulne (A), puis le bouleau (B). Le cèdre (C) est tombé cette nuit.';
}

// Path: stories.dawn.discoveries.cross
class Translations$stories$dawn$discoveries$cross$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$cross$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Suivre les balises'
  @override
  String get name => 'Suivre les balises';

  /// fr: 'Les balises du sentier'
  @override
  String? get target => 'Les balises du sentier';

  /// fr: 'Tu sors du cercle des arbres. Au bout de l’allée attend une roulotte.'
  @override
  String get text => 'Tu sors du cercle des arbres. Au bout de l’allée attend une roulotte.';

  /// fr: 'L’itinéraire est brodé dans un manteau de la tente.'
  @override
  String? get hint => 'L’itinéraire est brodé dans un manteau de la tente.';
}

// Path: stories.dawn.discoveries.reflection
class Translations$stories$dawn$discoveries$reflection$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$reflection$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les masques dans la vitre'
  @override
  String get name => 'Les masques dans la vitre';

  /// fr: 'Dans la vitre de la roulotte, les masques apparaissent dans l’ordre Lune, Pluie, Soleil. Comme sous le chapiteau, le reflet inverse tout.'
  @override
  String get text => 'Dans la vitre de la roulotte, les masques apparaissent dans l’ordre Lune, Pluie, Soleil. Comme sous le chapiteau, le reflet inverse tout.';
}

// Path: stories.dawn.discoveries.wheel
class Translations$stories$dawn$discoveries$wheel$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$wheel$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Retourner les trois masques'
  @override
  String get name => 'Retourner les trois masques';

  /// fr: 'La roue aux masques'
  @override
  String? get target => 'La roue aux masques';

  /// fr: 'La petite porte s’ouvre sur un chemin vers la route. Sur les marches, la pièce de Michael tombe enfin, côté pile.'
  @override
  String get text => 'La petite porte s’ouvre sur un chemin vers la route. Sur les marches, la pièce de Michael tombe enfin, côté pile.';

  /// fr: 'Les masques de la vitre sont à l’envers.'
  @override
  String? get hint => 'Les masques de la vitre sont à l’envers.';
}

// Path: stories.dawn.discoveries.label
class Translations$stories$dawn$discoveries$label$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$label$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les appels de l’aube'
  @override
  String get name => 'Les appels de l’aube';

  /// fr: 'Une consigne est punaisée au mur : « Deux lignes rediffusent encore les essais enregistrés à minuit. Avant d’envoyer quelqu’un sur la route, demandez à votre correspondant ce qu’il voit par sa fenêtre. »'
  @override
  String get text =>
      'Une consigne est punaisée au mur : « Deux lignes rediffusent encore les essais enregistrés à minuit. Avant d’envoyer quelqu’un sur la route, demandez à votre correspondant ce qu’il voit par sa fenêtre. »';
}

// Path: stories.dawn.discoveries.radio
class Translations$stories$dawn$discoveries$radio$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$radio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Appeler le poste de garde'
  @override
  String get name => 'Appeler le poste de garde';

  /// fr: 'Le poste de secours'
  @override
  String? get target => 'Le poste de secours';

  /// fr: '« Je vois ta lumière entre les pins », dit l’opératrice. Tu lui parles des quatre au bord du lac. « J’envoie les secours. Tu vois les phares du car ? Le chauffeur va t’attendre. »'
  @override
  String get text =>
      '« Je vois ta lumière entre les pins », dit l’opératrice. Tu lui parles des quatre au bord du lac. « J’envoie les secours. Tu vois les phares du car ? Le chauffeur va t’attendre. »';

  /// fr: 'La consigne au mur dit comment reconnaître la ligne qui répond en direct.'
  @override
  String? get hint => 'La consigne au mur dit comment reconnaître la ligne qui répond en direct.';
}

// Path: stories.dawn.discoveries.exit
class Translations$stories$dawn$discoveries$exit$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$exit$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Décrocher le casque'
  @override
  String get name => 'Décrocher le casque';

  /// fr: 'Le casque'
  @override
  String? get target => 'Le casque';

  /// fr: 'Tu ôtes le casque. Dans le haut-parleur, la voix de Freddy supplie. « Reste. Raconte comment ça se termine. » Le dernier mot se dédouble. Sous la voix de Freddy, celle d’Adrian enfant.'
  @override
  String get text =>
      'Tu ôtes le casque. Dans le haut-parleur, la voix de Freddy supplie. « Reste. Raconte comment ça se termine. » Le dernier mot se dédouble. Sous la voix de Freddy, celle d’Adrian enfant.';

  /// fr: 'Trouve d’abord la ligne qui répond en direct.'
  @override
  String? get hint => 'Trouve d’abord la ligne qui répond en direct.';
}

// Path: stories.dawn.discoveries.driver
class Translations$stories$dawn$discoveries$driver$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$driver$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au chauffeur'
  @override
  String get name => 'Parler au chauffeur';

  /// fr: 'Le chauffeur garde le pied sur le frein et t’ouvre la porte.'
  @override
  String get text => 'Le chauffeur garde le pied sur le frein et t’ouvre la porte.';
}

// Path: stories.dawn.discoveries.bus
class Translations$stories$dawn$discoveries$bus$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$bus$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Monter dans le car'
  @override
  String get name => 'Monter dans le car';

  /// fr: 'La porte du car'
  @override
  String? get target => 'La porte du car';

  /// fr: 'La porte se referme derrière toi. Le car quitte Bluestock.'
  @override
  String get text => 'La porte se referme derrière toi. Le car quitte Bluestock.';

  /// fr: 'Le chauffeur attend à l’arrêt.'
  @override
  String? get hint => 'Le chauffeur attend à l’arrêt.';
}

// Path: stories.dawn.discoveries.prompter
class Translations$stories$dawn$discoveries$prompter$fr with DiscoveryText {
  Translations$stories$dawn$discoveries$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au souffleur'
  @override
  String get name => 'Parler au souffleur';

  /// fr: 'Au bord de la route, le petit homme en chapeau melon referme son carnet pour la première fois de la nuit. Il en arrache la dernière page et te la tend : six places dessinées autour d’un feu. Cinq portent un prénom. Sur la sixième, il a écrit « présent », et l’a souligné deux fois.'
  @override
  String get text =>
      'Au bord de la route, le petit homme en chapeau melon referme son carnet pour la première fois de la nuit. Il en arrache la dernière page et te la tend : six places dessinées autour d’un feu. Cinq portent un prénom. Sur la sixième, il a écrit « présent », et l’a souligné deux fois.';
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

  /// fr: 'La vigie m’a prévenu. Les secours sont en route. Monte, je te garde la place devant. Tu veux que je laisse la lumière allumée ?'
  @override
  String get greeting => 'La vigie m’a prévenu. Les secours sont en route. Monte, je te garde la place devant. Tu veux que je laisse la lumière allumée ?';
}

// Path: stories.dawn.witnesses.prompter
class Translations$stories$dawn$witnesses$prompter$fr with WitnessText {
  Translations$stories$dawn$witnesses$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le souffleur'
  @override
  String get name => 'Le souffleur';

  /// fr: 'Asseyez-vous devant. Le fond du car, c’est pour ceux qu’on oublie de compter.'
  @override
  String get aside => 'Asseyez-vous devant. Le fond du car, c’est pour ceux qu’on oublie de compter.';

  /// fr: 'C’est la dernière page. Je vous ai compté dans les cinq histoires, vous savez. Chaque fois, un de plus que prévu. Les autres ne savent pas compter jusqu’à six.'
  @override
  String get greeting => 'C’est la dernière page. Je vous ai compté dans les cinq histoires, vous savez. Chaque fois, un de plus que prévu. Les autres ne savent pas compter jusqu’à six.';
}

// Path: stories.dawn.puzzles.play
class Translations$stories$dawn$puzzles$play$fr with PuzzleText {
  Translations$stories$dawn$puzzles$play$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rétablis l’éclairage du salut. Chaque touche allume ou éteint sa lampe et celles d’à côté.'
  @override
  String get prompt => 'Rétablis l’éclairage du salut. Chaque touche allume ou éteint sa lampe et celles d’à côté.';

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

  /// fr: 'Passe par les deux arbres du manteau, dans l’ordre, et rejoins la sortie.'
  @override
  String get prompt => 'Passe par les deux arbres du manteau, dans l’ordre, et rejoins la sortie.';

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

  /// fr: 'Remets les masques dans leur ordre réel pour ouvrir la porte.'
  @override
  String get prompt => 'Remets les masques dans leur ordre réel pour ouvrir la porte.';

  @override
  List<String> get labels => [
    'Tourner les masques',
    'Échanger les deux premiers',
  ];
}

// Path: stories.dawn.puzzles.radio
class Translations$stories$dawn$puzzles$radio$fr with PuzzleText {
  Translations$stories$dawn$puzzles$radio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Deux des trois lignes rediffusent des essais de minuit. Interroge chaque poste, puis garde celui qui voit la route ce matin.'
  @override
  String get prompt => 'Deux des trois lignes rediffusent des essais de minuit. Interroge chaque poste, puis garde celui qui voit la route ce matin.';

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
    'Minuit pile. Essai du quai… Minuit pile. Essai du quai…',
    'Attends, j’ai des phares dans les yeux… Le car vient de prendre le virage sous ma fenêtre.',
    'Essai de nuit, studio deux… Essai de nuit, studio deux…',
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

  /// fr: 'Le panneau des balises penche vers la rivière. La pluie a lavé la craie des flèches.'
  @override
  String get description => 'Le panneau des balises penche vers la rivière. La pluie a lavé la craie des flèches.';
}

// Path: stories.forest.rooms.cabin
class Translations$stories$forest$rooms$cabin$fr with RoomText {
  Translations$stories$forest$rooms$cabin$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabane de garde'
  @override
  String get name => 'Cabane de garde';

  /// fr: 'Le poêle est froid. Un pull encore humide pend à un crochet, au-dessus du registre.'
  @override
  String get description => 'Le poêle est froid. Un pull encore humide pend à un crochet, au-dessus du registre.';
}

// Path: stories.forest.rooms.ford
class Translations$stories$forest$rooms$ford$fr with RoomText {
  Translations$stories$forest$rooms$ford$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Gué des aulnes'
  @override
  String get name => 'Gué des aulnes';

  /// fr: 'La passerelle pend, cassée, au-dessus de l’eau. Sous la surface, des pierres dessinent un passage.'
  @override
  String get description => 'La passerelle pend, cassée, au-dessus de l’eau. Sous la surface, des pierres dessinent un passage.';
}

// Path: stories.forest.rooms.grove
class Translations$stories$forest$rooms$grove$fr with RoomText {
  Translations$stories$forest$rooms$grove$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cercle des bouleaux'
  @override
  String get name => 'Cercle des bouleaux';

  /// fr: 'Les bouleaux portent des entailles à trois hauteurs. Au-dessus des branches, on aperçoit le toit de la vigie.'
  @override
  String get description => 'Les bouleaux portent des entailles à trois hauteurs. Au-dessus des branches, on aperçoit le toit de la vigie.';
}

// Path: stories.forest.rooms.lookout
class Translations$stories$forest$rooms$lookout$fr with RoomText {
  Translations$stories$forest$rooms$lookout$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Vigie des gardes'
  @override
  String get name => 'Vigie des gardes';

  /// fr: 'La lunette est braquée sur la clairière de l’if, en contrebas. Une échelle de corde y descend.'
  @override
  String get description => 'La lunette est braquée sur la clairière de l’if, en contrebas. Une échelle de corde y descend.';
}

// Path: stories.forest.rooms.hollowYew
class Translations$stories$forest$rooms$hollowYew$fr with RoomText {
  Translations$stories$forest$rooms$hollowYew$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'If creux'
  @override
  String get name => 'If creux';

  /// fr: 'Un if immense a poussé autour d’une cloche de garde. Tout autour, dans la clairière, se tient l’Ombre.'
  @override
  String get description => 'Un if immense a poussé autour d’une cloche de garde. Tout autour, dans la clairière, se tient l’Ombre.';
}

// Path: stories.forest.rooms.quay
class Translations$stories$forest$rooms$quay$fr with RoomText {
  Translations$stories$forest$rooms$quay$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Quai des hautes eaux · la crue'
  @override
  String get name => 'Quai des hautes eaux · la crue';

  /// fr: 'C’est la nuit de la crue. Une barque frotte contre le quai. La passeuse tient la corde d’une main, et de l’autre un petit gilet de sauvetage plié.'
  @override
  String get description => 'C’est la nuit de la crue. Une barque frotte contre le quai. La passeuse tient la corde d’une main, et de l’autre un petit gilet de sauvetage plié.';
}

// Path: stories.forest.rooms.windStation
class Translations$stories$forest$rooms$windStation$fr with RoomText {
  Translations$stories$forest$rooms$windStation$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Station des vents · la crue'
  @override
  String get name => 'Station des vents · la crue';

  /// fr: 'L’anémomètre tourne dans le vent de la crue. Contre le mur, la grande jauge de niveau que ta mère relevait chaque jour.'
  @override
  String get description => 'L’anémomètre tourne dans le vent de la crue. Contre le mur, la grande jauge de niveau que ta mère relevait chaque jour.';
}

// Path: stories.forest.rooms.nursery
class Translations$stories$forest$rooms$nursery$fr with RoomText {
  Translations$stories$forest$rooms$nursery$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Pépinière de la garde · la crue'
  @override
  String get name => 'Pépinière de la garde · la crue';

  /// fr: 'Sous les vitres, trois rangées de semis attendent leurs plaques. Au-dessus de chaque rangée, une girouette.'
  @override
  String get description => 'Sous les vitres, trois rangées de semis attendent leurs plaques. Au-dessus de chaque rangée, une girouette.';
}

// Path: stories.forest.rooms.refuge
class Translations$stories$forest$rooms$refuge$fr with RoomText {
  Translations$stories$forest$rooms$refuge$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Refuge des gardes · la crue'
  @override
  String get name => 'Refuge des gardes · la crue';

  /// fr: 'Le refuge où les gardes attendaient que l’eau baisse. Derrière une vitre, la dernière carte du bassin.'
  @override
  String get description => 'Le refuge où les gardes attendaient que l’eau baisse. Derrière une vitre, la dernière carte du bassin.';
}

// Path: stories.forest.discoveries.sign
class Translations$stories$forest$discoveries$sign$fr with DiscoveryText {
  Translations$stories$forest$discoveries$sign$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le panneau des balises'
  @override
  String get name => 'Le panneau des balises';

  /// fr: 'Sur le panneau, les balises que ta mère dessinait pour toi : A pour l’aulne au bord de l’eau, B pour le bouleau du milieu, C pour le cèdre de l’autre rive.'
  @override
  String get text => 'Sur le panneau, les balises que ta mère dessinait pour toi : A pour l’aulne au bord de l’eau, B pour le bouleau du milieu, C pour le cèdre de l’autre rive.';
}

// Path: stories.forest.discoveries.ribbon
class Translations$stories$forest$discoveries$ribbon$fr with DiscoveryText {
  Translations$stories$forest$discoveries$ribbon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le ruban de balise'
  @override
  String get name => 'Le ruban de balise';

  /// fr: 'Un ruban de balise rouge, cousu à la main. Enfant, tu le reconnaissais de très loin.'
  @override
  String get text => 'Un ruban de balise rouge, cousu à la main. Enfant, tu le reconnaissais de très loin.';
}

// Path: stories.forest.discoveries.boots
class Translations$stories$forest$discoveries$boots$fr with DiscoveryText {
  Translations$stories$forest$discoveries$boots$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La paire de chaussures'
  @override
  String get name => 'La paire de chaussures';

  /// fr: 'Les chaussures de ta mère, rangées l’une contre l’autre. Les semelles sont sèches, comme si personne ne les avait jamais portées.'
  @override
  String get text => 'Les chaussures de ta mère, rangées l’une contre l’autre. Les semelles sont sèches, comme si personne ne les avait jamais portées.';
}

// Path: stories.forest.discoveries.clapper
class Translations$stories$forest$discoveries$clapper$fr with DiscoveryText {
  Translations$stories$forest$discoveries$clapper$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le battant sur la souche'
  @override
  String get name => 'Le battant sur la souche';

  /// fr: 'Sur la souche, un battant de cloche en laiton. Ta mère l’enlevait pour marcher sans bruit, et ne le remettait que pour appeler.'
  @override
  String get text => 'Sur la souche, un battant de cloche en laiton. Ta mère l’enlevait pour marcher sans bruit, et ne le remettait que pour appeler.';
}

// Path: stories.forest.discoveries.fish
class Translations$stories$forest$discoveries$fish$fr with DiscoveryText {
  Translations$stories$forest$discoveries$fish$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le poisson du bouleau'
  @override
  String get name => 'Le poisson du bouleau';

  /// fr: 'À hauteur d’enfant, quelqu’un a gravé un poisson dans l’écorce. Dessous, des bâtons groupés par cinq. Le dernier trait est seul, plus profond que les autres. Les copeaux sont encore frais.'
  @override
  String get text =>
      'À hauteur d’enfant, quelqu’un a gravé un poisson dans l’écorce. Dessous, des bâtons groupés par cinq. Le dernier trait est seul, plus profond que les autres. Les copeaux sont encore frais.';
}

// Path: stories.forest.discoveries.compass
class Translations$stories$forest$discoveries$compass$fr with DiscoveryText {
  Translations$stories$forest$discoveries$compass$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le boîtier fendu'
  @override
  String get name => 'Le boîtier fendu';

  /// fr: 'Une boussole au boîtier fendu. Elle marche encore, mais le couvercle s’ouvre dès que tu la retournes.'
  @override
  String get text => 'Une boussole au boîtier fendu. Elle marche encore, mais le couvercle s’ouvre dès que tu la retournes.';
}

// Path: stories.forest.discoveries.ledger
class Translations$stories$forest$discoveries$ledger$fr with DiscoveryText {
  Translations$stories$forest$discoveries$ledger$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le registre des crues'
  @override
  String get name => 'Le registre des crues';

  /// fr: 'Le registre des crues, de la main de ta mère : « Passerelle noyée : passer par les pierres. D’abord l’aulne, puis le cèdre. Ne jamais toucher le bouleau de l’îlot. »'
  @override
  String get text => 'Le registre des crues, de la main de ta mère : « Passerelle noyée : passer par les pierres. D’abord l’aulne, puis le cèdre. Ne jamais toucher le bouleau de l’îlot. »';
}

// Path: stories.forest.discoveries.drawer
class Translations$stories$forest$discoveries$drawer$fr with DiscoveryText {
  Translations$stories$forest$discoveries$drawer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le plan sous verre'
  @override
  String get name => 'Le plan sous verre';

  /// fr: 'Le ruban tient la boussole fermée. Tu t’en sers pour orienter le plan sous verre vers le nord, et le chemin du gué apparaît.'
  @override
  String get text => 'Le ruban tient la boussole fermée. Tu t’en sers pour orienter le plan sous verre vers le nord, et le chemin du gué apparaît.';

  /// fr: 'Le plan tourne sous le verre. Une flèche indique le nord sur la feuille, mais le cadre ne porte aucun repère.'
  @override
  String? get hint => 'Le plan tourne sous le verre. Une flèche indique le nord sur la feuille, mais le cadre ne porte aucun repère.';
}

// Path: stories.forest.discoveries.keepsake
class Translations$stories$forest$discoveries$keepsake$fr with DiscoveryText {
  Translations$stories$forest$discoveries$keepsake$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La poche du pull'
  @override
  String get name => 'La poche du pull';

  /// fr: 'Dans la poche du pull, un plan colorié intitulé « le chemin long ». Ta mère l’avait dessiné pour que tu ne comptes pas les jours où elle partait.'
  @override
  String get text => 'Dans la poche du pull, un plan colorié intitulé « le chemin long ». Ta mère l’avait dessiné pour que tu ne comptes pas les jours où elle partait.';
}

// Path: stories.forest.discoveries.cross
class Translations$stories$forest$discoveries$cross$fr with DiscoveryText {
  Translations$stories$forest$discoveries$cross$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Traverser les pierres'
  @override
  String get name => 'Traverser les pierres';

  /// fr: 'Les pierres du gué'
  @override
  String? get target => 'Les pierres du gué';

  /// fr: 'Tu passes de pierre en pierre jusqu’à la rive. Derrière toi, sur l’îlot, l’Ombre agite un bras qui ressemble à celui de ta mère.'
  @override
  String get text => 'Tu passes de pierre en pierre jusqu’à la rive. Derrière toi, sur l’îlot, l’Ombre agite un bras qui ressemble à celui de ta mère.';

  /// fr: 'Le registre nomme les arbres à suivre, le panneau du départ leurs initiales.'
  @override
  String? get hint => 'Le registre nomme les arbres à suivre, le panneau du départ leurs initiales.';
}

// Path: stories.forest.discoveries.whistle
class Translations$stories$forest$discoveries$whistle$fr with DiscoveryText {
  Translations$stories$forest$discoveries$whistle$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le sifflet de la garde'
  @override
  String get name => 'Le sifflet de la garde';

  /// fr: 'Le sifflet de ta mère, tombé entre deux pierres. Quand tu souffles dedans, le son revient de l’autre rive avant que tu aies fini.'
  @override
  String get text => 'Le sifflet de ta mère, tombé entre deux pierres. Quand tu souffles dedans, le son revient de l’autre rive avant que tu aies fini.';
}

// Path: stories.forest.discoveries.bark
class Translations$stories$forest$discoveries$bark$fr with DiscoveryText {
  Translations$stories$forest$discoveries$bark$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Lire les entailles'
  @override
  String get name => 'Lire les entailles';

  /// fr: 'Les entailles du bouleau'
  @override
  String? get target => 'Les entailles du bouleau';

  /// fr: 'Enfant, c’est toi qui faisais l’entaille la plus basse. Sur le premier arbre, elle est tournée vers l’est, sur le deuxième vers le nord, sur le troisième vers l’ouest. Les entailles du haut, elles, sont récentes.'
  @override
  String get text =>
      'Enfant, c’est toi qui faisais l’entaille la plus basse. Sur le premier arbre, elle est tournée vers l’est, sur le deuxième vers le nord, sur le troisième vers l’ouest. Les entailles du haut, elles, sont récentes.';
}

// Path: stories.forest.discoveries.call
class Translations$stories$forest$discoveries$call$fr with DiscoveryText {
  Translations$stories$forest$discoveries$call$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Répondre au bois'
  @override
  String get name => 'Répondre au bois';

  /// fr: 'La souche'
  @override
  String? get target => 'La souche';

  /// fr: 'Ton sifflet couvre la fausse voix. Un vol de geais s’élève au-dessus de la vigie.'
  @override
  String get text => 'Ton sifflet couvre la fausse voix. Un vol de geais s’élève au-dessus de la vigie.';

  /// fr: 'La voix imite ta mère. Il faudrait un son plus fort que le sien.'
  @override
  String? get hint => 'La voix imite ta mère. Il faudrait un son plus fort que le sien.';
}

// Path: stories.forest.discoveries.bearings
class Translations$stories$forest$discoveries$bearings$fr with DiscoveryText {
  Translations$stories$forest$discoveries$bearings$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Orienter les jalons'
  @override
  String get name => 'Orienter les jalons';

  /// fr: 'Les jalons'
  @override
  String? get target => 'Les jalons';

  /// fr: 'Les trois jalons s’alignent sur tes entailles d’enfant et désignent l’échelle de la vigie, dans les branches.'
  @override
  String get text => 'Les trois jalons s’alignent sur tes entailles d’enfant et désignent l’échelle de la vigie, dans les branches.';

  /// fr: 'Fie-toi aux entailles du bas, celles que tu faisais enfant.'
  @override
  String? get hint => 'Fie-toi aux entailles du bas, celles que tu faisais enfant.';
}

// Path: stories.forest.discoveries.threshold
class Translations$stories$forest$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$forest$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La cloche du bac'
  @override
  String get name => 'La cloche du bac';

  /// fr: 'Au loin, la cloche du bac répond à ton sifflet. Tu suis le son : c’est la nuit de la crue.'
  @override
  String get text => 'Au loin, la cloche du bac répond à ton sifflet. Tu suis le son : c’est la nuit de la crue.';

  /// fr: 'La fausse voix couvre tout. Fais-la taire d’abord.'
  @override
  String? get hint => 'La fausse voix couvre tout. Fais-la taire d’abord.';
}

// Path: stories.forest.discoveries.scope
class Translations$stories$forest$discoveries$scope$fr with DiscoveryText {
  Translations$stories$forest$discoveries$scope$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lunette'
  @override
  String get name => 'La lunette';

  /// fr: 'Dans la lunette, l’Ombre se tient au pied du bouleau, au milieu de la clairière. Pour revenir, il faut passer par le cèdre, puis par l’aulne, en laissant le bouleau à l’écart.'
  @override
  String get text => 'Dans la lunette, l’Ombre se tient au pied du bouleau, au milieu de la clairière. Pour revenir, il faut passer par le cèdre, puis par l’aulne, en laissant le bouleau à l’écart.';
}

// Path: stories.forest.discoveries.tally
class Translations$stories$forest$discoveries$tally$fr with DiscoveryText {
  Translations$stories$forest$discoveries$tally$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les coches du chambranle'
  @override
  String get name => 'Les coches du chambranle';

  /// fr: 'Sur le chambranle, des tailles d’enfant. Deux s’arrêtent le même jour : la tienne, et celle d’un garçon nommé Adrian, plus petit d’une main. L’écriture de ta mère tremble sur son prénom.'
  @override
  String get text =>
      'Sur le chambranle, des tailles d’enfant. Deux s’arrêtent le même jour : la tienne, et celle d’un garçon nommé Adrian, plus petit d’une main. L’écriture de ta mère tremble sur son prénom.';
}

// Path: stories.forest.discoveries.final
class Translations$stories$forest$discoveries$final$fr with DiscoveryText {
  Translations$stories$forest$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rejoindre la voix'
  @override
  String get name => 'Rejoindre la voix';

  /// fr: 'Tu contournes le bouleau. De l’autre côté du sentier, la cloche de ta mère se balance encore. L’Ombre rebrousse chemin.'
  @override
  String get text => 'Tu contournes le bouleau. De l’autre côté du sentier, la cloche de ta mère se balance encore. L’Ombre rebrousse chemin.';

  /// fr: 'Suis le chemin vu dans la lunette. La boussole t’aidera à t’y tenir.'
  @override
  String? get hint => 'Suis le chemin vu dans la lunette. La boussole t’aidera à t’y tenir.';
}

// Path: stories.forest.discoveries.lure
class Translations$stories$forest$discoveries$lure$fr with DiscoveryText {
  Translations$stories$forest$discoveries$lure$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Faire sonner la cloche'
  @override
  String get name => 'Faire sonner la cloche';

  /// fr: 'La cloche de l’if'
  @override
  String? get target => 'La cloche de l’if';

  /// fr: 'Tu remets le battant dans la cloche de l’if et tires sur la lanière. Le son part vers la rivière. L’Ombre tourne la tête vers l’eau, comme la nuit de la crue, et s’éloigne du chemin.'
  @override
  String get text =>
      'Tu remets le battant dans la cloche de l’if et tires sur la lanière. Le son part vers la rivière. L’Ombre tourne la tête vers l’eau, comme la nuit de la crue, et s’éloigne du chemin.';

  /// fr: 'La cloche bouge sans un son. À l’intérieur, il reste un anneau de fer poli par le frottement.'
  @override
  String? get hint => 'La cloche bouge sans un son. À l’intérieur, il reste un anneau de fer poli par le frottement.';
}

// Path: stories.forest.discoveries.ferry
class Translations$stories$forest$discoveries$ferry$fr with DiscoveryText {
  Translations$stories$forest$discoveries$ferry$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Interroger la passeuse'
  @override
  String get name => 'Interroger la passeuse';

  /// fr: 'La passeuse a ramené deux enfants. L’Ombre était montée dans sa barque : depuis la berge, ta mère l’a attirée en sonnant sa cloche.'
  @override
  String get text => 'La passeuse a ramené deux enfants. L’Ombre était montée dans sa barque : depuis la berge, ta mère l’a attirée en sonnant sa cloche.';
}

// Path: stories.forest.discoveries.passenger
class Translations$stories$forest$discoveries$passenger$fr with DiscoveryText {
  Translations$stories$forest$discoveries$passenger$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le second enfant'
  @override
  String get name => 'Le second enfant';

  /// fr: '« Adrian. » La passeuse répète le prénom, puis dégage la corde qui retient la jauge. « Je l’ai laissé sur le quai. Je croyais que quelqu’un viendrait le chercher. »'
  @override
  String get text => '« Adrian. » La passeuse répète le prénom, puis dégage la corde qui retient la jauge. « Je l’ai laissé sur le quai. Je croyais que quelqu’un viendrait le chercher. »';

  /// fr: 'La passeuse cherche le nom du second enfant. À la vigie, ta mère notait vos tailles.'
  @override
  String? get hint => 'La passeuse cherche le nom du second enfant. À la vigie, ta mère notait vos tailles.';
}

// Path: stories.forest.discoveries.depth
class Translations$stories$forest$discoveries$depth$fr with DiscoveryText {
  Translations$stories$forest$discoveries$depth$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les repères de niveau'
  @override
  String get name => 'Les repères de niveau';

  /// fr: 'Sur un poteau du quai, ta mère a peint la cote de la nuit : un trait à hauteur de poitrine d’enfant.'
  @override
  String get text => 'Sur un poteau du quai, ta mère a peint la cote de la nuit : un trait à hauteur de poitrine d’enfant.';
}

// Path: stories.forest.discoveries.vest
class Translations$stories$forest$discoveries$vest$fr with DiscoveryText {
  Translations$stories$forest$discoveries$vest$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le gilet du poteau'
  @override
  String get name => 'Le gilet du poteau';

  /// fr: 'Un petit gilet de sauvetage jaune sèche sur un poteau d’amarrage. Dans le col, un prénom a été écrit au feutre, puis effacé à l’eau de Javel. On ne lit plus que la fin : « …rian ».'
  @override
  String get text =>
      'Un petit gilet de sauvetage jaune sèche sur un poteau d’amarrage. Dans le col, un prénom a été écrit au feutre, puis effacé à l’eau de Javel. On ne lit plus que la fin : « …rian ».';
}

// Path: stories.forest.discoveries.level
class Translations$stories$forest$discoveries$level$fr with DiscoveryText {
  Translations$stories$forest$discoveries$level$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Reconstituer la cote'
  @override
  String get name => 'Reconstituer la cote';

  /// fr: 'La jauge'
  @override
  String? get target => 'La jauge';

  /// fr: 'Tu montes la jauge jusqu’à la cote peinte sur le quai. Dans sa rainure, un vieux flotteur se libère. Sur le bois, trois couleurs de balise ont survécu à l’eau.'
  @override
  String get text => 'Tu montes la jauge jusqu’à la cote peinte sur le quai. Dans sa rainure, un vieux flotteur se libère. Sur le bois, trois couleurs de balise ont survécu à l’eau.';

  /// fr: 'La jauge attend la cote de la nuit. Elle est peinte quelque part sur le quai.'
  @override
  String? get hint => 'La jauge attend la cote de la nuit. Elle est peinte quelque part sur le quai.';
}

// Path: stories.forest.discoveries.wind
class Translations$stories$forest$discoveries$wind$fr with DiscoveryText {
  Translations$stories$forest$discoveries$wind$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le carnet des vents'
  @override
  String get name => 'Le carnet des vents';

  /// fr: 'Le carnet de ta mère : chaque girouette de la pépinière doit regarder le vent préféré de son arbre. Le bouleau aime le nord, l’aulne l’ouest, le cèdre l’est.'
  @override
  String get text => 'Le carnet de ta mère : chaque girouette de la pépinière doit regarder le vent préféré de son arbre. Le bouleau aime le nord, l’aulne l’ouest, le cèdre l’est.';
}

// Path: stories.forest.discoveries.seed
class Translations$stories$forest$discoveries$seed$fr with DiscoveryText {
  Translations$stories$forest$discoveries$seed$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les plaques de semis'
  @override
  String get name => 'Les plaques de semis';

  /// fr: 'Les plaques des trois rangées de semis : aulne, bouleau, cèdre.'
  @override
  String get text => 'Les plaques des trois rangées de semis : aulne, bouleau, cèdre.';
}

// Path: stories.forest.discoveries.seedling
class Translations$stories$forest$discoveries$seedling$fr with DiscoveryText {
  Translations$stories$forest$discoveries$seedling$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La silhouette en pousses'
  @override
  String get name => 'La silhouette en pousses';

  /// fr: 'Quelqu’un a repiqué des pousses en forme d’enfant, les bras le long du corps. À la place du cœur, un fil rouge noué à un tuteur. La terre a été tassée par de petites mains.'
  @override
  String get text => 'Quelqu’un a repiqué des pousses en forme d’enfant, les bras le long du corps. À la place du cœur, un fil rouge noué à un tuteur. La terre a été tassée par de petites mains.';
}

// Path: stories.forest.discoveries.plant
class Translations$stories$forest$discoveries$plant$fr with DiscoveryText {
  Translations$stories$forest$discoveries$plant$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Replacer les girouettes'
  @override
  String get name => 'Replacer les girouettes';

  /// fr: 'Les girouettes'
  @override
  String? get target => 'Les girouettes';

  /// fr: 'Tu tournes chaque girouette vers le vent de son arbre. Derrière la pépinière, une allée restée hors de l’eau mène au refuge.'
  @override
  String get text => 'Tu tournes chaque girouette vers le vent de son arbre. Derrière la pépinière, une allée restée hors de l’eau mène au refuge.';

  /// fr: 'Le carnet de la station des vents dit vers où tourner chaque girouette.'
  @override
  String? get hint => 'Le carnet de la station des vents dit vers où tourner chaque girouette.';
}

// Path: stories.forest.discoveries.restore
class Translations$stories$forest$discoveries$restore$fr with DiscoveryText {
  Translations$stories$forest$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Poser le flotteur contre la vitre'
  @override
  String get name => 'Poser le flotteur contre la vitre';

  /// fr: 'La carte sous la vitre fendue'
  @override
  String? get target => 'La carte sous la vitre fendue';

  /// fr: 'Tu poses le flotteur sur la ligne d’eau de la carte. À cette hauteur, la vague gravée dans le bois prolonge un trait de crayon : ta mère a contourné le bassin par l’if creux. Au bout du trait, elle a dessiné sa petite cloche.'
  @override
  String get text =>
      'Tu poses le flotteur sur la ligne d’eau de la carte. À cette hauteur, la vague gravée dans le bois prolonge un trait de crayon : ta mère a contourné le bassin par l’if creux. Au bout du trait, elle a dessiné sa petite cloche.';

  /// fr: 'Le flotteur de la station des vents porte la même vague que la carte.'
  @override
  String? get hint => 'Le flotteur de la station des vents porte la même vague que la carte.';
}

// Path: stories.forest.discoveries.heights
class Translations$stories$forest$discoveries$heights$fr with DiscoveryText {
  Translations$stories$forest$discoveries$heights$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les tailles sur la porte'
  @override
  String get name => 'Les tailles sur la porte';

  /// fr: 'Quand tu as enfin dépassé le premier trait de la porte, ta mère a dessiné au-dessus une vague minuscule. « On grandit aussi quand on ne regarde pas. »'
  @override
  String get text => 'Quand tu as enfin dépassé le premier trait de la porte, ta mère a dessiné au-dessus une vague minuscule. « On grandit aussi quand on ne regarde pas. »';
}

// Path: stories.forest.discoveries.strap
class Translations$stories$forest$discoveries$strap$fr with DiscoveryText {
  Translations$stories$forest$discoveries$strap$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lanière au clou'
  @override
  String get name => 'La lanière au clou';

  /// fr: 'Une lanière de cuir pend à un clou, nouée en boucle. Elle a la largeur d’un battant de cloche. Le cuir est usé là où une main tirait.'
  @override
  String get text => 'Une lanière de cuir pend à un clou, nouée en boucle. Elle a la largeur d’un battant de cloche. Le cuir est usé là où une main tirait.';
}

// Path: stories.forest.discoveries.prompter
class Translations$stories$forest$discoveries$prompter$fr with DiscoveryText {
  Translations$stories$forest$discoveries$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au souffleur'
  @override
  String get name => 'Parler au souffleur';

  /// fr: 'Au bord du gué, un petit homme en chapeau melon a les pieds dans l’eau et les souliers secs. Il se dit garde-pêche, mais il n’a ni canne ni filet, seulement un carnet. Sur la page, il a dessiné un poisson et des bâtons : quatre, puis un cinquième plus fin. En te voyant, il en trace un sixième.'
  @override
  String get text =>
      'Au bord du gué, un petit homme en chapeau melon a les pieds dans l’eau et les souliers secs. Il se dit garde-pêche, mais il n’a ni canne ni filet, seulement un carnet. Sur la page, il a dessiné un poisson et des bâtons : quatre, puis un cinquième plus fin. En te voyant, il en trace un sixième.';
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

  /// fr: 'Jason… Si tu veux me retrouver, rapporte-moi ma cloche.'
  @override
  String get greeting => 'Jason… Si tu veux me retrouver, rapporte-moi ma cloche.';
}

// Path: stories.forest.witnesses.ferry
class Translations$stories$forest$witnesses$ferry$fr with WitnessText {
  Translations$stories$forest$witnesses$ferry$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La passeuse'
  @override
  String get name => 'La passeuse';

  /// fr: 'Ta mère vous mesurait à la vigie, tous les deux. Elle disait qu’un jour vous seriez trop grands pour passer sous la porte.'
  @override
  String get aside => 'Ta mère vous mesurait à la vigie, tous les deux. Elle disait qu’un jour vous seriez trop grands pour passer sous la porte.';

  /// fr: 'J’ai ramené les deux petits dans ma barque. Cette chose était montée avec eux. Ta mère a sonné sa cloche depuis la berge pour l’attirer loin de nous.'
  @override
  String get greeting => 'J’ai ramené les deux petits dans ma barque. Cette chose était montée avec eux. Ta mère a sonné sa cloche depuis la berge pour l’attirer loin de nous.';
}

// Path: stories.forest.witnesses.prompter
class Translations$stories$forest$witnesses$prompter$fr with WitnessText {
  Translations$stories$forest$witnesses$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le souffleur'
  @override
  String get name => 'Le souffleur';

  /// fr: 'Rien ne mord, ce soir. À part l’histoire.'
  @override
  String get aside => 'Rien ne mord, ce soir. À part l’histoire.';

  /// fr: 'Garde-pêche. Si, si, regardez le chapeau. Jason raconte toujours ce passage trop vite, alors je reste au gué pour ralentir les gens. Vous comptez traverser ? Moi, je compte tout court.'
  @override
  String get greeting =>
      'Garde-pêche. Si, si, regardez le chapeau. Jason raconte toujours ce passage trop vite, alors je reste au gué pour ralentir les gens. Vous comptez traverser ? Moi, je compte tout court.';
}

// Path: stories.forest.puzzles.cross
class Translations$stories$forest$puzzles$cross$fr with PuzzleText {
  Translations$stories$forest$puzzles$cross$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Traverse en passant par les deux arbres du registre, dans l’ordre. Ne passe pas par le troisième.'
  @override
  String get prompt => 'Traverse en passant par les deux arbres du registre, dans l’ordre. Ne passe pas par le troisième.';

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

  /// fr: 'Tourne chaque jalon vers l’entaille que tu faisais enfant sur son arbre. Une corde les relie : quand tu en tournes un d’un quart, ses voisins reculent d’un quart.'
  @override
  String get prompt => 'Tourne chaque jalon vers l’entaille que tu faisais enfant sur son arbre. Une corde les relie : quand tu en tournes un d’un quart, ses voisins reculent d’un quart.';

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

  /// fr: 'Rentre par le chemin vu dans la lunette, sans passer par l’arbre de l’Ombre.'
  @override
  String get prompt => 'Rentre par le chemin vu dans la lunette, sans passer par l’arbre de l’Ombre.';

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

  /// fr: 'La passeuse a fait la traversée pendant la crue. Qui a éloigné l’Ombre des enfants ?'
  @override
  String get prompt => 'La passeuse a fait la traversée pendant la crue. Qui a éloigné l’Ombre des enfants ?';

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
    '« Personne. Je l’ai aidé à descendre. Même en bottes, il était plus petit que toi d’une main. »',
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

  /// fr: 'La pluie efface peu à peu la silhouette tracée à la craie, là où Rose est tombée. Deux policiers attendent sous le réverbère, devant le 17, l’immeuble de Rose.'
  @override
  String get description => 'La pluie efface peu à peu la silhouette tracée à la craie, là où Rose est tombée. Deux policiers attendent sous le réverbère, devant le 17, l’immeuble de Rose.';
}

// Path: stories.noir.rooms.office
class Translations$stories$noir$rooms$office$fr with RoomText {
  Translations$stories$noir$rooms$office$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Bureau du détective'
  @override
  String get name => 'Bureau du détective';

  /// fr: 'L’eau de ton chapeau goutte sur le sous-main. Par la fenêtre, on entend grincer les roues du tram.'
  @override
  String get description => 'L’eau de ton chapeau goutte sur le sous-main. Par la fenêtre, on entend grincer les roues du tram.';
}

// Path: stories.noir.rooms.kitchen
class Translations$stories$noir$rooms$kitchen$fr with RoomText {
  Translations$stories$noir$rooms$kitchen$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cuisine de Rose'
  @override
  String get name => 'Cuisine de Rose';

  /// fr: 'Le couvert est mis pour deux. Une tartine a brûlé d’un seul côté. Une porte mène à la chambre.'
  @override
  String get description => 'Le couvert est mis pour deux. Une tartine a brûlé d’un seul côté. Une porte mène à la chambre.';
}

// Path: stories.noir.rooms.bedroom
class Translations$stories$noir$rooms$bedroom$fr with RoomText {
  Translations$stories$noir$rooms$bedroom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Chambre de Rose'
  @override
  String get name => 'Chambre de Rose';

  /// fr: 'Des épreuves sèchent sur un fil. Au fond, une porte de service donne sur le palier de l’immeuble.'
  @override
  String get description => 'Des épreuves sèchent sur un fil. Au fond, une porte de service donne sur le palier de l’immeuble.';
}

// Path: stories.noir.rooms.landing
class Translations$stories$noir$rooms$landing$fr with RoomText {
  Translations$stories$noir$rooms$landing$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Palier du 17'
  @override
  String get name => 'Palier du 17';

  /// fr: 'En face de la porte de service de Rose, celle de son voisin. Un éclair blanchit les marches, et les plombs sautent.'
  @override
  String get description => 'En face de la porte de service de Rose, celle de son voisin. Un éclair blanchit les marches, et les plombs sautent.';
}

// Path: stories.noir.rooms.bathroom
class Translations$stories$noir$rooms$bathroom$fr with RoomText {
  Translations$stories$noir$rooms$bathroom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Salle d’eau du voisin'
  @override
  String get name => 'Salle d’eau du voisin';

  /// fr: 'Le robinet goutte dans la baignoire. Au-dessus, un uniforme de police sèche sur un cintre.'
  @override
  String get description => 'Le robinet goutte dans la baignoire. Au-dessus, un uniforme de police sèche sur un cintre.';
}

// Path: stories.noir.rooms.depot
class Translations$stories$noir$rooms$depot$fr with RoomText {
  Translations$stories$noir$rooms$depot$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Dépôt · la veille'
  @override
  String get name => 'Dépôt · la veille';

  /// fr: 'C’est la veille du meurtre, et il fait encore jour. Le dernier tram attend sur ses cales. Au fond du dépôt, Rose a installé son atelier et sa chambre noire. Elle est bien vivante et note des horaires dans un carnet.'
  @override
  String get description =>
      'C’est la veille du meurtre, et il fait encore jour. Le dernier tram attend sur ses cales. Au fond du dépôt, Rose a installé son atelier et sa chambre noire. Elle est bien vivante et note des horaires dans un carnet.';
}

// Path: stories.noir.rooms.darkroom
class Translations$stories$noir$rooms$darkroom$fr with RoomText {
  Translations$stories$noir$rooms$darkroom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Chambre noire · la veille'
  @override
  String get name => 'Chambre noire · la veille';

  /// fr: 'Les bacs ont des repères en relief, pour travailler dans le noir. Une épreuve à moitié développée flotte dans le dernier bain.'
  @override
  String get description => 'Les bacs ont des repères en relief, pour travailler dans le noir. Une épreuve à moitié développée flotte dans le dernier bain.';
}

// Path: stories.noir.rooms.junction
class Translations$stories$noir$rooms$junction$fr with RoomText {
  Translations$stories$noir$rooms$junction$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Aiguillage · la veille'
  @override
  String get name => 'Aiguillage · la veille';

  /// fr: 'Le dernier tram attend le signal, en travers du passage qui mène à l’atelier de Rose. Chaque levier fait sonner une petite cloche.'
  @override
  String get description => 'Le dernier tram attend le signal, en travers du passage qui mène à l’atelier de Rose. Chaque levier fait sonner une petite cloche.';
}

// Path: stories.noir.rooms.studio
class Translations$stories$noir$rooms$studio$fr with RoomText {
  Translations$stories$noir$rooms$studio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Atelier de Rose · la veille'
  @override
  String get name => 'Atelier de Rose · la veille';

  /// fr: 'Tu te tiens derrière la grande chambre photographique, à la place de Rose. Devant l’objectif, un fond peint et une chaise d’enfant.'
  @override
  String get description => 'Tu te tiens derrière la grande chambre photographique, à la place de Rose. Devant l’objectif, un fond peint et une chaise d’enfant.';
}

// Path: stories.noir.discoveries.blanc
class Translations$stories$noir$discoveries$blanc$fr with DiscoveryText {
  Translations$stories$noir$discoveries$blanc$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler à Blanc'
  @override
  String get name => 'Parler à Blanc';

  /// fr: 'Pendant qu’il te parle, Blanc glisse un petit portrait dans sa poche. Il croit que tu n’as rien vu.'
  @override
  String get text => 'Pendant qu’il te parle, Blanc glisse un petit portrait dans sa poche. Il croit que tu n’as rien vu.';
}

// Path: stories.noir.discoveries.lieutenant
class Translations$stories$noir$discoveries$lieutenant$fr with DiscoveryText {
  Translations$stories$noir$discoveries$lieutenant$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au lieutenant'
  @override
  String get name => 'Parler au lieutenant';

  /// fr: 'Avant de tomber en panne, la radio du lieutenant a capté un message du conducteur du tram : « J’ai déraillé à l’arrêt où descend la photographe. » Pour envoyer une équipe, le central doit savoir de quel arrêt il s’agit.'
  @override
  String get text =>
      'Avant de tomber en panne, la radio du lieutenant a capté un message du conducteur du tram : « J’ai déraillé à l’arrêt où descend la photographe. » Pour envoyer une équipe, le central doit savoir de quel arrêt il s’agit.';
}

// Path: stories.noir.discoveries.ticket
class Translations$stories$noir$discoveries$ticket$fr with DiscoveryText {
  Translations$stories$noir$discoveries$ticket$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le billet mouillé'
  @override
  String get name => 'Le billet mouillé';

  /// fr: 'Le carton porte trois poinçons : un orme, un pont, une cloche. Au dos, de l’écriture de Rose : « Je descends au dernier arrêt avant le dépôt. »'
  @override
  String get text => 'Le carton porte trois poinçons : un orme, un pont, une cloche. Au dos, de l’écriture de Rose : « Je descends au dernier arrêt avant le dépôt. »';
}

// Path: stories.noir.discoveries.show
class Translations$stories$noir$discoveries$show$fr with DiscoveryText {
  Translations$stories$noir$discoveries$show$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Présenter la preuve'
  @override
  String get name => 'Présenter la preuve';

  /// fr: 'Sur le dernier cliché, l’homme face à Rose porte un insigne à la pointe cassée. Le même que celui de Blanc. Blanc pâlit. « J’ai tué Rose pour faire disparaître ce tirage. Et vous, vous en faites un autre. » Au bord de son parapluie, une goutte reste suspendue en l’air. Au bout de la ruelle, la lampe du poste de police brille sous le septième porche.'
  @override
  String get text =>
      'Sur le dernier cliché, l’homme face à Rose porte un insigne à la pointe cassée. Le même que celui de Blanc. Blanc pâlit. « J’ai tué Rose pour faire disparaître ce tirage. Et vous, vous en faites un autre. » Au bord de son parapluie, une goutte reste suspendue en l’air.\n\nAu bout de la ruelle, la lampe du poste de police brille sous le septième porche.';

  /// fr: 'Il te faut l’insigne de Blanc et l’ordre réel des trois négatifs.'
  @override
  String? get hint => 'Il te faut l’insigne de Blanc et l’ordre réel des trois négatifs.';
}

// Path: stories.noir.discoveries.alibi
class Translations$stories$noir$discoveries$alibi$fr with DiscoveryText {
  Translations$stories$noir$discoveries$alibi$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Confronter la version de Blanc'
  @override
  String get name => 'Confronter la version de Blanc';

  /// fr: '« Au coup de sifflet, Rose était encore debout, Blanc. » Sa main cherche l’insigne à sa poitrine. « Des insignes comme le mien, il y en a vingt au poste. »'
  @override
  String get text => '« Au coup de sifflet, Rose était encore debout, Blanc. » Sa main cherche l’insigne à sa poitrine. « Des insignes comme le mien, il y en a vingt au poste. »';

  /// fr: 'Avant de contredire Blanc, lis l’heure sur les trois négatifs du palier.'
  @override
  String? get hint => 'Avant de contredire Blanc, lis l’heure sur les trois négatifs du palier.';
}

// Path: stories.noir.discoveries.map
class Translations$stories$noir$discoveries$map$fr with DiscoveryText {
  Translations$stories$noir$discoveries$map$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Consulter le plan'
  @override
  String get name => 'Consulter le plan';

  /// fr: 'Le plan du tram'
  @override
  String? get target => 'Le plan du tram';

  /// fr: 'Sur le plan, la ligne passe par les Ormes, le Pont, les Cloches, puis le Dépôt. Le théâtre est à l’arrêt du Pont, la halle à celui des Cloches.'
  @override
  String get text => 'Sur le plan, la ligne passe par les Ormes, le Pont, les Cloches, puis le Dépôt. Le théâtre est à l’arrêt du Pont, la halle à celui des Cloches.';
}

// Path: stories.noir.discoveries.phone
class Translations$stories$noir$discoveries$phone$fr with DiscoveryText {
  Translations$stories$noir$discoveries$phone$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Appeler le central'
  @override
  String get name => 'Appeler le central';

  /// fr: 'Le téléphone'
  @override
  String? get target => 'Le téléphone';

  /// fr: '« Halle des Cloches, bien reçu. » Par la fenêtre, tu vois le lieutenant partir vers la ligne. Il t’a laissé la porte du 17 ouverte.'
  @override
  String get text => '« Halle des Cloches, bien reçu. » Par la fenêtre, tu vois le lieutenant partir vers la ligne. Il t’a laissé la porte du 17 ouverte.';

  /// fr: 'Au dos du billet, Rose a noté où elle descendait. Le plan du tram est au mur du bureau.'
  @override
  String? get hint => 'Au dos du billet, Rose a noté où elle descendait. Le plan du tram est au mur du bureau.';
}

// Path: stories.noir.discoveries.torch
class Translations$stories$noir$discoveries$torch$fr with DiscoveryText {
  Translations$stories$noir$discoveries$torch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La torche vide'
  @override
  String get name => 'La torche vide';

  /// fr: 'Dans ton tiroir, une torche. Elle cliquette, mais la pile est morte.'
  @override
  String get text => 'Dans ton tiroir, une torche. Elle cliquette, mais la pile est morte.';
}

// Path: stories.noir.discoveries.clip
class Translations$stories$noir$discoveries$clip$fr with DiscoveryText {
  Translations$stories$noir$discoveries$clip$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le trombone'
  @override
  String get name => 'Le trombone';

  /// fr: 'Dans le cadre au-dessus du classeur, une photo de classe est retenue par un trombone rouge. Le visage de l’enfant tout à droite a été découpé. Tu prends le trombone.'
  @override
  String get text => 'Dans le cadre au-dessus du classeur, une photo de classe est retenue par un trombone rouge. Le visage de l’enfant tout à droite a été découpé. Tu prends le trombone.';
}

// Path: stories.noir.discoveries.class
class Translations$stories$noir$discoveries$class$fr with DiscoveryText {
  Translations$stories$noir$discoveries$class$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cadre au-dessus du classeur'
  @override
  String get name => 'Le cadre au-dessus du classeur';

  /// fr: 'Sans le trombone, la photo glisse du cadre. Quatre enfants sourient autour d’un trou découpé au ras du col. Au dos, cinq prénoms au crayon. Le dernier a été gommé jusqu’à percer le papier.'
  @override
  String get text =>
      'Sans le trombone, la photo glisse du cadre. Quatre enfants sourient autour d’un trou découpé au ras du col. Au dos, cinq prénoms au crayon. Le dernier a été gommé jusqu’à percer le papier.';

  /// fr: 'Un trombone retient la photo dans le cadre.'
  @override
  String? get hint => 'Un trombone retient la photo dans le cadre.';
}

// Path: stories.noir.discoveries.umbrella
class Translations$stories$noir$discoveries$umbrella$fr with DiscoveryText {
  Translations$stories$noir$discoveries$umbrella$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le porte-parapluies'
  @override
  String get name => 'Le porte-parapluies';

  /// fr: 'Parmi tes parapluies noirs, un petit parapluie jaune d’enfant, parfaitement sec. Sur le manche, une étiquette cousue porte un A. Tu ne te souviens pas de l’avoir rangé là.'
  @override
  String get text => 'Parmi tes parapluies noirs, un petit parapluie jaune d’enfant, parfaitement sec. Sur le manche, une étiquette cousue porte un A. Tu ne te souviens pas de l’avoir rangé là.';
}

// Path: stories.noir.discoveries.cell
class Translations$stories$noir$discoveries$cell$fr with DiscoveryText {
  Translations$stories$noir$discoveries$cell$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La pile du minuteur'
  @override
  String get name => 'La pile du minuteur';

  /// fr: 'Le minuteur s’est arrêté à 18 h 12. Tu récupères sa pile.'
  @override
  String get text => 'Le minuteur s’est arrêté à 18 h 12. Tu récupères sa pile.';
}

// Path: stories.noir.discoveries.key
class Translations$stories$noir$discoveries$key$fr with DiscoveryText {
  Translations$stories$noir$discoveries$key$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Ouvrir le tiroir'
  @override
  String get name => 'Ouvrir le tiroir';

  /// fr: 'Le tiroir'
  @override
  String? get target => 'Le tiroir';

  /// fr: 'Dans le tiroir, une petite clé de laiton, glissée dans une enveloppe. Rose y a écrit : « Pour celui qui recommence ».'
  @override
  String get text => 'Dans le tiroir, une petite clé de laiton, glissée dans une enveloppe. Rose y a écrit : « Pour celui qui recommence ».';
}

// Path: stories.noir.discoveries.letter
class Translations$stories$noir$discoveries$letter$fr with DiscoveryText {
  Translations$stories$noir$discoveries$letter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le dos du calendrier'
  @override
  String get name => 'Le dos du calendrier';

  /// fr: 'Le calendrier'
  @override
  String? get target => 'Le calendrier';

  /// fr: 'Au dos du calendrier, un mot de Rose : « Fermer les volets avant de lire. Le jour efface mon encre. »'
  @override
  String get text => 'Au dos du calendrier, un mot de Rose : « Fermer les volets avant de lire. Le jour efface mon encre. »';
}

// Path: stories.noir.discoveries.crockery
class Translations$stories$noir$discoveries$crockery$fr with DiscoveryText {
  Translations$stories$noir$discoveries$crockery$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le buffet'
  @override
  String get name => 'Le buffet';

  /// fr: 'Derrière la vitre du buffet, de la vaisselle d’enfant : un bol, une cuillère courte, un coquetier en forme de tram. Rien n’a servi depuis longtemps. Sur le bol, quelqu’un a gratté un prénom à la pointe d’un couteau.'
  @override
  String get text =>
      'Derrière la vitre du buffet, de la vaisselle d’enfant : un bol, une cuillère courte, un coquetier en forme de tram. Rien n’a servi depuis longtemps. Sur le bol, quelqu’un a gratté un prénom à la pointe d’un couteau.';
}

// Path: stories.noir.discoveries.door
class Translations$stories$noir$discoveries$door$fr with DiscoveryText {
  Translations$stories$noir$discoveries$door$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La porte intérieure'
  @override
  String get name => 'La porte intérieure';

  /// fr: 'La clé tourne. Une odeur de produits photo passe sous la porte.'
  @override
  String get text => 'La clé tourne. Une odeur de produits photo passe sous la porte.';

  /// fr: 'Rose ne fermait pas sa chambre sans laisser la clé quelque part dans la cuisine.'
  @override
  String? get hint => 'Rose ne fermait pas sa chambre sans laisser la clé quelque part dans la cuisine.';
}

// Path: stories.noir.discoveries.uv
class Translations$stories$noir$discoveries$uv$fr with DiscoveryText {
  Translations$stories$noir$discoveries$uv$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lampe violette'
  @override
  String get name => 'La lampe violette';

  /// fr: 'Une petite lampe à ultraviolets, de celles qui servent à vérifier les tirages. Elle s’allume encore.'
  @override
  String get text => 'Une petite lampe à ultraviolets, de celles qui servent à vérifier les tirages. Elle s’allume encore.';
}

// Path: stories.noir.discoveries.shutters
class Translations$stories$noir$discoveries$shutters$fr with DiscoveryText {
  Translations$stories$noir$discoveries$shutters$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Fermer les volets'
  @override
  String get name => 'Fermer les volets';

  /// fr: 'Les volets'
  @override
  String? get target => 'Les volets';

  /// fr: 'Tu fermes les volets. Dans la pénombre, quatre points pâles apparaissent sur une feuille posée au sol.'
  @override
  String get text => 'Tu fermes les volets. Dans la pénombre, quatre points pâles apparaissent sur une feuille posée au sol.';
}

// Path: stories.noir.discoveries.foot
class Translations$stories$noir$discoveries$foot$fr with DiscoveryText {
  Translations$stories$noir$discoveries$foot$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Éclairer le papier'
  @override
  String get name => 'Éclairer le papier';

  /// fr: 'La feuille au sol'
  @override
  String? get target => 'La feuille au sol';

  /// fr: 'Sous la lampe violette, une empreinte de chaussure apparaît sur la feuille, puis d’autres sur le parquet. Elles mènent à la porte de service et continuent sur le palier.'
  @override
  String get text => 'Sous la lampe violette, une empreinte de chaussure apparaît sur la feuille, puis d’autres sur le parquet. Elles mènent à la porte de service et continuent sur le palier.';

  /// fr: 'Le jour efface l’encre de Rose. Relis le mot du calendrier.'
  @override
  String? get hint => 'Le jour efface l’encre de Rose. Relis le mot du calendrier.';
}

// Path: stories.noir.discoveries.keepsake
class Translations$stories$noir$discoveries$keepsake$fr with DiscoveryText {
  Translations$stories$noir$discoveries$keepsake$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le petit portrait'
  @override
  String get name => 'Le petit portrait';

  /// fr: 'À la lumière violette, le petit portrait d’enfants accroché au mur en montre un de plus, dessiné à l’encre invisible. Sous les cinq visages, un seul mot : « Ensemble ».'
  @override
  String get text => 'À la lumière violette, le petit portrait d’enfants accroché au mur en montre un de plus, dessiné à l’encre invisible. Sous les cinq visages, un seul mot : « Ensemble ».';

  /// fr: 'Sur le petit portrait, une partie du papier est d’un blanc légèrement différent. À l’œil nu, on n’y voit rien.'
  @override
  String? get hint => 'Sur le petit portrait, une partie du papier est d’un blanc légèrement différent. À l’œil nu, on n’y voit rien.';
}

// Path: stories.noir.discoveries.breaker
class Translations$stories$noir$discoveries$breaker$fr with DiscoveryText {
  Translations$stories$noir$discoveries$breaker$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le disjoncteur'
  @override
  String get name => 'Le disjoncteur';

  /// fr: 'Le faisceau de la torche éclaire le tableau électrique. Tu relèves le disjoncteur, et la lumière revient sur le palier.'
  @override
  String get text => 'Le faisceau de la torche éclaire le tableau électrique. Tu relèves le disjoncteur, et la lumière revient sur le palier.';

  /// fr: 'Ta lanterne éclaire le bas du mur. Plus haut, les étiquettes du tableau restent dans l’ombre.'
  @override
  String? get hint => 'Ta lanterne éclaire le bas du mur. Plus haut, les étiquettes du tableau restent dans l’ombre.';
}

// Path: stories.noir.discoveries.negatives
class Translations$stories$noir$discoveries$negatives$fr with DiscoveryText {
  Translations$stories$noir$discoveries$negatives$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La planche de négatifs'
  @override
  String get name => 'La planche de négatifs';

  /// fr: 'Trois négatifs pris dans la ruelle. On y lit l’horloge : à 18 h 11, au coup de sifflet, Rose est debout. À 18 h 12, son parapluie tombe. À 18 h 13, le flash éclaire un homme face à elle. Son insigne brille.'
  @override
  String get text =>
      'Trois négatifs pris dans la ruelle. On y lit l’horloge : à 18 h 11, au coup de sifflet, Rose est debout. À 18 h 12, son parapluie tombe. À 18 h 13, le flash éclaire un homme face à elle. Son insigne brille.';

  /// fr: 'Il fait trop sombre pour distinguer les horloges.'
  @override
  String? get hint => 'Il fait trop sombre pour distinguer les horloges.';
}

// Path: stories.noir.discoveries.latch
class Translations$stories$noir$discoveries$latch$fr with DiscoveryText {
  Translations$stories$noir$discoveries$latch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’anneau de la porte'
  @override
  String get name => 'L’anneau de la porte';

  /// fr: 'La poignée de la porte d’en face a été arrachée. Tu passes le trombone dans l’anneau de la tirette, et la porte coulisse.'
  @override
  String get text => 'La poignée de la porte d’en face a été arrachée. Tu passes le trombone dans l’anneau de la tirette, et la porte coulisse.';

  /// fr: 'Il ne reste qu’un petit anneau au fond de la poignée. Ton doigt ne passe pas dedans.'
  @override
  String? get hint => 'Il ne reste qu’un petit anneau au fond de la poignée. Ton doigt ne passe pas dedans.';
}

// Path: stories.noir.discoveries.threshold
class Translations$stories$noir$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$noir$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La photo du dépôt'
  @override
  String get name => 'La photo du dépôt';

  /// fr: 'La photo en haut de l’escalier'
  @override
  String? get target => 'La photo en haut de l’escalier';

  /// fr: 'Sur la photo, le tram s’arrête. Le conducteur tourne la tête vers toi. Tu tends la main et tes doigts traversent le papier. De l’autre côté, c’est la veille du meurtre. Rose est encore en vie.'
  @override
  String get text =>
      'Sur la photo, le tram s’arrête. Le conducteur tourne la tête vers toi. Tu tends la main et tes doigts traversent le papier. De l’autre côté, c’est la veille du meurtre. Rose est encore en vie.';

  /// fr: 'Regarde d’abord les trois négatifs.'
  @override
  String? get hint => 'Regarde d’abord les trois négatifs.';
}

// Path: stories.noir.discoveries.frames
class Translations$stories$noir$discoveries$frames$fr with DiscoveryText {
  Translations$stories$noir$discoveries$frames$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les cadres du palier'
  @override
  String get name => 'Les cadres du palier';

  /// fr: 'Sous le verre, des visages découpés dans des photos de groupe, chacun avec une date. Le plus petit n’en a pas. Son col marin a la forme exacte du trou de ta photo de classe.'
  @override
  String get text => 'Sous le verre, des visages découpés dans des photos de groupe, chacun avec une date. Le plus petit n’en a pas. Son col marin a la forme exacte du trou de ta photo de classe.';

  /// fr: 'Il fait trop noir pour voir ce qu’il y a sous le verre.'
  @override
  String? get hint => 'Il fait trop noir pour voir ce qu’il y a sous le verre.';
}

// Path: stories.noir.discoveries.badge
class Translations$stories$noir$discoveries$badge$fr with DiscoveryText {
  Translations$stories$noir$discoveries$badge$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La poche de poitrine'
  @override
  String get name => 'La poche de poitrine';

  /// fr: 'Dans la poche de la veste, l’insigne de l’officier Blanc. Une pointe en est cassée.'
  @override
  String get text => 'Dans la poche de la veste, l’insigne de l’officier Blanc. Une pointe en est cassée.';
}

// Path: stories.noir.discoveries.mirror
class Translations$stories$noir$discoveries$mirror$fr with DiscoveryText {
  Translations$stories$noir$discoveries$mirror$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le miroir fendu'
  @override
  String get name => 'Le miroir fendu';

  /// fr: 'Coincé dans le cadre du miroir, un horaire de tram. Blanc a entouré 18 h 11 et écrit à côté : « avant le sifflet ».'
  @override
  String get text => 'Coincé dans le cadre du miroir, un horaire de tram. Blanc a entouré 18 h 11 et écrit à côté : « avant le sifflet ».';
}

// Path: stories.noir.discoveries.rose
class Translations$stories$noir$discoveries$rose$fr with DiscoveryText {
  Translations$stories$noir$discoveries$rose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Interroger Rose'
  @override
  String get name => 'Interroger Rose';

  /// fr: 'Le receveur n’a compté qu’un enfant. Rose a gardé un second billet pour prouver qu’ils étaient deux. Dès le lendemain, elle comptait dénoncer Blanc au lieutenant.'
  @override
  String get text => 'Le receveur n’a compté qu’un enfant. Rose a gardé un second billet pour prouver qu’ils étaient deux. Dès le lendemain, elle comptait dénoncer Blanc au lieutenant.';
}

// Path: stories.noir.discoveries.clock
class Translations$stories$noir$discoveries$clock$fr with DiscoveryText {
  Translations$stories$noir$discoveries$clock$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’horaire du dépôt'
  @override
  String get name => 'L’horaire du dépôt';

  /// fr: 'Sur l’affiche, le dernier départ est à 18 h 10. Rose a noté dans la marge : « Après le dernier arrêt, le tram doit rentrer au dépôt. Sinon, il bloque le passage vers l’atelier. »'
  @override
  String get text =>
      'Sur l’affiche, le dernier départ est à 18 h 10. Rose a noté dans la marge : « Après le dernier arrêt, le tram doit rentrer au dépôt. Sinon, il bloque le passage vers l’atelier. »';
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

  /// fr: 'Deux mesures émaillées, A et B, sont posées près des bacs. Sur l’étiquette du bain, Rose a écrit la dose : quatre unités dans A.'
  @override
  String get text => 'Deux mesures émaillées, A et B, sont posées près des bacs. Sur l’étiquette du bain, Rose a écrit la dose : quatre unités dans A.';
}

// Path: stories.noir.discoveries.bath
class Translations$stories$noir$discoveries$bath$fr with DiscoveryText {
  Translations$stories$noir$discoveries$bath$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Préparer le bain'
  @override
  String get name => 'Préparer le bain';

  /// fr: 'Les bacs de développement'
  @override
  String? get target => 'Les bacs de développement';

  /// fr: 'Le bain est prêt. Sur l’épreuve, une deuxième rangée de fenêtres apparaît. Tu emportes la plaque de contact qui a servi au tirage.'
  @override
  String get text => 'Le bain est prêt. Sur l’épreuve, une deuxième rangée de fenêtres apparaît. Tu emportes la plaque de contact qui a servi au tirage.';

  /// fr: 'Les mesures émaillées et la dose sont près des bacs.'
  @override
  String? get hint => 'Les mesures émaillées et la dose sont près des bacs.';
}

// Path: stories.noir.discoveries.caption
class Translations$stories$noir$discoveries$caption$fr with DiscoveryText {
  Translations$stories$noir$discoveries$caption$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Légende du tirage'
  @override
  String get name => 'Légende du tirage';

  /// fr: 'Une épreuve ratée est épinglée au mur : le dernier tram, et à la vitre arrière, une petite main. Dessous, Rose a écrit « À refaire avec la plaque ».'
  @override
  String get text => 'Une épreuve ratée est épinglée au mur : le dernier tram, et à la vitre arrière, une petite main. Dessous, Rose a écrit « À refaire avec la plaque ».';
}

// Path: stories.noir.discoveries.signals
class Translations$stories$noir$discoveries$signals$fr with DiscoveryText {
  Translations$stories$noir$discoveries$signals$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le code des cloches'
  @override
  String get name => 'Le code des cloches';

  /// fr: 'Chaque arrêt a sa sonnerie : un coup bref pour les Ormes, deux coups rapprochés pour le Pont, un coup long pour les Cloches. La bande du dernier trajet a enregistré un long, un bref, puis deux rapprochés.'
  @override
  String get text =>
      'Chaque arrêt a sa sonnerie : un coup bref pour les Ormes, deux coups rapprochés pour le Pont, un coup long pour les Cloches. La bande du dernier trajet a enregistré un long, un bref, puis deux rapprochés.';
}

// Path: stories.noir.discoveries.dispatch
class Translations$stories$noir$discoveries$dispatch$fr with DiscoveryText {
  Translations$stories$noir$discoveries$dispatch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Corriger la feuille de marche'
  @override
  String get name => 'Corriger la feuille de marche';

  /// fr: 'Les leviers d’aiguillage'
  @override
  String? get target => 'Les leviers d’aiguillage';

  /// fr: 'Le dernier tram suit tes aiguilles, dessert ses trois arrêts et rentre au dépôt. Le passage vers l’atelier est libre.'
  @override
  String get text => 'Le dernier tram suit tes aiguilles, dessert ses trois arrêts et rentre au dépôt. Le passage vers l’atelier est libre.';

  /// fr: 'La bande des cloches donne l’ordre des arrêts, et l’affiche du dépôt dit où le tram doit finir.'
  @override
  String? get hint => 'La bande des cloches donne l’ordre des arrêts, et l’affiche du dépôt dit où le tram doit finir.';
}

// Path: stories.noir.discoveries.camera
class Translations$stories$noir$discoveries$camera$fr with DiscoveryText {
  Translations$stories$noir$discoveries$camera$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La chambre photographique'
  @override
  String get name => 'La chambre photographique';

  /// fr: 'Tu glisses la photo de classe dans le passe-vue. Sur le verre dépoli, Rose avait marqué une place, à droite du groupe. Le petit visage y tient exactement.'
  @override
  String get text => 'Tu glisses la photo de classe dans le passe-vue. Sur le verre dépoli, Rose avait marqué une place, à droite du groupe. Le petit visage y tient exactement.';

  /// fr: 'Sur le verre dépoli, Rose a tracé un cadre autour d’un petit col marin, à droite du groupe. Le visage manque.'
  @override
  String? get hint => 'Sur le verre dépoli, Rose a tracé un cadre autour d’un petit col marin, à droite du groupe. Le visage manque.';
}

// Path: stories.noir.discoveries.restore
class Translations$stories$noir$discoveries$restore$fr with DiscoveryText {
  Translations$stories$noir$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Recomposer le tirage'
  @override
  String get name => 'Recomposer le tirage';

  /// fr: 'La plaque sur le chevalet'
  @override
  String? get target => 'La plaque sur le chevalet';

  /// fr: 'L’image se recompose. Le petit garçon descend du tram et Rose le prend dans ses bras. Désormais, le garçon reste sur le négatif : Blanc ne pourra plus dire qu’il n’y avait personne.'
  @override
  String get text =>
      'L’image se recompose. Le petit garçon descend du tram et Rose le prend dans ses bras. Désormais, le garçon reste sur le négatif : Blanc ne pourra plus dire qu’il n’y avait personne.';

  /// fr: 'Il faut la plaque de la chambre noire, et le garçon cadré dans la chambre photographique.'
  @override
  String? get hint => 'Il faut la plaque de la chambre noire, et le garçon cadré dans la chambre photographique.';
}

// Path: stories.noir.discoveries.chair
class Translations$stories$noir$discoveries$chair$fr with DiscoveryText {
  Translations$stories$noir$discoveries$chair$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La chaise minuscule'
  @override
  String get name => 'La chaise minuscule';

  /// fr: 'Sur le dossier de la chaise d’enfant : « Pour Adrian, quand il voudra bien rester assis ». Le coussin est encore creusé.'
  @override
  String get text => 'Sur le dossier de la chaise d’enfant : « Pour Adrian, quand il voudra bien rester assis ». Le coussin est encore creusé.';
}

// Path: stories.noir.discoveries.prompter
class Translations$stories$noir$discoveries$prompter$fr with DiscoveryText {
  Translations$stories$noir$discoveries$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au souffleur'
  @override
  String get name => 'Parler au souffleur';

  /// fr: 'Sous l’auvent de l’aiguillage, un petit homme en chapeau melon suit un carnet du doigt. La pluie ne le mouille pas. Sur sa page, d’une écriture minuscule : « Ruelle des Ormes. Personnages : quatre. Présents : cinq. » Il te regarde, rature le cinq et écrit six.'
  @override
  String get text =>
      'Sous l’auvent de l’aiguillage, un petit homme en chapeau melon suit un carnet du doigt. La pluie ne le mouille pas. Sur sa page, d’une écriture minuscule : « Ruelle des Ormes. Personnages : quatre. Présents : cinq. » Il te regarde, rature le cinq et écrit six.';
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

  /// fr: 'Rose photographiait tout, même ce qui ne la regardait pas. Ce portrait ? Vous devez confondre, Freddy.'
  @override
  String get greeting => 'Rose photographiait tout, même ce qui ne la regardait pas. Ce portrait ? Vous devez confondre, Freddy.';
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

  /// fr: 'Ma radio a pris l’eau. Le tram a déraillé à l’arrêt de Rose. Tu te souviens où elle descendait ? Appelle le central depuis ton bureau, je t’ouvre le 17.'
  @override
  String get greeting => 'Ma radio a pris l’eau. Le tram a déraillé à l’arrêt de Rose. Tu te souviens où elle descendait ? Appelle le central depuis ton bureau, je t’ouvre le 17.';
}

// Path: stories.noir.witnesses.rose
class Translations$stories$noir$witnesses$rose$fr with WitnessText {
  Translations$stories$noir$witnesses$rose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rose'
  @override
  String get name => 'Rose';

  /// fr: 'Tiens les billets par les bords. L’encre du numéro est encore fraîche.'
  @override
  String get aside => 'Tiens les billets par les bords. L’encre du numéro est encore fraîche.';

  /// fr: 'Blanc voulait que je découpe le petit sur la photo. J’ai dit non. Demain, je porte le tirage au lieutenant, avec le deuxième billet. Il verra bien qu’ils étaient deux.'
  @override
  String get greeting => 'Blanc voulait que je découpe le petit sur la photo. J’ai dit non. Demain, je porte le tirage au lieutenant, avec le deuxième billet. Il verra bien qu’ils étaient deux.';
}

// Path: stories.noir.witnesses.prompter
class Translations$stories$noir$witnesses$prompter$fr with WitnessText {
  Translations$stories$noir$witnesses$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le souffleur'
  @override
  String get name => 'Le souffleur';

  /// fr: 'Le tram partira quand Freddy se souviendra de la suite. Ne le pressez pas, il déteste ça.'
  @override
  String get aside => 'Le tram partira quand Freddy se souviendra de la suite. Ne le pressez pas, il déteste ça.';

  /// fr: 'Chut. Je suis le souffleur. Freddy oublie toujours sa réplique à cet aiguillage, alors j’attends ici avec le texte. Vous, en revanche… vous n’êtes pas dans le texte.'
  @override
  String get greeting => 'Chut. Je suis le souffleur. Freddy oublie toujours sa réplique à cet aiguillage, alors j’attends ici avec le texte. Vous, en revanche… vous n’êtes pas dans le texte.';
}

// Path: stories.noir.puzzles.show
class Translations$stories$noir$puzzles$show$fr with PuzzleText {
  Translations$stories$noir$puzzles$show$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Remets les trois moments dans l’ordre où ils se sont produits. Les horloges des négatifs font foi.'
  @override
  String get prompt => 'Remets les trois moments dans l’ordre où ils se sont produits. Les horloges des négatifs font foi.';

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

  /// fr: 'Compare la version de Blanc aux trois négatifs. Que prouve le dernier cliché ?'
  @override
  String get prompt => 'Compare la version de Blanc aux trois négatifs. Que prouve le dernier cliché ?';

  @override
  List<String> get labels => [
    'Quand êtes-vous arrivé ?',
    'Qui a pris ces photos ?',
    'Pourquoi garder ce portrait ?',
  ];
  @override
  List<String>? get positions => [
    'Vous êtes arrivé trop tard, Blanc.',
    'Rose était seule au moment du flash.',
    'Il y avait quelqu’un face à Rose. Regardez cet insigne.',
  ];
  @override
  List<String>? get replies => [
    '« Au coup de sifflet, comme tout le monde. Rose était déjà à terre quand j’ai tourné le coin. »',
    '« Rose, pardi. Elle déclenchait pour un oui ou pour un non. Elle aura photographié sa propre chute. »',
    '« Une pièce à conviction. Rose voulait porter plainte. Elle disait que je faisais disparaître des enfants de ses photos. »',
  ];
}

// Path: stories.noir.puzzles.phone
class Translations$stories$noir$puzzles$phone$fr with PuzzleText {
  Translations$stories$noir$puzzles$phone$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Central à l’écoute. On envoie une équipe. Quel bâtiment borde l’arrêt où le tram a déraillé ?'
  @override
  String get prompt => 'Central à l’écoute. On envoie une équipe. Quel bâtiment borde l’arrêt où le tram a déraillé ?';

  @override
  List<String> get labels => [
    'Théâtre',
    'Halle',
    'Dépôt',
    'Mairie',
  ];
  @override
  List<String>? get replies => [
    'Au Pont ? La rame a déjà dépassé le théâtre. Tu as un autre bâtiment, Freddy ?',
    'La halle, aux Cloches ? Bien reçu, je préviens le chef de ligne.',
    'Le dépôt attend toujours la rame. Relis-moi ce qu’il y a au dos du billet.',
    'La mairie est sur l’autre ligne. Par où est passée la rame de Rose ?',
  ];
}

// Path: stories.noir.puzzles.rose
class Translations$stories$noir$puzzles$rose$fr with PuzzleText {
  Translations$stories$noir$puzzles$rose$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Rose se souvient du dernier voyage. Écoute-la, puis dis ce que le receveur a oublié de noter.'
  @override
  String get prompt => 'Rose se souvient du dernier voyage. Écoute-la, puis dis ce que le receveur a oublié de noter.';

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
    '« Deux garçons. Le plus petit tenait mon doigt. Le receveur ne l’a même pas regardé. »',
    '« Le receveur n’a poinçonné qu’un billet. J’ai demandé une seconde souche au même numéro, pour prouver que le petit était là. »',
    '« Le receveur. Blanc était resté sur le quai, à compter les têtes avec lui. Il en a compté une de moins. »',
  ];
}

// Path: stories.noir.puzzles.bath
class Translations$stories$noir$puzzles$bath$fr with PuzzleText {
  Translations$stories$noir$puzzles$bath$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Mets exactement quatre unités dans la mesure A. A en contient cinq, B trois. Tu peux remplir une mesure à ras bord, la vider, ou verser l’une dans l’autre jusqu’à ce que la première soit vide ou la seconde pleine.'
  @override
  String get prompt =>
      'Mets exactement quatre unités dans la mesure A. A en contient cinq, B trois. Tu peux remplir une mesure à ras bord, la vider, ou verser l’une dans l’autre jusqu’à ce que la première soit vide ou la seconde pleine.';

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

  /// fr: 'Bascule les aiguilles : le dernier tram doit desservir les trois arrêts dans l’ordre de la bande, puis rentrer au dépôt.'
  @override
  String get prompt => 'Bascule les aiguilles : le dernier tram doit desservir les trois arrêts dans l’ordre de la bande, puis rentrer au dépôt.';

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

  /// fr: 'Fais glisser les fragments voisins de la case vide pour recomposer le dépôt. Les cases vont de 1 à 8, de gauche à droite et de haut en bas. La neuvième reste vide.'
  @override
  String get prompt => 'Fais glisser les fragments voisins de la case vide pour recomposer le dépôt. Les cases vont de 1 à 8, de gauche à droite et de haut en bas. La neuvième reste vide.';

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

  /// fr: 'Un câble plonge dans le lac. Dans le reflet de l’eau, la station a une fenêtre de plus que dans la réalité.'
  @override
  String get description => 'Un câble plonge dans le lac. Dans le reflet de l’eau, la station a une fenêtre de plus que dans la réalité.';
}

// Path: stories.radio.rooms.booth
class Translations$stories$radio$rooms$booth$fr with RoomText {
  Translations$stories$radio$rooms$booth$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabine d’écoute'
  @override
  String get name => 'Cabine d’écoute';

  /// fr: 'L’aiguille du vumètre bouge avant même que tu parles. Au mur, le tableau d’appel des canaux.'
  @override
  String get description => 'L’aiguille du vumètre bouge avant même que tu parles. Au mur, le tableau d’appel des canaux.';
}

// Path: stories.radio.rooms.archives
class Translations$stories$radio$rooms$archives$fr with RoomText {
  Translations$stories$radio$rooms$archives$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Archives sonores'
  @override
  String get name => 'Archives sonores';

  /// fr: 'Les boîtes de carton gondolent à l’humidité. Les étiquettes du bas ont été écrites à hauteur d’enfant.'
  @override
  String get description => 'Les boîtes de carton gondolent à l’humidité. Les étiquettes du bas ont été écrites à hauteur d’enfant.';
}

// Path: stories.radio.rooms.transmitters
class Translations$stories$radio$rooms$transmitters$fr with RoomText {
  Translations$stories$radio$rooms$transmitters$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Salle des émetteurs'
  @override
  String get name => 'Salle des émetteurs';

  /// fr: 'Les vieux tubes luisent comme des insectes. Trois molettes sont reliées par un engrenage.'
  @override
  String get description => 'Les vieux tubes luisent comme des insectes. Trois molettes sont reliées par un engrenage.';
}

// Path: stories.radio.rooms.studio
class Translations$stories$radio$rooms$studio$fr with RoomText {
  Translations$stories$radio$rooms$studio$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Studio vitré'
  @override
  String get name => 'Studio vitré';

  /// fr: 'Deux micros pendent devant la baie vitrée. Le premier prend ta voix, le second te la renvoie un peu plus jeune.'
  @override
  String get description => 'Deux micros pendent devant la baie vitrée. Le premier prend ta voix, le second te la renvoie un peu plus jeune.';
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

  /// fr: 'Studio de gravure · la première émission'
  @override
  String get name => 'Studio de gravure · la première émission';

  /// fr: 'C’est le soir de la toute première émission. Un disque de cire tourne sous le burin relevé. Une technicienne en blouse garde son casque autour du cou.'
  @override
  String get description => 'C’est le soir de la toute première émission. Un disque de cire tourne sous le burin relevé. Une technicienne en blouse garde son casque autour du cou.';
}

// Path: stories.radio.rooms.switchboard
class Translations$stories$radio$rooms$switchboard$fr with RoomText {
  Translations$stories$radio$rooms$switchboard$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Standard du lac · la première émission'
  @override
  String get name => 'Standard du lac · la première émission';

  /// fr: 'Les cordons ont des fiches de trois tailles. À chaque prise pend un écouteur de contrôle.'
  @override
  String get description => 'Les cordons ont des fiches de trois tailles. À chaque prise pend un écouteur de contrôle.';
}

// Path: stories.radio.rooms.hydrophone
class Translations$stories$radio$rooms$hydrophone$fr with RoomText {
  Translations$stories$radio$rooms$hydrophone$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabine d’hydrophone · la première émission'
  @override
  String get name => 'Cabine d’hydrophone · la première émission';

  /// fr: 'Derrière le hublot, l’eau noire du lac. Un stylet trace sur du papier tout ce que le micro sous-marin entend.'
  @override
  String get description => 'Derrière le hublot, l’eau noire du lac. Un stylet trace sur du papier tout ce que le micro sous-marin entend.';
}

// Path: stories.radio.rooms.messages
class Translations$stories$radio$rooms$messages$fr with RoomText {
  Translations$stories$radio$rooms$messages$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Bureau des messages · la première émission'
  @override
  String get name => 'Bureau des messages · la première émission';

  /// fr: 'Cinq cases de courrier portent des prénoms. Celle d’Adrian n’a pas de fond. Sous les casiers, un récepteur et son sélecteur de fréquences.'
  @override
  String get description => 'Cinq cases de courrier portent des prénoms. Celle d’Adrian n’a pas de fond. Sous les casiers, un récepteur et son sélecteur de fréquences.';
}

// Path: stories.radio.discoveries.plate
class Translations$stories$radio$discoveries$plate$fr with DiscoveryText {
  Translations$stories$radio$discoveries$plate$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La plaque des canaux'
  @override
  String get name => 'La plaque des canaux';

  /// fr: 'La plaque des canaux : la météo sur le 2, le port sur le 4, le studio sur le 6. À la fermeture, on appelle la météo, puis le port, puis le studio.'
  @override
  String get text => 'La plaque des canaux : la météo sur le 2, le port sur le 4, le studio sur le 6. À la fermeture, on appelle la météo, puis le port, puis le studio.';
}

// Path: stories.radio.discoveries.spool
class Translations$stories$radio$discoveries$spool$fr with DiscoveryText {
  Translations$stories$radio$discoveries$spool$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La bobine vide'
  @override
  String get name => 'La bobine vide';

  /// fr: 'Au fond d’une caisse étanche, une bobine vide en métal. Son moyeu est encore tiède.'
  @override
  String get text => 'Au fond d’une caisse étanche, une bobine vide en métal. Son moyeu est encore tiède.';
}

// Path: stories.radio.discoveries.buoy
class Translations$stories$radio$discoveries$buoy$fr with DiscoveryText {
  Translations$stories$radio$discoveries$buoy$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La bouée blanche'
  @override
  String get name => 'La bouée blanche';

  /// fr: 'La bouée porte cinq encoches. Dessous, quelqu’un a écrit : « Un des prénoms n’est jamais passé à l’antenne. »'
  @override
  String get text => 'La bouée porte cinq encoches. Dessous, quelqu’un a écrit : « Un des prénoms n’est jamais passé à l’antenne. »';
}

// Path: stories.radio.discoveries.window
class Translations$stories$radio$discoveries$window$fr with DiscoveryText {
  Translations$stories$radio$discoveries$window$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La fenêtre de trop'
  @override
  String get name => 'La fenêtre de trop';

  /// fr: 'Les fenêtres de la station'
  @override
  String? get target => 'Les fenêtres de la station';

  /// fr: 'Dans le reflet du lac, la fenêtre de trop est allumée. Un garçon y parle sans arrêt dans un micro. Quand tu lèves les yeux vers la façade, le mur est aveugle.'
  @override
  String get text => 'Dans le reflet du lac, la fenêtre de trop est allumée. Un garçon y parle sans arrêt dans un micro. Quand tu lèves les yeux vers la façade, le mur est aveugle.';
}

// Path: stories.radio.discoveries.tape
class Translations$stories$radio$discoveries$tape$fr with DiscoveryText {
  Translations$stories$radio$discoveries$tape$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’amorce magnétique'
  @override
  String get name => 'L’amorce magnétique';

  /// fr: 'Une bande magnétique déroulée sur le sol. Son amorce porte un trait de crayon gras.'
  @override
  String get text => 'Une bande magnétique déroulée sur le sol. Son amorce porte un trait de crayon gras.';
}

// Path: stories.radio.discoveries.headset
class Translations$stories$radio$discoveries$headset$fr with DiscoveryText {
  Translations$stories$radio$discoveries$headset$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le casque de permanence'
  @override
  String get name => 'Le casque de permanence';

  /// fr: 'Le casque de permanence. Ses coussinets ont été recousus au fil rouge, à grands points d’enfant. Son cordon a été coupé net : il n’a plus de fiche.'
  @override
  String get text => 'Le casque de permanence. Ses coussinets ont été recousus au fil rouge, à grands points d’enfant. Son cordon a été coupé net : il n’a plus de fiche.';
}

// Path: stories.radio.discoveries.switch
class Translations$stories$radio$discoveries$switch$fr with DiscoveryText {
  Translations$stories$radio$discoveries$switch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tableau d’appel'
  @override
  String get name => 'Le tableau d’appel';

  /// fr: 'Les trois postes répondent, mais la dernière voix vient des archives, pas du studio. Entre deux prises hors service, tu débranches le cordon court qui n’avait rien à faire là.'
  @override
  String get text => 'Les trois postes répondent, mais la dernière voix vient des archives, pas du studio. Entre deux prises hors service, tu débranches le cordon court qui n’avait rien à faire là.';

  /// fr: 'La plaque du ponton donne les canaux et l’ordre d’appel.'
  @override
  String? get hint => 'La plaque du ponton donne les canaux et l’ordre d’appel.';
}

// Path: stories.radio.discoveries.deck
class Translations$stories$radio$discoveries$deck$fr with DiscoveryText {
  Translations$stories$radio$discoveries$deck$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter la bande'
  @override
  String get name => 'Écouter la bande';

  /// fr: 'Le magnétophone'
  @override
  String? get target => 'Le magnétophone';

  /// fr: 'Une petite fille lit un inventaire : « Le lac avant le vent. Le vent avant la pluie. » Derrière sa voix, quelqu’un joue lentement les trois notes d’un indicatif.'
  @override
  String get text => 'Une petite fille lit un inventaire : « Le lac avant le vent. Le vent avant la pluie. » Derrière sa voix, quelqu’un joue lentement les trois notes d’un indicatif.';

  /// fr: 'Les deux axes tournent à vide. Devant la tête de lecture, un mince sillon est creusé dans le métal.'
  @override
  String? get hint => 'Les deux axes tournent à vide. Devant la tête de lecture, un mince sillon est creusé dans le métal.';
}

// Path: stories.radio.discoveries.catalog
class Translations$stories$radio$discoveries$catalog$fr with DiscoveryText {
  Translations$stories$radio$discoveries$catalog$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les fiches de prêt'
  @override
  String get name => 'Les fiches de prêt';

  /// fr: 'Les fiches de prêt : Lac au casier 3, Pluie au 1, Vent au 7.'
  @override
  String get text => 'Les fiches de prêt : Lac au casier 3, Pluie au 1, Vent au 7.';
}

// Path: stories.radio.discoveries.cabinet
class Translations$stories$radio$discoveries$cabinet$fr with DiscoveryText {
  Translations$stories$radio$discoveries$cabinet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le meuble de diffusion'
  @override
  String get name => 'Le meuble de diffusion';

  /// fr: 'Tu ouvres les casiers dans l’ordre entendu sur la bande. Le casier du milieu libère le vieux manuel de veille.'
  @override
  String get text => 'Tu ouvres les casiers dans l’ordre entendu sur la bande. Le casier du milieu libère le vieux manuel de veille.';

  /// fr: 'La bande donne l’ordre, les fiches de prêt les numéros de casier.'
  @override
  String? get hint => 'La bande donne l’ordre, les fiches de prêt les numéros de casier.';
}

// Path: stories.radio.discoveries.voices
class Translations$stories$radio$discoveries$voices$fr with DiscoveryText {
  Translations$stories$radio$discoveries$voices$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le revers de la bande'
  @override
  String get name => 'Le revers de la bande';

  /// fr: 'Sur l’autre face de la bande, quatre enfants disent leur prénom, puis il y a un silence. La fille ajoute : « Adrian, tu peux parler, toi aussi. »'
  @override
  String get text => 'Sur l’autre face de la bande, quatre enfants disent leur prénom, puis il y a un silence. La fille ajoute : « Adrian, tu peux parler, toi aussi. »';

  /// fr: 'Au dos de la boîte, quelqu’un a écrit « face B » de sa main d’enfant.'
  @override
  String? get hint => 'Au dos de la boîte, quelqu’un a écrit « face B » de sa main d’enfant.';
}

// Path: stories.radio.discoveries.threshold
class Translations$stories$radio$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$radio$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La fiche sans date'
  @override
  String get name => 'La fiche sans date';

  /// fr: 'Une voix compte : « Un, deux, trois, quatre… » C’est le soir de la toute première émission.'
  @override
  String get text => 'Une voix compte : « Un, deux, trois, quatre… » C’est le soir de la toute première émission.';

  /// fr: 'Ouvre d’abord le meuble de diffusion.'
  @override
  String? get hint => 'Ouvre d’abord le meuble de diffusion.';
}

// Path: stories.radio.discoveries.manual
class Translations$stories$radio$discoveries$manual$fr with DiscoveryText {
  Translations$stories$radio$discoveries$manual$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le manuel de veille'
  @override
  String get name => 'Le manuel de veille';

  /// fr: 'Le manuel de veille donne le réglage de nuit : 2 · 0 · 3. À la page « Retour des archives », un dessin relie les deux prises du pupitre. Un adaptateur en laiton tient la page ouverte.'
  @override
  String get text =>
      'Le manuel de veille donne le réglage de nuit : 2 · 0 · 3. À la page « Retour des archives », un dessin relie les deux prises du pupitre. Un adaptateur en laiton tient la page ouverte.';
}

// Path: stories.radio.discoveries.tune
class Translations$stories$radio$discoveries$tune$fr with DiscoveryText {
  Translations$stories$radio$discoveries$tune$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Accorder la veille'
  @override
  String get name => 'Accorder la veille';

  /// fr: 'Les boutons de réglage'
  @override
  String? get target => 'Les boutons de réglage';

  /// fr: 'Le ronflement des tubes se fond en une seule note. Derrière la vitre, le studio s’allume.'
  @override
  String get text => 'Le ronflement des tubes se fond en une seule note. Derrière la vitre, le studio s’allume.';

  /// fr: 'Le manuel de veille donne le réglage.'
  @override
  String? get hint => 'Le manuel de veille donne le réglage.';
}

// Path: stories.radio.discoveries.weather
class Translations$stories$radio$discoveries$weather$fr with DiscoveryText {
  Translations$stories$radio$discoveries$weather$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le bulletin en attente'
  @override
  String get name => 'Le bulletin en attente';

  /// fr: 'Le bulletin de nuit : « Lac moins un, vent plus deux, pluie moins trois. » En marge, le technicien a noté : « Pour le canal de nuit, ne pas tenir compte des signes. »'
  @override
  String get text => 'Le bulletin de nuit : « Lac moins un, vent plus deux, pluie moins trois. » En marge, le technicien a noté : « Pour le canal de nuit, ne pas tenir compte des signes. »';
}

// Path: stories.radio.discoveries.mic
class Translations$stories$radio$discoveries$mic$fr with DiscoveryText {
  Translations$stories$radio$discoveries$mic$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le micro de retour'
  @override
  String get name => 'Le micro de retour';

  /// fr: 'Le voyant d’antenne passe au rouge. Dans le casque, la fille de l’inventaire reprend sa lecture. En haut de l’escalier, la trappe du mât se déverrouille.'
  @override
  String get text => 'Le voyant d’antenne passe au rouge. Dans le casque, la fille de l’inventaire reprend sa lecture. En haut de l’escalier, la trappe du mât se déverrouille.';

  /// fr: 'Sous le lecteur, deux prises : « Retour des archives » et « Antenne ». L’une est plus large que l’autre, et la bande doit tourner.'
  @override
  String? get hint => 'Sous le lecteur, deux prises : « Retour des archives » et « Antenne ». L’une est plus large que l’autre, et la bande doit tourner.';
}

// Path: stories.radio.discoveries.chair
class Translations$stories$radio$discoveries$chair$fr with DiscoveryText {
  Translations$stories$radio$discoveries$chair$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La chaise du second micro'
  @override
  String get name => 'La chaise du second micro';

  /// fr: 'Devant le micro qui rajeunit les voix, une chaise d’enfant. Sur le dossier, quatre prénoms gravés au compas. La cinquième place est restée lisse, mais le siège est usé, comme si quelqu’un y avait attendu des années.'
  @override
  String get text =>
      'Devant le micro qui rajeunit les voix, une chaise d’enfant. Sur le dossier, quatre prénoms gravés au compas. La cinquième place est restée lisse, mais le siège est usé, comme si quelqu’un y avait attendu des années.';
}

// Path: stories.radio.discoveries.final
class Translations$stories$radio$discoveries$final$fr with DiscoveryText {
  Translations$stories$radio$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Régler le canal de nuit'
  @override
  String get name => 'Régler le canal de nuit';

  /// fr: 'Le boîtier du mât'
  @override
  String? get target => 'Le boîtier du mât';

  /// fr: 'Sur le canal de nuit, tu entends ta propre chaise grincer : le garçon vient de s’y asseoir. Tu commences le bulletin météo. Ses lèvres bougent en même temps que les tiennes.'
  @override
  String get text => 'Sur le canal de nuit, tu entends ta propre chaise grincer : le garçon vient de s’y asseoir. Tu commences le bulletin météo. Ses lèvres bougent en même temps que les tiennes.';

  /// fr: 'Le bulletin du studio donne les trois valeurs de nuit.'
  @override
  String? get hint => 'Le bulletin du studio donne les trois valeurs de nuit.';
}

// Path: stories.radio.discoveries.engineer
class Translations$stories$radio$discoveries$engineer$fr with DiscoveryText {
  Translations$stories$radio$discoveries$engineer$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter la technicienne'
  @override
  String get name => 'Écouter la technicienne';

  /// fr: 'Sur la copie, les voix de Freddy, Billy, Jason et Michael se superposent. Sur la cire d’origine, à l’endroit où Adrian aurait dû dire son nom, on entend quatre coups.'
  @override
  String get text => 'Sur la copie, les voix de Freddy, Billy, Jason et Michael se superposent. Sur la cire d’origine, à l’endroit où Adrian aurait dû dire son nom, on entend quatre coups.';
}

// Path: stories.radio.discoveries.curfew
class Translations$stories$radio$discoveries$curfew$fr with DiscoveryText {
  Translations$stories$radio$discoveries$curfew$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'L’heure de la fermeture'
  @override
  String get name => 'L’heure de la fermeture';

  /// fr: '« À minuit, l’antenne se coupait toute seule. C’est tombé pile sur son tour. » La technicienne déverrouille le standard. « Depuis, Adrian bloque l’horloge à une minute de minuit. »'
  @override
  String get text =>
      '« À minuit, l’antenne se coupait toute seule. C’est tombé pile sur son tour. » La technicienne déverrouille le standard. « Depuis, Adrian bloque l’horloge à une minute de minuit. »';

  /// fr: 'La technicienne a la clé du standard. Sur le ponton, la plaque des canaux donne l’ordre des derniers appels.'
  @override
  String? get hint => 'La technicienne a la clé du standard. Sur le ponton, la plaque des canaux donne l’ordre des derniers appels.';
}

// Path: stories.radio.discoveries.wax
class Translations$stories$radio$discoveries$wax$fr with DiscoveryText {
  Translations$stories$radio$discoveries$wax$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le disque de cire'
  @override
  String get name => 'Le disque de cire';

  /// fr: 'Au dos du disque : « Écoute les intervalles, du centre vers le bord. »'
  @override
  String get text => 'Au dos du disque : « Écoute les intervalles, du centre vers le bord. »';
}

// Path: stories.radio.discoveries.calls
class Translations$stories$radio$discoveries$calls$fr with DiscoveryText {
  Translations$stories$radio$discoveries$calls$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cahier des lignes'
  @override
  String get name => 'Le cahier des lignes';

  /// fr: 'Le cahier des lignes : la cabine sous le lac prend la petite fiche, le standard la moyenne, les archives la grosse. La dernière conversation est passée par le standard, puis les archives, puis le lac.'
  @override
  String get text =>
      'Le cahier des lignes : la cabine sous le lac prend la petite fiche, le standard la moyenne, les archives la grosse. La dernière conversation est passée par le standard, puis les archives, puis le lac.';
}

// Path: stories.radio.discoveries.jack
class Translations$stories$radio$discoveries$jack$fr with DiscoveryText {
  Translations$stories$radio$discoveries$jack$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cordon arraché'
  @override
  String get name => 'Le cordon arraché';

  /// fr: 'Un cordon arraché pend du pupitre. Sa fiche moyenne porte une étiquette, « Écoute du courrier ». Tu la dévisses.'
  @override
  String get text => 'Un cordon arraché pend du pupitre. Sa fiche moyenne porte une étiquette, « Écoute du courrier ». Tu la dévisses.';
}

// Path: stories.radio.discoveries.patch
class Translations$stories$radio$discoveries$patch$fr with DiscoveryText {
  Translations$stories$radio$discoveries$patch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Établir la liaison'
  @override
  String get name => 'Établir la liaison';

  /// fr: 'Le tableau de raccordement'
  @override
  String? get target => 'Le tableau de raccordement';

  /// fr: 'Les écouteurs émettent trois déclics. Dans la cabine d’hydrophone, une ampoule s’allume sous l’eau.'
  @override
  String get text => 'Les écouteurs émettent trois déclics. Dans la cabine d’hydrophone, une ampoule s’allume sous l’eau.';

  /// fr: 'Le cahier des lignes donne la fiche de chaque ligne et le trajet de la conversation.'
  @override
  String? get hint => 'Le cahier des lignes donne la fiche de chaque ligne et le trajet de la conversation.';
}

// Path: stories.radio.discoveries.pulse
class Translations$stories$radio$discoveries$pulse$fr with DiscoveryText {
  Translations$stories$radio$discoveries$pulse$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La trace des impulsions'
  @override
  String get name => 'La trace des impulsions';

  /// fr: 'Sur le papier, le stylet a marqué quatre impulsions, aux secondes 1, 4, 6 et 10.'
  @override
  String get text => 'Sur le papier, le stylet a marqué quatre impulsions, aux secondes 1, 4, 6 et 10.';
}

// Path: stories.radio.discoveries.pulsecode
class Translations$stories$radio$discoveries$pulsecode$fr with DiscoveryText {
  Translations$stories$radio$discoveries$pulsecode$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Régler les intervalles'
  @override
  String get name => 'Régler les intervalles';

  /// fr: 'Les cadrans'
  @override
  String? get target => 'Les cadrans';

  /// fr: 'Au fond du lac, une veilleuse répond. Dans la pièce voisine, les tiroirs du courrier s’ouvrent d’un coup.'
  @override
  String get text => 'Au fond du lac, une veilleuse répond. Dans la pièce voisine, les tiroirs du courrier s’ouvrent d’un coup.';

  /// fr: 'Le disque de cire dit quoi mesurer. Le papier de l’hydrophone montre les impulsions.'
  @override
  String? get hint => 'Le disque de cire dit quoi mesurer. Le papier de l’hydrophone montre les impulsions.';
}

// Path: stories.radio.discoveries.envelope
class Translations$stories$radio$discoveries$envelope$fr with DiscoveryText {
  Translations$stories$radio$discoveries$envelope$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La lettre inachevée'
  @override
  String get name => 'La lettre inachevée';

  /// fr: 'Une lettre inachevée : « Si je ne peux pas raconter, je serai celui qui écoute. Si personne ne m’écoute, où est-ce que je vais ? » Elle est adressée aux quatre autres. Au crayon, leur indicatif de veille : un bref, un long, un bref.'
  @override
  String get text =>
      'Une lettre inachevée : « Si je ne peux pas raconter, je serai celui qui écoute. Si personne ne m’écoute, où est-ce que je vais ? » Elle est adressée aux quatre autres. Au crayon, leur indicatif de veille : un bref, un long, un bref.';
}

// Path: stories.radio.discoveries.letters
class Translations$stories$radio$discoveries$letters$fr with DiscoveryText {
  Translations$stories$radio$discoveries$letters$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La case sans fond'
  @override
  String get name => 'La case sans fond';

  /// fr: 'Les cases du courrier'
  @override
  String? get target => 'Les cases du courrier';

  /// fr: 'Sous la case d’Adrian, sur le plancher, des lettres jamais ouvertes s’entassent. Toutes sont de sa main, et adressées à lui-même : « Raconte-moi ta journée. »'
  @override
  String get text => 'Sous la case d’Adrian, sur le plancher, des lettres jamais ouvertes s’entassent. Toutes sont de sa main, et adressées à lui-même : « Raconte-moi ta journée. »';
}

// Path: stories.radio.discoveries.restore
class Translations$stories$radio$discoveries$restore$fr with DiscoveryText {
  Translations$stories$radio$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter les postes côtiers'
  @override
  String get name => 'Écouter les postes côtiers';

  /// fr: 'Le récepteur mural'
  @override
  String? get target => 'Le récepteur mural';

  /// fr: 'Sur la cire, quatre coups. Au dernier, le tintement de la bague d’Adrian. Du phare, une voix d’homme répond enfin : « Adrian ? Tu es toujours là ? » Un petit garçon se penche sur ton micro. « Il m’avait entendu. »'
  @override
  String get text =>
      'Sur la cire, quatre coups. Au dernier, le tintement de la bague d’Adrian. Du phare, une voix d’homme répond enfin : « Adrian ? Tu es toujours là ? »\n\nUn petit garçon se penche sur ton micro. « Il m’avait entendu. »';

  /// fr: 'Il faut lire le courrier resté dans le casier, puis brancher sur le récepteur un casque qui marche.'
  @override
  String? get hint => 'Il faut lire le courrier resté dans le casier, puis brancher sur le récepteur un casque qui marche.';
}

// Path: stories.radio.discoveries.prompter
class Translations$stories$radio$discoveries$prompter$fr with DiscoveryText {
  Translations$stories$radio$discoveries$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au souffleur'
  @override
  String get name => 'Parler au souffleur';

  /// fr: 'Entre deux rayonnages, un petit homme en chapeau melon range des bobines dans des boîtes étiquetées à la main : Freddy, Billy, Jason, Michael, Adrian. Une sixième boîte attend sur la table, sans étiquette. Il te regarde, regarde la boîte, et prend un crayon.'
  @override
  String get text =>
      'Entre deux rayonnages, un petit homme en chapeau melon range des bobines dans des boîtes étiquetées à la main : Freddy, Billy, Jason, Michael, Adrian. Une sixième boîte attend sur la table, sans étiquette. Il te regarde, regarde la boîte, et prend un crayon.';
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

  /// fr: 'Tu entends les quatre garçons l’un sur l’autre. Voilà la première prise, sur la cire. Écoute ce qu’Adrian a fait pour qu’on l’entende.'
  @override
  String get greeting => 'Tu entends les quatre garçons l’un sur l’autre. Voilà la première prise, sur la cire. Écoute ce qu’Adrian a fait pour qu’on l’entende.';
}

// Path: stories.radio.witnesses.prompter
class Translations$stories$radio$witnesses$prompter$fr with WitnessText {
  Translations$stories$radio$witnesses$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le souffleur'
  @override
  String get name => 'Le souffleur';

  /// fr: 'Adrian raconte bien, vous ne trouvez pas ? Il ne m’a jamais demandé une seule réplique.'
  @override
  String get aside => 'Adrian raconte bien, vous ne trouvez pas ? Il ne m’a jamais demandé une seule réplique.';

  /// fr: 'Je range les voix. Freddy, Billy, Jason, Michael, Adrian : une boîte chacun. Je vous cherche une boîte depuis le début de la soirée, mais vous parlez si peu.'
  @override
  String get greeting => 'Je range les voix. Freddy, Billy, Jason, Michael, Adrian : une boîte chacun. Je vous cherche une boîte depuis le début de la soirée, mais vous parlez si peu.';
}

// Path: stories.radio.puzzles.switch
class Translations$stories$radio$puzzles$switch$fr with PuzzleText {
  Translations$stories$radio$puzzles$switch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Fais l’appel de fermeture : appelle chaque poste sur son canal, dans l’ordre de la plaque.'
  @override
  String get prompt => 'Fais l’appel de fermeture : appelle chaque poste sur son canal, dans l’ordre de la plaque.';

  @override
  List<String> get labels => [
    '2',
    '4',
    '6',
    '8',
  ];
}

// Path: stories.radio.puzzles.tune
class Translations$stories$radio$puzzles$tune$fr with PuzzleText {
  Translations$stories$radio$puzzles$tune$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Règle les trois molettes sur les valeurs du manuel. Chaque molette avance d’un cran et entraîne celle de droite ; la dernière tourne seule. Après 3, on revient à 0.'
  @override
  String get prompt => 'Règle les trois molettes sur les valeurs du manuel. Chaque molette avance d’un cran et entraîne celle de droite ; la dernière tourne seule. Après 3, on revient à 0.';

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

  /// fr: 'Règle les trois molettes d’après le bulletin de nuit. Elles sont reliées comme sur l’émetteur : chaque molette entraîne celle de droite, et après 3, on revient à 0.'
  @override
  String get prompt => 'Règle les trois molettes d’après le bulletin de nuit. Elles sont reliées comme sur l’émetteur : chaque molette entraîne celle de droite, et après 3, on revient à 0.';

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

  /// fr: 'Sur la copie, la voix ressemble à plusieurs personnes à la fois. Demande à la technicienne d’où elle vient.'
  @override
  String get prompt => 'Sur la copie, la voix ressemble à plusieurs personnes à la fois. Demande à la technicienne d’où elle vient.';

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
    '« Les quatre garçons ont lu les bulletins à tour de rôle. Sur la copie, ils prennent tous leur souffle au même instant. »',
    '« J’ai réutilisé la même bande. À chaque passage, on entendait encore un peu de la prise d’avant. »',
    '« On lui avait promis qu’il pourrait dire son nom à l’antenne. Il avait répété toute la journée. Je l’ai entendu le murmurer dans l’escalier, en repartant. »',
  ];
}

// Path: stories.radio.puzzles.curfew
class Translations$stories$radio$puzzles$curfew$fr with PuzzleText {
  Translations$stories$radio$puzzles$curfew$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La technicienne était à la console le soir de la première émission. Rapproche son récit de l’ordre d’appel de la plaque. Pourquoi Adrian n’a-t-il pas parlé ?'
  @override
  String get prompt => 'La technicienne était à la console le soir de la première émission. Rapproche son récit de l’ordre d’appel de la plaque. Pourquoi Adrian n’a-t-il pas parlé ?';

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
    '« La fille de l’inventaire. Elle lui a tendu le micro dès le dernier appel du studio. Le voyant venait de s’éteindre. »',
    '« Quatre prénoms. Puis on entend le premier coup de minuit, tout près du micro. La cire a continué à tourner. »',
    '« À minuit pile. Le dernier appel de la soirée, c’était toujours le studio. »',
  ];
}

// Path: stories.radio.puzzles.patch
class Translations$stories$radio$puzzles$patch$fr with PuzzleText {
  Translations$stories$radio$puzzles$patch$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Bascule les relais pour que la conversation passe par les trois lignes, dans l’ordre du cahier, avant d’arriver aux écouteurs.'
  @override
  String get prompt => 'Bascule les relais pour que la conversation passe par les trois lignes, dans l’ordre du cahier, avant d’arriver aux écouteurs.';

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

  /// fr: 'Indique la durée, en secondes, des trois silences entre les impulsions, dans le sens de lecture du disque.'
  @override
  String get prompt => 'Indique la durée, en secondes, des trois silences entre les impulsions, dans le sens de lecture du disque.';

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

  /// fr: 'Le casque capte trois postes côtiers. Écoute leur indicatif, puis rappelle celui qui veillait sur les enfants. Le voyant clignote à chaque impulsion.'
  @override
  String get prompt => 'Le casque capte trois postes côtiers. Écoute leur indicatif, puis rappelle celui qui veillait sur les enfants. Le voyant clignote à chaque impulsion.';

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

  /// fr: 'Les portes de sortie n’ont de poignée que du côté de la rue. Sur un guéridon, un bouquet en papier attend quelqu’un.'
  @override
  String get description => 'Les portes de sortie n’ont de poignée que du côté de la rue. Sur un guéridon, un bouquet en papier attend quelqu’un.';
}

// Path: stories.stage.rooms.dressingRoom
class Translations$stories$stage$rooms$dressingRoom$fr with RoomText {
  Translations$stories$stage$rooms$dressingRoom$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Loge de la doublure'
  @override
  String get name => 'Loge de la doublure';

  /// fr: 'L’ampoule du miroir est encore chaude. Ton costume de Lune a été repris plusieurs fois aux épaules.'
  @override
  String get description => 'L’ampoule du miroir est encore chaude. Ton costume de Lune a été repris plusieurs fois aux épaules.';
}

// Path: stories.stage.rooms.stage
class Translations$stories$stage$rooms$stage$fr with RoomText {
  Translations$stories$stage$rooms$stage$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Plateau des astres'
  @override
  String get name => 'Plateau des astres';

  /// fr: 'Une lune en contreplaqué pend au-dessus d’une ville en carton. Dans la poussière, les traces de deux petits souliers.'
  @override
  String get description => 'Une lune en contreplaqué pend au-dessus d’une ville en carton. Dans la poussière, les traces de deux petits souliers.';
}

// Path: stories.stage.rooms.flyLoft
class Translations$stories$stage$rooms$flyLoft$fr with RoomText {
  Translations$stories$stage$rooms$flyLoft$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Passerelle des cintres'
  @override
  String get name => 'Passerelle des cintres';

  /// fr: 'Trois lampes de poursuite pendent au-dessus du vide, reliées par des fils de cuivre. Un courant d’air les fait chanter.'
  @override
  String get description => 'Trois lampes de poursuite pendent au-dessus du vide, reliées par des fils de cuivre. Un courant d’air les fait chanter.';
}

// Path: stories.stage.rooms.pit
class Translations$stories$stage$rooms$pit$fr with RoomText {
  Translations$stories$stage$rooms$pit$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Fosse des musiciens'
  @override
  String get name => 'Fosse des musiciens';

  /// fr: 'Le piano mécanique est ouvert. Sur chaque touche est posé un doigt de gant vide.'
  @override
  String get description => 'Le piano mécanique est ouvert. Sur chaque touche est posé un doigt de gant vide.';
}

// Path: stories.stage.rooms.curtainCall
class Translations$stories$stage$rooms$curtainCall$fr with RoomText {
  Translations$stories$stage$rooms$curtainCall$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Plateau · le dernier salut'
  @override
  String get name => 'Plateau · le dernier salut';

  /// fr: 'La salle s’est remplie de silhouettes immobiles. Au centre de la scène, le Masque porte ton costume.'
  @override
  String get description => 'La salle s’est remplie de silhouettes immobiles. Au centre de la scène, le Masque porte ton costume.';
}

// Path: stories.stage.rooms.modelShop
class Translations$stories$stage$rooms$modelShop$fr with RoomText {
  Translations$stories$stage$rooms$modelShop$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Atelier des maquettes · la première'
  @override
  String get name => 'Atelier des maquettes · la première';

  /// fr: 'Derrière la toile peinte, c’est le soir de la première. Les façades de la maquette tiennent dans ta paume. Au dernier rang du petit théâtre, une spectatrice minuscule s’est retournée.'
  @override
  String get description =>
      'Derrière la toile peinte, c’est le soir de la première. Les façades de la maquette tiennent dans ta paume. Au dernier rang du petit théâtre, une spectatrice minuscule s’est retournée.';
}

// Path: stories.stage.rooms.seamstress
class Translations$stories$stage$rooms$seamstress$fr with RoomText {
  Translations$stories$stage$rooms$seamstress$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Atelier de couture · la première'
  @override
  String get name => 'Atelier de couture · la première';

  /// fr: 'Sous la table de coupe, un dé à coudre bascule d’un côté puis de l’autre. La couturière continue de coudre pendant que tu lui parles.'
  @override
  String get description => 'Sous la table de coupe, un dé à coudre bascule d’un côté puis de l’autre. La couturière continue de coudre pendant que tu lui parles.';
}

// Path: stories.stage.rooms.soundBooth
class Translations$stories$stage$rooms$soundBooth$fr with RoomText {
  Translations$stories$stage$rooms$soundBooth$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Cabine des bruits · la première'
  @override
  String get name => 'Cabine des bruits · la première';

  /// fr: 'Un rideau matelassé étouffe le bruit des coulisses. Sous une plaque de tonnerre, une boîte de cailloux.'
  @override
  String get description => 'Un rideau matelassé étouffe le bruit des coulisses. Sous une plaque de tonnerre, une boîte de cailloux.';
}

// Path: stories.stage.rooms.rehearsal
class Translations$stories$stage$rooms$rehearsal$fr with RoomText {
  Translations$stories$stage$rooms$rehearsal$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Studio de danse · la première'
  @override
  String get name => 'Studio de danse · la première';

  /// fr: 'Une ligne blanche partage le parquet devant le grand miroir. Des chaussures d’enfant sont restées de ton côté.'
  @override
  String get description => 'Une ligne blanche partage le parquet devant le grand miroir. Des chaussures d’enfant sont restées de ton côté.';
}

// Path: stories.stage.discoveries.bill
class Translations$stories$stage$discoveries$bill$fr with DiscoveryText {
  Translations$stories$stage$discoveries$bill$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Lire l’affiche'
  @override
  String get name => 'Lire l’affiche';

  /// fr: 'L’affiche'
  @override
  String? get target => 'L’affiche';

  /// fr: '« L’aube réveille l’oiseau. L’oiseau réveille le roi. Le roi appelle la nuit. » Un machiniste a souligné les trois personnages. Au pied de l’affiche, tu ramasses un des petits aimants qui la tenaient.'
  @override
  String get text =>
      '« L’aube réveille l’oiseau. L’oiseau réveille le roi. Le roi appelle la nuit. » Un machiniste a souligné les trois personnages. Au pied de l’affiche, tu ramasses un des petits aimants qui la tenaient.';
}

// Path: stories.stage.discoveries.bouquet
class Translations$stories$stage$discoveries$bouquet$fr with DiscoveryText {
  Translations$stories$stage$discoveries$bouquet$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le bouquet en papier'
  @override
  String get name => 'Le bouquet en papier';

  /// fr: 'Un bouquet de fleurs en papier, plié avec soin. Le ruban attendait une carte, mais quelqu’un l’a détachée.'
  @override
  String get text => 'Un bouquet de fleurs en papier, plié avec soin. Le ruban attendait une carte, mais quelqu’un l’a détachée.';
}

// Path: stories.stage.discoveries.stub
class Translations$stories$stage$discoveries$stub$fr with DiscoveryText {
  Translations$stories$stage$discoveries$stub$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La souche de billet'
  @override
  String get name => 'La souche de billet';

  /// fr: 'À ton arrivée, le vestiaire t’a rendu la moitié de ton billet. Elle porte un soleil et le mot « doublure ».'
  @override
  String get text => 'À ton arrivée, le vestiaire t’a rendu la moitié de ton billet. Elle porte un soleil et le mot « doublure ».';
}

// Path: stories.stage.discoveries.cloak
class Translations$stories$stage$discoveries$cloak$fr with DiscoveryText {
  Translations$stories$stage$discoveries$cloak$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le manteau du crochet'
  @override
  String get name => 'Le manteau du crochet';

  /// fr: 'Au dernier crochet du vestiaire pend un manteau d’enfant que personne n’a réclamé. Son jeton porte le numéro 5. Dans la poche, une bobine de fil rouge à moitié dévidée.'
  @override
  String get text => 'Au dernier crochet du vestiaire pend un manteau d’enfant que personne n’a réclamé. Son jeton porte le numéro 5. Dans la poche, une bobine de fil rouge à moitié dévidée.';
}

// Path: stories.stage.discoveries.voice
class Translations$stories$stage$discoveries$voice$fr with DiscoveryText {
  Translations$stories$stage$discoveries$voice$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler à la guichetière'
  @override
  String get name => 'Parler à la guichetière';

  /// fr: 'La guichetière parle de Lise au présent, comme d’une collègue partie en tournée. Elle se souvient des fleurs en papier que Lise cousait dans ses doublures.'
  @override
  String get text => 'La guichetière parle de Lise au présent, comme d’une collègue partie en tournée. Elle se souvient des fleurs en papier que Lise cousait dans ses doublures.';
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

  /// fr: 'Les trois coups'
  @override
  String get name => 'Les trois coups';

  /// fr: 'Tu frappes les trois coups et annonces les entrées. Derrière le velours, le régisseur lève le rideau.'
  @override
  String get text => 'Tu frappes les trois coups et annonces les entrées. Derrière le velours, le régisseur lève le rideau.';

  /// fr: 'Le régisseur attend les trois personnages soulignés sur l’affiche du foyer.'
  @override
  String? get hint => 'Le régisseur attend les trois personnages soulignés sur l’affiche du foyer.';
}

// Path: stories.stage.discoveries.moon
class Translations$stories$stage$discoveries$moon$fr with DiscoveryText {
  Translations$stories$stage$discoveries$moon$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La poche du costume'
  @override
  String get name => 'La poche du costume';

  /// fr: 'Dans la poche du costume, l’autre moitié d’un billet, marquée d’une lune. La déchirure semble correspondre à la tienne.'
  @override
  String get text => 'Dans la poche du costume, l’autre moitié d’un billet, marquée d’une lune. La déchirure semble correspondre à la tienne.';
}

// Path: stories.stage.discoveries.chalk
class Translations$stories$stage$discoveries$chalk$fr with DiscoveryText {
  Translations$stories$stage$discoveries$chalk$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le pot de blanc'
  @override
  String get name => 'Le pot de blanc';

  /// fr: 'Un pot de blanc de scène. Les comédiens s’en servent pour marquer leurs places au sol.'
  @override
  String get text => 'Un pot de blanc de scène. Les comédiens s’en servent pour marquer leurs places au sol.';
}

// Path: stories.stage.discoveries.hem
class Translations$stories$stage$discoveries$hem$fr with DiscoveryText {
  Translations$stories$stage$discoveries$hem$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le revers brodé'
  @override
  String get name => 'Le revers brodé';

  /// fr: 'Par l’accroc, l’aimant attrape le dé d’acier. Lise y avait caché une minuscule fleur de papier. Sur chaque pétale, quelqu’un a écrit « Reviens ».'
  @override
  String get text => 'Par l’accroc, l’aimant attrape le dé d’acier. Lise y avait caché une minuscule fleur de papier. Sur chaque pétale, quelqu’un a écrit « Reviens ».';

  /// fr: 'Un dé d’acier a glissé dans la doublure. L’accroc est trop étroit pour tes doigts.'
  @override
  String? get hint => 'Un dé d’acier a glissé dans la doublure. L’accroc est trop étroit pour tes doigts.';
}

// Path: stories.stage.discoveries.mirror
class Translations$stories$stage$discoveries$mirror$fr with DiscoveryText {
  Translations$stories$stage$discoveries$mirror$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les notes au miroir'
  @override
  String get name => 'Les notes au miroir';

  /// fr: 'Au miroir, une note de Lise : « Face à mon reflet, je lève la main droite quand il lève la gauche. Au centre, nous saluons ensemble. » Un lacet de rechange pend au cadre.'
  @override
  String get text => 'Au miroir, une note de Lise : « Face à mon reflet, je lève la main droite quand il lève la gauche. Au centre, nous saluons ensemble. » Un lacet de rechange pend au cadre.';
}

// Path: stories.stage.discoveries.lift
class Translations$stories$stage$discoveries$lift$fr with DiscoveryText {
  Translations$stories$stage$discoveries$lift$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tourniquet de régie'
  @override
  String get name => 'Le tourniquet de régie';

  /// fr: 'Le machiniste examine le billet recollé, tamponné « doublure », et déroule pour toi l’échelle des cintres.'
  @override
  String get text => 'Le machiniste examine le billet recollé, tamponné « doublure », et déroule pour toi l’échelle des cintres.';

  /// fr: 'Le machiniste retient l’échelle. « Je veux voir le tampon en entier. On m’a déjà fait le coup. »'
  @override
  String? get hint => 'Le machiniste retient l’échelle. « Je veux voir le tampon en entier. On m’a déjà fait le coup. »';
}

// Path: stories.stage.discoveries.marks
class Translations$stories$stage$discoveries$marks$fr with DiscoveryText {
  Translations$stories$stage$discoveries$marks$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les marques au sol'
  @override
  String get name => 'Les marques au sol';

  /// fr: 'Sous le blanc, d’anciennes marques réapparaissent au sol, avec un numéro de rangée pour chaque rôle : la Lune au 2, l’Oiseau au 5, le Roi au 3.'
  @override
  String get text => 'Sous le blanc, d’anciennes marques réapparaissent au sol, avec un numéro de rangée pour chaque rôle : la Lune au 2, l’Oiseau au 5, le Roi au 3.';

  /// fr: 'Là où les comédiens posaient les pieds, il reste trois petits traits de craie presque effacés.'
  @override
  String? get hint => 'Là où les comédiens posaient les pieds, il reste trois petits traits de craie presque effacés.';
}

// Path: stories.stage.discoveries.score
class Translations$stories$stage$discoveries$score$fr with DiscoveryText {
  Translations$stories$stage$discoveries$score$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le pupitre fermé'
  @override
  String get name => 'Le pupitre fermé';

  /// fr: 'Le pupitre s’ouvre. Dans le livret de régie, une ligne est soulignée : « Au salut, seul le centre reste allumé. »'
  @override
  String get text => 'Le pupitre s’ouvre. Dans le livret de régie, une ligne est soulignée : « Au salut, seul le centre reste allumé. »';

  /// fr: 'Les rangées du pupitre correspondent aux marques au sol.'
  @override
  String? get hint => 'Les rangées du pupitre correspondent aux marques au sol.';
}

// Path: stories.stage.discoveries.threshold
class Translations$stories$stage$discoveries$threshold$fr with DiscoveryText {
  Translations$stories$stage$discoveries$threshold$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le décor derrière la toile'
  @override
  String get name => 'Le décor derrière la toile';

  /// fr: 'De l’autre côté de la toile peinte, le public s’installe. C’est le soir de la première.'
  @override
  String get text => 'De l’autre côté de la toile peinte, le public s’installe. C’est le soir de la première.';

  /// fr: 'Fais d’abord réapparaître les marques au sol.'
  @override
  String? get hint => 'Fais d’abord réapparaître les marques au sol.';
}

// Path: stories.stage.discoveries.diagram
class Translations$stories$stage$discoveries$diagram$fr with DiscoveryText {
  Translations$stories$stage$discoveries$diagram$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le schéma des lampes'
  @override
  String get name => 'Le schéma des lampes';

  /// fr: 'Au mur, le plan des trois lampes de poursuite et la consigne du jour, au crayon rouge : « Répétition dans le noir complet ».'
  @override
  String get text => 'Au mur, le plan des trois lampes de poursuite et la consigne du jour, au crayon rouge : « Répétition dans le noir complet ».';
}

// Path: stories.stage.discoveries.practice
class Translations$stories$stage$discoveries$practice$fr with DiscoveryText {
  Translations$stories$stage$discoveries$practice$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Répéter le noir'
  @override
  String get name => 'Répéter le noir';

  /// fr: 'Les trois leviers'
  @override
  String? get target => 'Les trois leviers';

  /// fr: 'Le noir se fait. Dans l’obscurité, une lueur dessine l’escalier qui descend à la fosse.'
  @override
  String get text => 'Le noir se fait. Dans l’obscurité, une lueur dessine l’escalier qui descend à la fosse.';

  /// fr: 'Le plan des lampes est affiché au mur des cintres.'
  @override
  String? get hint => 'Le plan des lampes est affiché au mur des cintres.';
}

// Path: stories.stage.discoveries.reed
class Translations$stories$stage$discoveries$reed$fr with DiscoveryText {
  Translations$stories$stage$discoveries$reed$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La sourdine'
  @override
  String get name => 'La sourdine';

  /// fr: 'Entre les cordes du piano, une sourdine en feutre. Une étiquette y est épinglée : « SALUT ».'
  @override
  String get text => 'Entre les cordes du piano, une sourdine en feutre. Une étiquette y est épinglée : « SALUT ».';
}

// Path: stories.stage.discoveries.piano
class Translations$stories$stage$discoveries$piano$fr with DiscoveryText {
  Translations$stories$stage$discoveries$piano$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le piano qui applaudit'
  @override
  String get name => 'Le piano qui applaudit';

  /// fr: 'Le piano'
  @override
  String? get target => 'Le piano';

  /// fr: 'La sourdine étouffe les applaudissements du piano. Dans le silence, tu entends des pas monter sur la scène pour saluer.'
  @override
  String get text => 'La sourdine étouffe les applaudissements du piano. Dans le silence, tu entends des pas monter sur la scène pour saluer.';

  /// fr: 'Il faudrait de quoi étouffer les cordes.'
  @override
  String? get hint => 'Il faudrait de quoi étouffer les cordes.';
}

// Path: stories.stage.discoveries.lise
class Translations$stories$stage$discoveries$lise$fr with DiscoveryText {
  Translations$stories$stage$discoveries$lise$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le cahier de Lise'
  @override
  String get name => 'Le cahier de Lise';

  /// fr: 'Le cahier de Lise, ouvert sur le pupitre : « N’ayez pas honte d’applaudir quand vous avez peur. Moi aussi, j’applaudis pour savoir si j’ai encore des mains. » La suite est de ta propre écriture.'
  @override
  String get text =>
      'Le cahier de Lise, ouvert sur le pupitre : « N’ayez pas honte d’applaudir quand vous avez peur. Moi aussi, j’applaudis pour savoir si j’ai encore des mains. » La suite est de ta propre écriture.';
}

// Path: stories.stage.discoveries.bench
class Translations$stories$stage$discoveries$bench$fr with DiscoveryText {
  Translations$stories$stage$discoveries$bench$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le tabouret de l’accompagnateur'
  @override
  String get name => 'Le tabouret de l’accompagnateur';

  /// fr: 'Sous le coussin du tabouret, une feuille d’écolier. Quelqu’un a compté les marches de l’escalier de scène, treize, et dessiné un bonhomme qui tombe à la neuvième. En bas : « Je l’ai vu tomber. Personne ne me l’a demandé. »'
  @override
  String get text =>
      'Sous le coussin du tabouret, une feuille d’écolier. Quelqu’un a compté les marches de l’escalier de scène, treize, et dessiné un bonhomme qui tombe à la neuvième. En bas : « Je l’ai vu tomber. Personne ne me l’a demandé. »';
}

// Path: stories.stage.discoveries.final
class Translations$stories$stage$discoveries$final$fr with DiscoveryText {
  Translations$stories$stage$discoveries$final$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Prendre la poursuite'
  @override
  String get name => 'Prendre la poursuite';

  /// fr: 'Il ne reste qu’un rond de lumière, au centre. Le Masque enjambe les fleurs de Lise et s’incline devant toi. Dans le miroir, ton reflet salue déjà.'
  @override
  String get text => 'Il ne reste qu’un rond de lumière, au centre. Le Masque enjambe les fleurs de Lise et s’incline devant toi. Dans le miroir, ton reflet salue déjà.';

  /// fr: 'Le livret enfermé dans le pupitre de la scène donne l’éclairage du salut.'
  @override
  String? get hint => 'Le livret enfermé dans le pupitre de la scène donne l’éclairage du salut.';
}

// Path: stories.stage.discoveries.tribute
class Translations$stories$stage$discoveries$tribute$fr with DiscoveryText {
  Translations$stories$stage$discoveries$tribute$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Offrir le bouquet'
  @override
  String get name => 'Offrir le bouquet';

  /// fr: 'La marque au sol'
  @override
  String? get target => 'La marque au sol';

  /// fr: 'Tu poses le bouquet sur la marque de Lise, là où elle aurait dû saluer. Le Masque s’arrête net. Il vole les rôles laissés dans l’ombre, pas un salut qui a déjà reçu ses fleurs.'
  @override
  String get text => 'Tu poses le bouquet sur la marque de Lise, là où elle aurait dû saluer. Le Masque s’arrête net. Il vole les rôles laissés dans l’ombre, pas un salut qui a déjà reçu ses fleurs.';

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

  /// fr: 'Le théâtre miniature'
  @override
  String? get target => 'Le théâtre miniature';

  /// fr: 'Tu allumes les deux lampes des coulisses miniatures. Leurs ombres se rejoignent sur une porte minuscule, découpée dans le décor. Tu glisses l’ongle dans la fente : derrière, quelqu’un tire une aiguille.'
  @override
  String get text =>
      'Tu allumes les deux lampes des coulisses miniatures. Leurs ombres se rejoignent sur une porte minuscule, découpée dans le décor. Tu glisses l’ongle dans la fente : derrière, quelqu’un tire une aiguille.';
}

// Path: stories.stage.discoveries.cast
class Translations$stories$stage$discoveries$cast$fr with DiscoveryText {
  Translations$stories$stage$discoveries$cast$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le registre des emplois'
  @override
  String get name => 'Le registre des emplois';

  /// fr: 'Le registre des costumes : la Lune en argent, l’Oiseau en or, le Roi en cuivre.'
  @override
  String get text => 'Le registre des costumes : la Lune en argent, l’Oiseau en or, le Roi en cuivre.';
}

// Path: stories.stage.discoveries.audience
class Translations$stories$stage$discoveries$audience$fr with DiscoveryText {
  Translations$stories$stage$discoveries$audience$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La boîte des figurines'
  @override
  String get name => 'La boîte des figurines';

  /// fr: 'Dans la boîte des figurines, une seule est rangée à part : un garçon plus petit que les autres, les mains déjà jointes pour applaudir. Son socle porte une date, le soir de ta générale.'
  @override
  String get text =>
      'Dans la boîte des figurines, une seule est rangée à part : un garçon plus petit que les autres, les mains déjà jointes pour applaudir. Son socle porte une date, le soir de ta générale.';
}

// Path: stories.stage.discoveries.seam
class Translations$stories$stage$discoveries$seam$fr with DiscoveryText {
  Translations$stories$stage$discoveries$seam$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Écouter la couturière'
  @override
  String get name => 'Écouter la couturière';

  /// fr: 'Le soir de la première, la couturière entendait Lise répéter dans sa loge, alors que la salle voyait déjà la Lune entrer en scène. Quelqu’un d’autre avait pris son entrée. Lise avait laissé sa feuille de bruitages à la cabine des bruits.'
  @override
  String get text =>
      'Le soir de la première, la couturière entendait Lise répéter dans sa loge, alors que la salle voyait déjà la Lune entrer en scène. Quelqu’un d’autre avait pris son entrée. Lise avait laissé sa feuille de bruitages à la cabine des bruits.';
}

// Path: stories.stage.discoveries.lining
class Translations$stories$stage$discoveries$lining$fr with DiscoveryText {
  Translations$stories$stage$discoveries$lining$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le nuancier cousu'
  @override
  String get name => 'Le nuancier cousu';

  /// fr: 'Le nuancier de la couturière : l’argent est doublé de lin, le cuivre de soie, l’or de laine. Sur la table, trois ourlets attendent, de gauche à droite : le Roi, l’Oiseau, la Lune.'
  @override
  String get text =>
      'Le nuancier de la couturière : l’argent est doublé de lin, le cuivre de soie, l’or de laine. Sur la table, trois ourlets attendent, de gauche à droite : le Roi, l’Oiseau, la Lune.';
}

// Path: stories.stage.discoveries.coat
class Translations$stories$stage$discoveries$coat$fr with DiscoveryText {
  Translations$stories$stage$discoveries$coat$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Monter les doublures'
  @override
  String get name => 'Monter les doublures';

  /// fr: 'Le manteau sur le mannequin'
  @override
  String? get target => 'Le manteau sur le mannequin';

  /// fr: 'Tu couds les trois doublures dans le manteau de répétition. À l’envers du tissu, une couture dessine les pas de Lise.'
  @override
  String get text => 'Tu couds les trois doublures dans le manteau de répétition. À l’envers du tissu, une couture dessine les pas de Lise.';

  /// fr: 'Le registre des costumes donne la couleur de chaque rôle, le nuancier la doublure de chaque couleur.'
  @override
  String? get hint => 'Le registre des costumes donne la couleur de chaque rôle, le nuancier la doublure de chaque couleur.';
}

// Path: stories.stage.discoveries.foley
class Translations$stories$stage$discoveries$foley$fr with DiscoveryText {
  Translations$stories$stage$discoveries$foley$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Les accessoires de l’orage'
  @override
  String get name => 'Les accessoires de l’orage';

  /// fr: 'Du sable pour la pluie, une plaque souple pour le tonnerre, des cailloux pour les pas. La feuille de Lise dit : « l’averse, quelqu’un s’approche, le ciel éclate, les pas s’éloignent ».'
  @override
  String get text =>
      'Du sable pour la pluie, une plaque souple pour le tonnerre, des cailloux pour les pas. La feuille de Lise dit : « l’averse, quelqu’un s’approche, le ciel éclate, les pas s’éloignent ».';
}

// Path: stories.stage.discoveries.cue
class Translations$stories$stage$discoveries$cue$fr with DiscoveryText {
  Translations$stories$stage$discoveries$cue$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Jouer le bruitage'
  @override
  String get name => 'Jouer le bruitage';

  /// fr: 'Le pupitre de bruitage'
  @override
  String? get target => 'Le pupitre de bruitage';

  /// fr: 'L’orage passe dans les haut-parleurs. Aux derniers pas, la porte du studio de danse s’entrouvre.'
  @override
  String get text => 'L’orage passe dans les haut-parleurs. Aux derniers pas, la porte du studio de danse s’entrouvre.';

  /// fr: 'La feuille de Lise donne l’ordre des bruits.'
  @override
  String? get hint => 'La feuille de Lise donne l’ordre des bruits.';
}

// Path: stories.stage.discoveries.steps
class Translations$stories$stage$discoveries$steps$fr with DiscoveryText {
  Translations$stories$stage$discoveries$steps$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La leçon au parquet'
  @override
  String get name => 'La leçon au parquet';

  /// fr: 'Sur le miroir, Lise a noté ce que fait son reflet pendant son entrée : cour, salut, jardin, jardin. Elle-même fait tout l’inverse, sauf le salut.'
  @override
  String get text => 'Sur le miroir, Lise a noté ce que fait son reflet pendant son entrée : cour, salut, jardin, jardin. Elle-même fait tout l’inverse, sauf le salut.';
}

// Path: stories.stage.discoveries.restore
class Translations$stories$stage$discoveries$restore$fr with DiscoveryText {
  Translations$stories$stage$discoveries$restore$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Endosser le rôle de Lise'
  @override
  String get name => 'Endosser le rôle de Lise';

  /// fr: 'Le grand miroir'
  @override
  String? get target => 'Le grand miroir';

  /// fr: 'Tu danses enfin l’entrée de Lise, dans le bon sens. Le vieux théâtre cesse de la retenir. Sur scène, le Masque vient de perdre tous les pas qu’il lui avait volés.'
  @override
  String get text => 'Tu danses enfin l’entrée de Lise, dans le bon sens. Le vieux théâtre cesse de la retenir. Sur scène, le Masque vient de perdre tous les pas qu’il lui avait volés.';

  /// fr: 'Il te faut le manteau de répétition et l’entrée notée sur le miroir du studio.'
  @override
  String? get hint => 'Il te faut le manteau de répétition et l’entrée notée sur le miroir du studio.';
}

// Path: stories.stage.discoveries.prompter
class Translations$stories$stage$discoveries$prompter$fr with DiscoveryText {
  Translations$stories$stage$discoveries$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Parler au souffleur'
  @override
  String get name => 'Parler au souffleur';

  /// fr: 'Au bord de la scène, près du trou du souffleur, un petit homme en chapeau melon suit un carnet du doigt. Sur la page : « La doublure. Le Masque. Dans la salle : quelqu’un. » Son doigt s’arrête, et il lève les yeux vers toi.'
  @override
  String get text =>
      'Au bord de la scène, près du trou du souffleur, un petit homme en chapeau melon suit un carnet du doigt. Sur la page : « La doublure. Le Masque. Dans la salle : quelqu’un. » Son doigt s’arrête, et il lève les yeux vers toi.';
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

  /// fr: 'Je garde sa loge comme elle l’a laissée. Si tu croises Lise, dis-lui que la recette a payé le chauffage.'
  @override
  String get greeting => 'Je garde sa loge comme elle l’a laissée. Si tu croises Lise, dis-lui que la recette a payé le chauffage.';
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

  /// fr: 'À ton tour, Billy. Si je vais à jardin, de quel côté va ton reflet ?'
  @override
  String get greeting => 'À ton tour, Billy. Si je vais à jardin, de quel côté va ton reflet ?';
}

// Path: stories.stage.witnesses.seam
class Translations$stories$stage$witnesses$seam$fr with WitnessText {
  Translations$stories$stage$witnesses$seam$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La couturière'
  @override
  String get name => 'La couturière';

  /// fr: 'Lise faisait ses ourlets de la main gauche. Montre-moi une doublure, je te dirai si elle est d’elle.'
  @override
  String get aside => 'Lise faisait ses ourlets de la main gauche. Montre-moi une doublure, je te dirai si elle est d’elle.';

  /// fr: 'J’entendais Lise répéter derrière cette porte. À la même seconde, la salle applaudissait la Lune.'
  @override
  String get greeting => 'J’entendais Lise répéter derrière cette porte. À la même seconde, la salle applaudissait la Lune.';
}

// Path: stories.stage.witnesses.prompter
class Translations$stories$stage$witnesses$prompter$fr with WitnessText {
  Translations$stories$stage$witnesses$prompter$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Le souffleur'
  @override
  String get name => 'Le souffleur';

  /// fr: 'Ce soir, la salle est pleine. Enfin… il reste un fauteuil. Je vous l’ai gardé.'
  @override
  String get aside => 'Ce soir, la salle est pleine. Enfin… il reste un fauteuil. Je vous l’ai gardé.';

  /// fr: 'Ne me cherchez pas dans le programme, un souffleur ne salue jamais. Billy connaît son rôle par cœur. C’est vous qui improvisez depuis le début, et franchement, ça se tient.'
  @override
  String get greeting => 'Ne me cherchez pas dans le programme, un souffleur ne salue jamais. Billy connaît son rôle par cœur. C’est vous qui improvisez depuis le début, et franchement, ça se tient.';
}

// Path: stories.stage.puzzles.bell
class Translations$stories$stage$puzzles$bell$fr with PuzzleText {
  Translations$stories$stage$puzzles$bell$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'Annonce les trois personnages qui entrent après l’aube, dans l’ordre de l’affiche.'
  @override
  String get prompt => 'Annonce les trois personnages qui entrent après l’aube, dans l’ordre de l’affiche.';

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

  /// fr: 'Règle chaque rangée sur la marque de son personnage.'
  @override
  String get prompt => 'Règle chaque rangée sur la marque de son personnage.';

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

  /// fr: 'Répétition : éteins les trois lampes. Chaque touche allume ou éteint sa lampe et celles d’à côté.'
  @override
  String get prompt => 'Répétition : éteins les trois lampes. Chaque touche allume ou éteint sa lampe et celles d’à côté.';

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

  /// fr: 'Reproduis l’éclairage du salut noté dans le livret. Chaque touche allume ou éteint sa lampe et celles d’à côté.'
  @override
  String get prompt => 'Reproduis l’éclairage du salut noté dans le livret. Chaque touche allume ou éteint sa lampe et celles d’à côté.';

  @override
  List<String> get labels => [
    'Jardin',
    'Centre',
    'Cour',
  ];
}

// Path: stories.stage.puzzles.seam
class Translations$stories$stage$puzzles$seam$fr with PuzzleText {
  Translations$stories$stage$puzzles$seam$fr.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// fr: 'La couturière était là le soir où Lise a disparu. Quel détail de son récit prouve que deux personnes jouaient la Lune ?'
  @override
  String get prompt => 'La couturière était là le soir où Lise a disparu. Quel détail de son récit prouve que deux personnes jouaient la Lune ?';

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

  /// fr: 'La guichetière a vu la Lune entrer ce soir-là. Compare son souvenir au récit de la couturière et à son nuancier.'
  @override
  String get prompt => 'La guichetière a vu la Lune entrer ce soir-là. Compare son souvenir au récit de la couturière et à son nuancier.';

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

  /// fr: 'Choisis les trois doublures dans l’ordre des ourlets sur la table.'
  @override
  String get prompt => 'Choisis les trois doublures dans l’ordre des ourlets sur la table.';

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

  /// fr: 'Reporte la feuille de Lise sur la partition des bruits : un accessoire par temps.'
  @override
  String get prompt => 'Reporte la feuille de Lise sur la partition des bruits : un accessoire par temps.';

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

  /// fr: 'Danse l’entrée de Lise. Le miroir montre les pas de son reflet : inverse jardin et cour, garde le salut.'
  @override
  String get prompt => 'Danse l’entrée de Lise. Le miroir montre les pas de son reflet : inverse jardin et cour, garde le salut.';

  @override
  List<String> get labels => [
    'Jardin',
    'Salut',
    'Cour',
  ];
}
