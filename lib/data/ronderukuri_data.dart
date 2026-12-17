class FactCheckItem {
  final String refId;
  final String claimFr;
  final String claimRn;
  final String categoryFr;
  final String categoryRn;
  final String verdict; // VRAI, FAUX, TROMPEUR, HORS_CONTEXTE, NON_VERIFIE
  final String explanationFr;
  final String explanationRn;
  final String sourceFr;
  final String sourceRn;
  final String date;

  const FactCheckItem({
    required this.refId,
    required this.claimFr,
    required this.claimRn,
    required this.categoryFr,
    required this.categoryRn,
    required this.verdict,
    required this.explanationFr,
    required this.explanationRn,
    required this.sourceFr,
    required this.sourceRn,
    required this.date,
  });
}

class RumorReport {
  final String refId;
  final String categoryFr;
  final String categoryRn;
  final String platform;
  final String province;
  final String description;
  final String statusFr;
  final String statusRn;
  final bool confidential;
  final String date;

  const RumorReport({
    required this.refId,
    required this.categoryFr,
    required this.categoryRn,
    required this.platform,
    required this.province,
    required this.description,
    required this.statusFr,
    required this.statusRn,
    required this.confidential,
    required this.date,
  });
}

class MediaModule {
  final int number;
  final String titleFr;
  final String titleRn;
  final String summaryFr;
  final String summaryRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const MediaModule({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.summaryFr,
    required this.summaryRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

class MediaQuiz {
  final String questionFr;
  final String questionRn;
  final List<String> optionsFr;
  final List<String> optionsRn;
  final int correctIndex;
  final String explanationFr;
  final String explanationRn;

  const MediaQuiz({
    required this.questionFr,
    required this.questionRn,
    required this.optionsFr,
    required this.optionsRn,
    required this.correctIndex,
    required this.explanationFr,
    required this.explanationRn,
  });
}

const List<FactCheckItem> publishedFactChecks = [
  FactCheckItem(
    refId: 'UKURI-2026-000101',
    claimFr: 'Un message WhatsApp annonce une bourse d’études complète demandant de payer des frais d’inscription par transfert mobile.',
    claimRn: 'Ubutumwa bwo kuri WhatsApp buvuga bourse y’ishure busaba kubanza gutanga amahera y’ukwiyandikisha.',
    categoryFr: 'Fausse bourse d’études',
    categoryRn: 'Bourse y’ishure y’ibinyoma',
    verdict: 'FAUX',
    explanationFr: 'Les programmes officiels de bourses ne demandent jamais de paiement via un numéro privé. L’annonce contenait un lien non officiel.',
    explanationRn: 'Ama bourse yemewe ntiyigera asaba amahera arungitswe ku nomero y’umuntu ku giti ciwe.',
    sourceFr: 'Vérification auprès du site officiel du programme et du ministère compétent.',
    sourceRn: 'Ivyemejwe n’ubushikiranganji n’urubuga rwemewe.',
    date: '12 déc. 2026',
  ),
  FactCheckItem(
    refId: 'UKURI-2026-000108',
    claimFr: 'Une vidéo virale d’inondations est présentée comme ayant été filmée hier à Bujumbura.',
    claimRn: 'Isanamu y’imyuzure iriko irakwirakwizwa ngo yafashwe ejo i Bujumbura.',
    categoryFr: 'Image ou vidéo suspecte',
    categoryRn: 'Isanamu irimwo amakenga',
    verdict: 'HORS_CONTEXTE',
    explanationFr: 'La recherche inversée d’images montre que cette vidéo date de 2023 et a été filmée dans un autre pays d’Afrique de l’Est.',
    explanationRn: 'Iyo sanamu ni iya kera (2023) kandi yafatiwe mu kindi gihugu.',
    sourceFr: 'Archives vidéo et vérification par les Jeunes Détectives de l’Info.',
    sourceRn: 'Iperereza ry’aba Jeunes Détectives de l’Info.',
    date: '14 déc. 2026',
  ),
  FactCheckItem(
    refId: 'UKURI-2026-000115',
    claimFr: 'Un message affirme qu’une ONG recrute 500 agents communautaires avec un salaire élevé via un formulaire non sécurisé.',
    claimRn: 'Ubutumwa buvuga ko ishirahamwe ririko rirondera abakozi 500 biciye kuri lien itazwi.',
    categoryFr: 'Fausse offre d’emploi',
    categoryRn: 'Akazi k’ibinyoma',
    verdict: 'TROMPEUR',
    explanationFr: 'L’ONG mentionnée existe réellement, mais elle n’a publié aucun recrutement sur les réseaux sociaux. Méfiez-vous des formulaires demandant vos données personnelles.',
    explanationRn: 'Iryo shirahamwe rirabaho koko, ariko ntiryariko riratanga akazi kuri iyo lien.',
    sourceFr: 'Communiqué officiel de l’organisation.',
    sourceRn: 'Itangazo ryemewe ry’ishirahamwe.',
    date: '15 déc. 2026',
  ),
  FactCheckItem(
    refId: 'UKURI-2026-000122',
    claimFr: 'Une rumeur annonce la fermeture soudaine des marchés dans une commune rurale.',
    claimRn: 'Ibihuha bivuga ko amasoko yugajwe mu komine imwe.',
    categoryFr: 'Rumeur / Crise',
    categoryRn: 'Ibihuha',
    verdict: 'NON_VERIFIE',
    explanationFr: 'Aucune source officielle n’a encore confirmé ou démenti cette information. L’enquête est en cours par nos équipes locales.',
    explanationRn: 'Nta muvugizi wemewe aremeza canke ngo ahakane iyo nkuru. Iperereza rirabandanya.',
    sourceFr: 'Dossier en cours de vérification.',
    sourceRn: 'Biriko birasuzumwa.',
    date: '17 déc. 2026',
  ),
];

const List<RumorReport> initialReports = [
  RumorReport(
    refId: 'UKURI-2026-000125',
    categoryFr: 'Fausse bourse d’études',
    categoryRn: 'Bourse y’ibinyoma',
    platform: 'WhatsApp',
    province: 'Bujumbura Mairie',
    description: 'Message demandant 25 000 FBU pour valider une candidature de bourse.',
    statusFr: 'En cours de vérification',
    statusRn: 'Biriko birasuzumwa',
    confidential: true,
    date: '16 déc. 2026',
  ),
  RumorReport(
    refId: 'UKURI-2026-000124',
    categoryFr: 'Information sanitaire douteuse',
    categoryRn: 'Inkuru y’amagara irimwo amakenga',
    platform: 'Facebook',
    province: 'Gitega',
    description: 'Publication affirmant qu’une plante remplace tous les vaccins.',
    statusFr: 'Résultat publié',
    statusRn: 'Ibisubizo vyasohotse',
    confidential: false,
    date: '14 déc. 2026',
  ),
];

const List<MediaModule> mediaModules = [
  MediaModule(
    number: 1,
    titleFr: 'Comprendre la désinformation',
    titleRn: 'Gutahura ibinyoma n’ibihuha',
    summaryFr: 'Différence entre désinformation, mésinformation et malinformation.',
    summaryRn: 'Ibudasa hagati y’ibinyoma, ukwihenda no gusambura.',
    pointsFr: [
      'Désinformation : fausse information créée volontairement pour tromper.',
      'Mésinformation : fausse information partagée par erreur sans mauvaise intention.',
      'Malinformation : vraie information utilisée pour nuire (ex. vie privée).',
    ],
    pointsRn: [
      'Désinformation : ikinyoma gikozwe n’ibigirankana ngo abantu bihende.',
      'Mésinformation : inkuru y’ikinyoma isangiwe umuntu atabizi.',
      'Malinformation : inkuru ikoreshwa mu kugirira nabi abandi.',
    ],
  ),
  MediaModule(
    number: 2,
    titleFr: 'Vérifier une information',
    titleRn: 'Gusuzuma inkuru imbere yo kuyisangira',
    summaryFr: 'Les 4 réflexes : source, date, recoupement et origine.',
    summaryRn: 'Intambwe 4: aho iva, itariki, kugereranya n’isoko nyakuri.',
    pointsFr: [
      'Qui a publié l’information ? Est-ce une source officielle ou fiable ?',
      'Quand a-t-elle été publiée ? Est-ce une vieille nouvelle recyclée ?',
      'D’autres médias sérieux confirment-ils la même information ?',
    ],
    pointsRn: [
      'Ni nde yanditse iyo nkuru ? Mbega yizewe ?',
      'Yasohotse ryari ? Ntiyoba ari iya kera ?',
      'Abandi bamenyeshamakuru bemewe barayivuga ?',
    ],
  ),
  MediaModule(
    number: 3,
    titleFr: 'Vérifier les images et vidéos',
    titleRn: 'Gusuzuma amasanamu n’amafoto',
    summaryFr: 'Repérer les images anciennes ou sorties de leur contexte.',
    summaryRn: 'Kumenya amafoto ya kera canke yakuwe mu kindi gihugu.',
    pointsFr: [
      'Observez les détails : panneaux, météo, langue, vêtements, date visible.',
      'Utilisez la recherche inversée d’images (ex. TinEye, Google) quand vous avez Internet.',
      'Ne vous fiez jamais uniquement à la légende d’une vidéo WhatsApp.',
    ],
    pointsRn: [
      'Raba neza ibimenyetso: ivyapa, ururimi, impuzu n’itariki.',
      'Ntukemere amajambo yanditswe hejuru y’isanamu utabanje gusuzuma.',
    ],
  ),
  MediaModule(
    number: 4,
    titleFr: 'Détecter les fausses offres',
    titleRn: 'Kumenya akazi na bourse vy’ibinyoma',
    summaryFr: 'Fausses bourses, faux emplois, financements et fraudes numériques.',
    summaryRn: 'Kwirinda ababeshi basaba amahera ya bourse canke akazi.',
    pointsFr: [
      'Une vraie bourse ou un vrai emploi ne demande jamais de frais par transfert mobile privé.',
      'Méfiez-vous des messages urgents qui vous pressent d’agir immédiatement.',
      'Vérifiez toujours sur le site officiel de l’organisation.',
    ],
    pointsRn: [
      'Akazi nyako canke bourse ntiyigera isaba amahera kuri terefone y’umuntu.',
      'Irinda ubutumwa bukwihutisha ngo urungike amahera ubwo nyene.',
    ],
  ),
  MediaModule(
    number: 5,
    titleFr: 'Désinformation et santé',
    titleRn: 'Ibihuha mu vy’amagara y’abantu',
    summaryFr: 'Rumeurs sur les maladies, vaccins et remèdes miracles.',
    summaryRn: 'Kumenya amakuru y’ukuri ku ndwara n’incanco.',
    pointsFr: [
      'Suivez uniquement les recommandations des médecins et des autorités sanitaires.',
      'Méfiez-vous des « remèdes miracles » qui prétendent tout guérir.',
      'Une fausse information sanitaire peut mettre des vies en danger.',
    ],
    pointsRn: [
      'Kurikiza impanuro z’abaganga n’ubushikiranganji bw’amagara.',
      'Irinda imiti itazwi ivugwa ku mbuga ngurukanabumenyi.',
    ],
  ),
  MediaModule(
    number: 6,
    titleFr: 'Désinformation et paix',
    titleRn: 'Amahoro no kwirinda amajambo y’urwanko',
    summaryFr: 'Discours de haine, manipulations communautaires et crises.',
    summaryRn: 'Gukingira ubumwe bw’abanyagihugu mu bihe bigoye.',
    pointsFr: [
      'Ne partagez jamais un message qui incite à la haine ou à la violence.',
      'Pendant une crise, les rumeurs circulent vite : attendez une confirmation fiable.',
      'Partager la vérité protège toute la communauté.',
    ],
    pointsRn: [
      'Ntukigere usangira amajambo y’urwanko canke atera ubwoba.',
      'Gusangira ukuri gukingira umuryango n’igihugu cose.',
    ],
  ),
];

const List<MediaQuiz> mediaQuizzes = [
  MediaQuiz(
    questionFr: 'Vous recevez un message WhatsApp annonçant une bourse d’études avec des frais d’inscription à payer immédiatement. Que devez-vous faire ?',
    questionRn: 'Uronse ubutumwa bwo kuri WhatsApp buvuga bourse busaba kuriha amahera ubwo nyene. Wokora iki ?',
    optionsFr: [
      'Envoyer immédiatement l’argent.',
      'Partager le message avec tous mes amis.',
      'Vérifier l’annonce auprès de l’organisation officielle.',
      'Transmettre mes informations personnelles.',
    ],
    optionsRn: [
      'Kurungika amahera ubwo nyene.',
      'Gusangira ubutumwa n’abagenzi bose.',
      'Gusuzuma iyo nkuru ku ruganda rwemewe.',
      'Gutanga imwirondoro yanje.',
    ],
    correctIndex: 2,
    explanationFr: 'Vérifiez toujours auprès de la source officielle avant de payer ou de partager une annonce.',
    explanationRn: 'Banza usuzume ku masoko yemewe imbere yo gutanga amahera.',
  ),
  MediaQuiz(
    questionFr: 'Si une information n’a pas encore été vérifiée par l’équipe, quel statut doit-elle avoir ?',
    questionRn: 'Nimba inkuru itarasuzumwa ngo ibonekere ibimenyetso, itegerezwa kwitwa gute ?',
    optionsFr: [
      'Information vraie',
      'Information non vérifiée',
      'Information confirmée à partager vite',
    ],
    optionsRn: [
      'Inkuru y’ukuri',
      'Inkuru itarasuzumwa (Non vérifiée)',
      'Inkuru yo gusangira vuba',
    ],
    correctIndex: 1,
    explanationFr: 'Une information sans preuves suffisantes ne doit jamais être déclarée vraie ou fausse automatiquement.',
    explanationRn: 'Inkuru idafise ibimenyetso ntigomba gufatwa nk’ukuri canke ikinyoma.',
  ),
];
