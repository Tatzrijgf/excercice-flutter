// ============================================================================
// EXERCICE 10 : Contrôle de saisie (nombre entre 10 et 20)
// ============================================================================
// Analyse du problème :
// - Demander un nombre à l'utilisateur.
// - Tant que le nombre n'est pas compris entre 10 et 20 (inclus), répéter la demande.
// - Une fois valide, afficher un message de confirmation.
//
// Algorithme (pseudo-code) :
//   REPETER
//       Lire nombre
//   JUSQU'A (nombre >= 10 ET nombre <= 20)
//   Afficher "Nombre valide : ", nombre
//
// Implémentation Flutter :
// - La validation est déclenchée par un bouton.
// - Tant que la saisie est invalide, un message d'erreur s'affiche et l'utilisateur peut réessayer.
// - Lorsque le nombre est entre 10 et 20, un message de succès apparaît.
// ============================================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const ControleSaisieApp());
}

class ControleSaisieApp extends StatelessWidget {
  const ControleSaisieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contrôle de saisie',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const ControleSaisiePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ControleSaisiePage extends StatefulWidget {
  const ControleSaisiePage({super.key});

  @override
  State<ControleSaisiePage> createState() => _ControleSaisiePageState();
}

class _ControleSaisiePageState extends State<ControleSaisiePage> {
  final TextEditingController _controller = TextEditingController();
  String _message = '';
  bool _valide = false;

  void _verifier() {
    final String texte = _controller.text.trim();
    if (texte.isEmpty) {
      setState(() {
        _message = 'Veuillez entrer un nombre.';
        _valide = false;
      });
      return;
    }

    final int? nombre = int.tryParse(texte);
    if (nombre == null) {
      setState(() {
        _message = 'Erreur : saisissez un nombre entier.';
        _valide = false;
      });
      return;
    }

    if (nombre >= 10 && nombre <= 20) {
      setState(() {
        _message = '✓ Bravo ! $nombre est bien compris entre 10 et 20.';
        _valide = true;
      });
    } else {
      setState(() {
        _message = '✗ $nombre n\'est pas entre 10 et 20. Réessayez.';
        _valide = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contrôle de saisie (10 ⇢ 20)')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Entrez un nombre compris entre 10 et 20 :',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'Exemple : 15',
                errorText: (!_valide && _message.isNotEmpty && !_message.contains('Bravo'))
                    ? 'Saisie invalide'
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _verifier,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
              child: const Text('Valider'),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _valide ? Colors.green.shade100 : Colors.orange.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _message.isEmpty ? 'Le résultat apparaîtra ici.' : _message,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: _valide ? FontWeight.bold : FontWeight.normal,
                  color: _valide ? Colors.green.shade900 : Colors.red.shade900,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}