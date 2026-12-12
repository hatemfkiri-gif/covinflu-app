import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import 'symptomes_screen.dart';

class ProfilScreen extends StatefulWidget {
  final UserProfile profil;
  const ProfilScreen({super.key, required this.profil});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _ageController = TextEditingController();
  final _poidsController = TextEditingController();
  final _tailleController = TextEditingController();
  String _etatSante = 'Bon';

  final List<String> _etats = ['Excellent', 'Bon', 'Moyen', 'Mauvais'];

  @override
  void initState() {
    super.initState();
    _nomController.text = widget.profil.nom;
    _ageController.text = widget.profil.age > 0 ? widget.profil.age.toString() : '';
    _poidsController.text = widget.profil.poids > 0 ? widget.profil.poids.toString() : '';
    _tailleController.text = widget.profil.taille > 0 ? widget.profil.taille.toString() : '';
    _etatSante = widget.profil.etatSante.isEmpty ? 'Bon' : widget.profil.etatSante;
  }

  @override
  void dispose() {
    _nomController.dispose();
    _ageController.dispose();
    _poidsController.dispose();
    _tailleController.dispose();
    super.dispose();
  }

  void _continuer() {
    if (_formKey.currentState!.validate()) {
      widget.profil.nom = _nomController.text.trim();
      widget.profil.age = int.parse(_ageController.text.trim());
      widget.profil.poids = double.parse(_poidsController.text.trim());
      widget.profil.taille = double.parse(_tailleController.text.trim());
      widget.profil.etatSante = _etatSante;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SymptomesScreen(profil: widget.profil),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Mon profil', style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: const Color(0xFF1A73E8),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Informations personnelles'),
              const SizedBox(height: 16),

              _buildCard([
                _buildTextField(
                  controller: _nomController,
                  label: 'Nom complet',
                  icon: Icons.person_outline_rounded,
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Veuillez entrer votre nom' : null,
                ),
                const Divider(height: 1),
                _buildTextField(
                  controller: _ageController,
                  label: 'Âge',
                  icon: Icons.calendar_today_outlined,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Veuillez entrer votre âge';
                    if (int.tryParse(v.trim()) == null) return 'Âge invalide';
                    return null;
                  },
                ),
                const Divider(height: 1),
                _buildTextField(
                  controller: _poidsController,
                  label: 'Poids (kg)',
                  icon: Icons.monitor_weight_outlined,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Veuillez entrer votre poids';
                    if (double.tryParse(v.trim()) == null) return 'Poids invalide';
                    return null;
                  },
                ),
                const Divider(height: 1),
                _buildTextField(
                  controller: _tailleController,
                  label: 'Taille (cm)',
                  icon: Icons.height_outlined,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Veuillez entrer votre taille';
                    if (double.tryParse(v.trim()) == null) return 'Taille invalide';
                    return null;
                  },
                ),
              ]),

              const SizedBox(height: 24),
              _buildSectionTitle('État de santé général'),
              const SizedBox(height: 12),

              _buildCard([
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('État de santé', style: const TextStyle(fontSize: 14, color: Color(0xFF666666))),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFDDDDDD)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButton<String>(
                          value: _etatSante,
                          isExpanded: true,
                          underline: const SizedBox(),
                          onChanged: (v) => setState(() => _etatSante = v ?? 'Bon'),
                          items: _etats.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ]),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _continuer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF34A853),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: const Text('Continuer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: Color(0xFF1A73E8),
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: const Color(0xFF1A73E8), size: 22),
          border: InputBorder.none,
          labelStyle: const TextStyle(color: Color(0xFF666666)),
        ),
      ),
    );
  }
}
