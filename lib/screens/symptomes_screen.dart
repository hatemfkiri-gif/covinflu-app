import 'package:flutter/material.dart';
import '../data/maladie_data.dart';
import '../models/user_profile.dart';
import 'resultat_screen.dart';

class SymptomesScreen extends StatefulWidget {
  final UserProfile profil;
  const SymptomesScreen({super.key, required this.profil});

  @override
  State<SymptomesScreen> createState() => _SymptomesScreenState();
}

class _SymptomesScreenState extends State<SymptomesScreen> {
  final List<String> _selectionnes = [];
  final _symptomes = MaladieData.tousSymptomes;

  void _analyser() {
    final resultat = MaladieData.analyser(_selectionnes);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultatScreen(profil: widget.profil, resultat: resultat),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Mes symptômes', style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: const Color(0xFF1A73E8),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFF1A73E8),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Text(
              'Sélectionnez les symptômes que vous ressentez',
              style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _symptomes.length,
              itemBuilder: (context, index) {
                final s = _symptomes[index];
                final selected = _selectionnes.contains(s.nom);
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected ? const Color(0xFF1A73E8) : Colors.transparent,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2)),
                    ],
                  ),
                  child: CheckboxListTile(
                    value: selected,
                    onChanged: (v) => setState(() {
                      if (v == true) {
                        _selectionnes.add(s.nom);
                      } else {
                        _selectionnes.remove(s.nom);
                      }
                    }),
                    title: Text(s.nomAffiche, style: const TextStyle(fontWeight: FontWeight.w500)),
                    activeColor: const Color(0xFF1A73E8),
                    controlAffinity: ListTileControlAffinity.leading,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              children: [
                if (_selectionnes.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      '${_selectionnes.length} symptôme(s) sélectionné(s)',
                      style: const TextStyle(color: Color(0xFF1A73E8), fontWeight: FontWeight.w600),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selectionnes.isEmpty ? null : _analyser,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A73E8),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey.shade300,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Analyser mes symptômes',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
