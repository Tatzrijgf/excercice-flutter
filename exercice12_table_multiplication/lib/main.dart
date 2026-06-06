// ============================================================================
// EXERCICE 12 : Table de multiplication
// ============================================================================
// Analyse du problème :
// - Demander un nombre à l'utilisateur.
// - Afficher sa table de multiplication de 1 à 10.
// - Format : "N x i = résultat"
//
// Algorithme (pseudo-code) :
//   Lire nombre
//   POUR i de 1 à 10 FAIRE
//       AFFICHER nombre, " x ", i, " = ", nombre * i
//   FIN POUR
// ============================================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const TableMultiplicationApp());
}

class TableMultiplicationApp extends StatelessWidget {
  const TableMultiplicationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Table de multiplication',
      theme: ThemeData(primarySwatch: Colors.purple, useMaterial3: true),
      home: const TablePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TablePage extends StatefulWidget {
  const TablePage({super.key});

  @override
  State<TablePage> createState() => _TablePageState();
}

class _TablePageState extends State<TablePage> {
  final TextEditingController _controller = TextEditingController();
  List<String> _lignes = [];
  String _erreur = '';

  void _genererTable() {
    final String texte = _controller.text.trim();
    if (texte.isEmpty) {
      setState(() {
        _erreur = 'Veuillez entrer un nombre.';
        _lignes = [];
      });
      return;
    }
    final int? nombre = int.tryParse(texte);
    if (nombre == null) {
      setState(() {
        _erreur = 'Veuillez entrer un nombre entier valide.';
        _lignes = [];
      });
      return;
    }

    setState(() {
      _erreur = '';
      _lignes = List.generate(10, (i) {
        int multi = i + 1;
        int resultat = nombre * multi;
        return '$nombre x $multi = $resultat';
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Table de multiplication (1 à 10)')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Entrez un nombre',
                border: const OutlineInputBorder(),
                errorText: _erreur.isNotEmpty ? _erreur : null,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _genererTable,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
              child: const Text('Afficher la table'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _lignes.isEmpty
                  ? const Center(child: Text('La table apparaîtra ici.'))
                  : ListView.builder(
                      itemCount: _lignes.length,
                      itemBuilder: (context, index) => Card(
                        child: ListTile(
                          title: Text(_lignes[index], textAlign: TextAlign.center),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}