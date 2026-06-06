// ============================================================================
// EXERCICE 20 : Tableau de notes
// ============================================================================
// Analyse du problème :
// - Déclarer un tableau de 9 notes (entiers ou réels).
// - Permettre à l'utilisateur de saisir la valeur pour chaque case.
// - Afficher le tableau rempli.
//
// Algorithme (pseudo-code) :
//   DECLARER notes[9]
//   POUR i de 0 à 8 FAIRE
//       AFFICHER "Entrez la note n°", i+1
//       LIRE notes[i]
//   FIN POUR
//   AFFICHER "Notes :", notes
// ============================================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const TableauNotesApp());
}

class TableauNotesApp extends StatelessWidget {
  const TableauNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tableau de notes',
      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: true),
      home: const NotesPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  static const int _taille = 9;
  final List<TextEditingController> _controllers = List.generate(
    _taille,
    (index) => TextEditingController(),
  );
  List<String> _notesAffichees = [];
  String _erreur = '';

  void _saisirToutesLesNotes() {
    setState(() {
      _erreur = '';
      _notesAffichees = [];
    });

    List<String> notesValides = [];
    for (int i = 0; i < _taille; i++) {
      final String valeur = _controllers[i].text.trim();
      if (valeur.isEmpty) {
        setState(() {
          _erreur = 'La note ${i + 1} est vide. Remplissez toutes les cases.';
        });
        return;
      }
      // Accepte les entiers ou décimaux
      final double? note = double.tryParse(valeur);
      if (note == null || note < 0 || note > 20) {
        setState(() {
          _erreur = 'Note ${i + 1} invalide : doit être un nombre entre 0 et 20.';
        });
        return;
      }
      notesValides.add('Case ${i + 1} : $note/20');
    }

    setState(() {
      _notesAffichees = notesValides;
    });
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tableau de 9 notes')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _taille,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: TextField(
                      controller: _controllers[index],
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Note ${index + 1} (0-20)',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.grade),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (_erreur.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(_erreur, style: const TextStyle(color: Colors.red)),
              ),
            ElevatedButton(
              onPressed: _saisirToutesLesNotes,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
              child: const Text('Valider toutes les notes'),
            ),
            const SizedBox(height: 10),
            if (_notesAffichees.isNotEmpty)
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Notes saisies :',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Divider(),
                      ..._notesAffichees.map((note) => Text(note)),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}