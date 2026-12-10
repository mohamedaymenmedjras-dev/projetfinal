
import 'package:flutter/material.dart';
import '../models/livre.dart';
import '../services/bibliotheque_service.dart';

class ModifierLivreScreen extends StatefulWidget {
  final Livre livre;
  final BibliothequeService service;

  const ModifierLivreScreen({
    super.key,
    required this.livre,
    required this.service,
  });

  @override
  State<ModifierLivreScreen> createState() =>
      _ModifierLivreScreenState();
}

class _ModifierLivreScreenState
    extends State<ModifierLivreScreen> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController titreController;
  late TextEditingController auteurController;
  late TextEditingController descriptionController;
  late TextEditingController notesController;

  late String categorie;
  late String statut;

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

  @override
  void initState() {
    super.initState();

    titreController = TextEditingController(
      text: widget.livre.titre,
    );

    auteurController = TextEditingController(
      text: widget.livre.auteur,
    );

    descriptionController = TextEditingController(
      text: widget.livre.description,
    );

    notesController = TextEditingController(
      text: widget.livre.notes,
    );

    categorie = widget.livre.categorie;
    statut = widget.livre.statut;
  }

  void modifierLivre() {
    if (_formKey.currentState!.validate()) {

      widget.livre.titre = titreController.text.trim();
      widget.livre.auteur = auteurController.text.trim();
      widget.livre.categorie = categorie;
      widget.livre.statut = statut;
      widget.livre.description =
          descriptionController.text.trim();
      widget.livre.notes = notesController.text.trim();

      widget.service.modifierLivre(widget.livre);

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
        title: const Text('Modifier un livre'),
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
              onPressed: modifierLivre,
              icon: const Icon(Icons.save),
              label: const Text('Mettre à jour'),
            ),
          ],
        ),
      ),
    );
  }
}
