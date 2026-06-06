// ============================================================================
// EXERCICE 14 : Factorielle
// ============================================================================
// Analyse du problème :
// - Demander un nombre entier n à l'utilisateur.
// - Calculer n! = 1 × 2 × 3 × ... × n (avec 0! = 1).
// - Afficher le résultat.
//
// Algorithme (pseudo-code) :
//   Lire n
//   factorielle ← 1
//   POUR i de 1 à n FAIRE
//       factorielle ← factorielle × i
//   FIN POUR
//   Afficher factorielle
// ============================================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const FactorielleApp());
}

class FactorielleApp extends StatelessWidget {
  const FactorielleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calcul de factorielle',
      theme: ThemeData(primarySwatch: Colors.orange, useMaterial3: true),
      home: const FactoriellePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FactoriellePage extends StatefulWidget {
  const FactoriellePage({super.key});

  @override
  State<FactoriellePage> createState() => _FactoriellePageState();
}

class _FactoriellePageState extends State<FactoriellePage> {
  final TextEditingController _controller = TextEditingController();
  String _resultat = '';
  String _erreur = '';

  void _calculerFactorielle() {
    final String texte = _controller.text.trim();
    if (texte.isEmpty) {
      setState(() {
        _erreur = 'Entrez un nombre.';
        _resultat = '';
      });
      return;
    }
    final int? n = int.tryParse(texte);
    if (n == null || n < 0) {
      setState(() {
        _erreur = 'Entrez un entier positif ou nul.';
        _resultat = '';
      });
      return;
    }

    // Calcul de la factorielle
    BigInt fact = BigInt.one;
    for (int i = 1; i <= n; i++) {
      fact *= BigInt.from(i);
    }

    setState(() {
      _erreur = '';
      _resultat = '$n! = $fact';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Factorielle d\'un nombre')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Entrez un nombre (ex: 8)',
                border: const OutlineInputBorder(),
                errorText: _erreur.isNotEmpty ? _erreur : null,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculerFactorielle,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
              child: const Text('Calculer la factorielle'),
            ),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange),
              ),
              child: Text(
                _resultat.isEmpty ? 'Le résultat s\'affichera ici.' : _resultat,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}