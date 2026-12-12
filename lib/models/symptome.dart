class Symptome {
  final String nom;
  final String nomAffiche;
  final int poids;

  const Symptome({
    required this.nom,
    required this.nomAffiche,
    required this.poids,
  });
}

class Maladie {
  final String nom;
  final String description;
  final int seuilMin;
  final List<Symptome> symptomes;
  final List<String> traitements;
  final List<String> conseils;

  const Maladie({
    required this.nom,
    required this.description,
    required this.seuilMin,
    required this.symptomes,
    required this.traitements,
    required this.conseils,
  });
}

class ResultatAnalyse {
  final String maladie; // 'grippe', 'covid19', 'ambigu'
  final int scoreGrippe;
  final int scoreCovid;
  final String message;

  const ResultatAnalyse({
    required this.maladie,
    required this.scoreGrippe,
    required this.scoreCovid,
    required this.message,
  });
}
