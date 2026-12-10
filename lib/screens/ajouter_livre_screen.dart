
import 'package:flutter/material.dart';
import '../models/livre.dart';
import '../services/bibliotheque_service.dart';

class AjouterLivreScreen extends StatefulWidget {
  final BibliothequeService service;

  const AjouterLivreScreen({
    super.key,
    required this.service,
  });

  @override
  State<AjouterLivreScreen> createState() =>
      _AjouterLivreScreenState();
}

class _AjouterLivreScreenState
    extends State<AjouterLivreScreen> {

  final _formKey = GlobalKey<FormState>();

  final titreController = TextEditingController();
  final auteurController = TextEditingController();
  final descriptionController = TextEditingController();
  final notesController = TextEditingController();

  String categorie = 'Romans';
  String statut = 'À lire';

  final categories = [
    'Romans',
    'Science-fiction',
    'Informatique',
    'Histoire',
    'Biographie',
    'Autres',
  ];

  final statuts = [
    'À lire',
    'En cours',
    'Terminé',
  ];

  void enregistrerLivre() {
    if (_formKey.currentState!.validate()) {

      final nouveauLivre = Livre(
        id: DateTime.now()
            .microsecondsSinceEpoch.toString(),
        titre: titreController.text.trim(),
        auteur: auteurController.text.trim(),
        categorie: categorie,
        description: descriptionController.text.trim(),
        statut: statut,
        notes: notesController.text.trim(),
      );

      widget.service.ajouterLivre(nouveauLivre);

      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    titreController.dispose();
    auteurController.dispose();
    descriptionController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un livre'),
      ),

      body: Form(
        key: _formKey,

        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [
            TextFormField(
              controller: titreController,
              decoration: const InputDecoration(
                labelText: 'Titre du livre',
                prefixIcon: Icon(Icons.menu_book),
              ),
              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Veuillez saisir un titre';
                }
                return null;
              },
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: auteurController,
              decoration: const InputDecoration(
                labelText: 'Auteur',
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Veuillez saisir un auteur';
                }
                return null;
              },
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              initialValue: categorie,
              decoration: const InputDecoration(
                labelText: 'Catégorie',
                prefixIcon: Icon(Icons.category),
              ),
              items: categories.map((element) {
                return DropdownMenuItem(
                  value: element,
                  child: Text(element),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  categorie = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              initialValue: statut,
              decoration: const InputDecoration(
                labelText: 'Statut de lecture',
                prefixIcon: Icon(Icons.bookmark),
              ),
              items: statuts.map((element) {
                return DropdownMenuItem(
                  value: element,
                  child: Text(element),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  statut = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description',
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes personnelles',
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: enregistrerLivre,
              icon: const Icon(Icons.save),
              label: const Text('Ajouter le livre'),
            ),
          ],
        ),
      ),
    );
  }
}
