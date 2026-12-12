import 'package:flutter/material.dart';
import '../data/maladie_data.dart';
import '../models/symptome.dart';
import '../models/user_profile.dart';
import 'accueil_screen.dart';

class ResultatScreen extends StatelessWidget {
  final UserProfile profil;
  final ResultatAnalyse resultat;

  const ResultatScreen({super.key, required this.profil, required this.resultat});

  @override
  Widget build(BuildContext context) {
    final Maladie? maladie = resultat.maladie == 'grippe'
        ? MaladieData.grippe
        : resultat.maladie == 'covid19'
            ? MaladieData.covid19
            : null;

    final Color couleur = resultat.maladie == 'grippe'
        ? const Color(0xFFFF6B35)
        : resultat.maladie == 'covid19'
            ? const Color(0xFFEA4335)
            : const Color(0xFF34A853);

    final String titre = resultat.maladie == 'grippe'
        ? 'Grippe'
        : resultat.maladie == 'covid19'
            ? 'COVID-19'
            : 'Résultat ambigu';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Résultat', style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: const Color(0xFF1A73E8),
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Carte résultat principal
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: couleur.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: couleur.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Icon(
                    resultat.maladie == 'ambigu'
                        ? Icons.help_outline_rounded
                        : Icons.medical_information_rounded,
                    size: 64,
                    color: couleur,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    titre,
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: couleur),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    resultat.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, color: Color(0xFF555555), height: 1.6),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Scores
            _buildScoresCard(),

            if (maladie != null) ...[
              const SizedBox(height: 16),
              _buildListeCard(
                'Traitements recommandés',
                maladie.traitements,
                Icons.medication_outlined,
                const Color(0xFF1A73E8),
              ),
              const SizedBox(height: 16),
              _buildListeCard(
                'Conseils',
                maladie.conseils,
                Icons.tips_and_updates_outlined,
                const Color(0xFF34A853),
              ),
            ],

            const SizedBox(height: 16),

            // Avertissement
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 22),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Ce résultat est indicatif uniquement. Consultez un médecin pour un diagnostic officiel.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF5D4E00), height: 1.5),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const AccueilScreen()),
                  (route) => false,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A73E8),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text('Recommencer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildScoresCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Scores d'analyse", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 16),
          _buildBarre('Grippe', resultat.scoreGrippe, const Color(0xFFFF6B35), 20),
          const SizedBox(height: 12),
          _buildBarre('COVID-19', resultat.scoreCovid, const Color(0xFFEA4335), 30),
        ],
      ),
    );
  }

  Widget _buildBarre(String label, int score, Color couleur, int max) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 14, color: Color(0xFF555555))),
            Text('$score / $max', style: TextStyle(fontWeight: FontWeight.w700, color: couleur, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: (score / max).clamp(0.0, 1.0),
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(couleur),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildListeCard(String titre, List<String> items, IconData icon, Color couleur) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: couleur, size: 20),
              const SizedBox(width: 8),
              Text(titre, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: couleur)),
            ],
          ),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline, size: 16, color: couleur),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item, style: const TextStyle(fontSize: 14, height: 1.4))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
