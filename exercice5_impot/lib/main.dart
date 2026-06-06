// ============================================================================
// EXERCICE 5 : Impôt des habitants de Zorglub
// ============================================================================
// Analyse du problème :
// - Saisir l'âge (entier) et le sexe (homme/femme).
// - Règles :
//    * Homme de plus de 20 ans → imposable
//    * Femme entre 18 et 35 ans (inclus) → imposable
//    * Sinon → non imposable
// - Afficher le résultat.
//
// Algorithme (pseudo-code) :
//   Lire âge, sexe
//   Si (sexe = "homme" ET âge > 20) ALORS
//       Afficher "Imposable"
//   SINON SI (sexe = "femme" ET âge >= 18 ET âge <= 35) ALORS
//       Afficher "Imposable"
//   SINON
//       Afficher "Non imposable"
//   FIN SI
// ============================================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const ImpotZorglubApp());
}

class ImpotZorglubApp extends StatelessWidget {
  const ImpotZorglubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Impôt Zorglub',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const ImpotPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ImpotPage extends StatefulWidget {
  const ImpotPage({super.key});

  @override
  State<ImpotPage> createState() => _ImpotPageState();
}

class _ImpotPageState extends State<ImpotPage> {
  final TextEditingController _ageController = TextEditingController();
  String _sexe = 'homme'; // 'homme' ou 'femme'
  String _resultat = '';

  void _calculerImpot() {
    final String ageText = _ageController.text.trim();
    if (ageText.isEmpty) {
      setState(() => _resultat = 'Veuillez entrer un âge.');
      return;
    }
    final int? age = int.tryParse(ageText);
    if (age == null || age < 0) {
      setState(() => _resultat = 'Âge invalide (entier positif).');
      return;
    }

    bool imposable = false;
    if (_sexe == 'homme' && age > 20) {
      imposable = true;
    } else if (_sexe == 'femme' && age >= 18 && age <= 35) {
      imposable = true;
    }

    setState(() {
      _resultat = imposable
          ? '✅ Cette personne est IMPOSABLE.'
          : '❌ Cette personne n\'est PAS imposable.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Impôt des habitants de Zorglub')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Âge :', style: TextStyle(fontSize: 16)),
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Exemple : 25',
              ),
            ),
            const SizedBox(height: 20),
            const Text('Sexe :', style: TextStyle(fontSize: 16)),
            Row(
              children: [
                Radio<String>(
                  value: 'homme',
                  groupValue: _sexe,
                  onChanged: (value) => setState(() => _sexe = value!),
                ),
                const Text('Homme'),
                const SizedBox(width: 20),
                Radio<String>(
                  value: 'femme',
                  groupValue: _sexe,
                  onChanged: (value) => setState(() => _sexe = value!),
                ),
                const Text('Femme'),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculerImpot,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
              child: const Text('Déterminer l\'imposition'),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _resultat.isEmpty ? 'Remplissez les champs puis validez.' : _resultat,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}