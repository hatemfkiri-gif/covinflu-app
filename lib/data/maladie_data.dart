import '../models/symptome.dart';

class MaladieData {
  static const Maladie grippe = Maladie(
    nom: 'grippe',
    description:
        'Infection respiratoire virale caractérisée par une apparition brutale de fièvre et de douleurs corporelles.',
    seuilMin: 3,
    symptomes: [
      Symptome(nom: 'fievre', nomAffiche: 'Fièvre', poids: 3),
      Symptome(nom: 'douleurs_musculaires', nomAffiche: 'Douleurs musculaires', poids: 2),
      Symptome(nom: 'douleurs_articulaires', nomAffiche: 'Douleurs articulaires', poids: 2),
      Symptome(nom: 'maux_de_tete', nomAffiche: 'Maux de tête', poids: 2),
      Symptome(nom: 'fatigue', nomAffiche: 'Fatigue', poids: 2),
      Symptome(nom: 'toux_seche', nomAffiche: 'Toux sèche', poids: 2),
      Symptome(nom: 'gorge_irritee', nomAffiche: 'Gorge irritée', poids: 1),
      Symptome(nom: 'nez_qui_coule', nomAffiche: 'Nez qui coule', poids: 1),
    ],
    traitements: ['Repos', 'Hydratation', 'Antipyrétique', 'Antitussif'],
    conseils: [
      'Se reposer suffisamment',
      'Boire beaucoup d\'eau',
      'Éviter tout contact avec des personnes vulnérables',
      'Porter un masque',
    ],
  );

  static const Maladie covid19 = Maladie(
    nom: 'covid19',
    description:
        'Maladie infectieuse causée par le virus SARS-CoV-2 avec des symptômes respiratoires et généraux variés.',
    seuilMin: 3,
    symptomes: [
      Symptome(nom: 'fievre', nomAffiche: 'Fièvre', poids: 3),
      Symptome(nom: 'difficulte_respiratoire', nomAffiche: 'Difficulté respiratoire', poids: 3),
      Symptome(nom: 'perte_odorat_gout', nomAffiche: 'Perte de l\'odorat ou du goût', poids: 3),
      Symptome(nom: 'fatigue', nomAffiche: 'Fatigue', poids: 2),
      Symptome(nom: 'toux', nomAffiche: 'Toux', poids: 2),
      Symptome(nom: 'douleurs_musculaires', nomAffiche: 'Douleurs musculaires', poids: 2),
      Symptome(nom: 'maux_de_tete', nomAffiche: 'Maux de tête', poids: 2),
      Symptome(nom: 'frissons', nomAffiche: 'Frissons', poids: 2),
      Symptome(nom: 'mal_de_gorge', nomAffiche: 'Mal de gorge', poids: 1),
      Symptome(nom: 'nez_qui_coule', nomAffiche: 'Nez qui coule', poids: 1),
      Symptome(nom: 'eternuements', nomAffiche: 'Éternuements', poids: 1),
      Symptome(nom: 'diarrhee', nomAffiche: 'Diarrhée', poids: 1),
      Symptome(nom: 'vomissements', nomAffiche: 'Vomissements', poids: 1),
      Symptome(nom: 'douleurs_abdominales', nomAffiche: 'Douleurs abdominales', poids: 1),
      Symptome(nom: 'malaise', nomAffiche: 'Malaise général', poids: 2),
    ],
    traitements: ['Repos', 'Hydratation', 'Surveillance médicale', 'Traitement prescrit par médecin'],
    conseils: [
      'S\'isoler immédiatement',
      'Porter un masque',
      'Éviter tout contact',
      'Consulter un médecin si aggravation',
    ],
  );

  /// Liste unifiée de tous les symptômes affichés à l'utilisateur
  static List<Symptome> get tousSymptomes {
    final Map<String, Symptome> map = {};
    for (final s in grippe.symptomes) {
      map[s.nom] = s;
    }
    for (final s in covid19.symptomes) {
      map.putIfAbsent(s.nom, () => s);
    }
    return map.values.toList();
  }

  /// Calcule les scores et retourne le résultat
  static ResultatAnalyse analyser(List<String> symptomesSelectionnes) {
    int scoreGrippe = 0;
    int scoreCovid = 0;

    for (final s in grippe.symptomes) {
      if (symptomesSelectionnes.contains(s.nom)) {
        scoreGrippe += s.poids;
      }
    }

    for (final s in covid19.symptomes) {
      if (symptomesSelectionnes.contains(s.nom)) {
        scoreCovid += s.poids;
      }
    }

    final bool grippeSuffisant = scoreGrippe >= grippe.seuilMin;
    final bool covidSuffisant = scoreCovid >= covid19.seuilMin;

    if (!grippeSuffisant && !covidSuffisant) {
      return const ResultatAnalyse(
        maladie: 'ambigu',
        scoreGrippe: 0,
        scoreCovid: 0,
        message:
            'Les symptômes saisis ne permettent pas de conclure. Une consultation médicale est recommandée.',
      );
    }

    if (scoreGrippe >= scoreCovid) {
      return ResultatAnalyse(
        maladie: 'grippe',
        scoreGrippe: scoreGrippe,
        scoreCovid: scoreCovid,
        message: 'Vos symptômes sont compatibles avec la grippe.',
      );
    } else {
      return ResultatAnalyse(
        maladie: 'covid19',
        scoreGrippe: scoreGrippe,
        scoreCovid: scoreCovid,
        message: 'Vos symptômes sont compatibles avec la COVID-19.',
      );
    }
  }
}
