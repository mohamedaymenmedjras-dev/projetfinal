
import 'package:flutter/material.dart';
import '../models/livre.dart';
import '../services/bibliotheque_service.dart';
import '../theme/app_theme.dart';
import 'modifier_livre_screen.dart';

class DetailsLivreScreen extends StatefulWidget {
  final Livre livre;
  final BibliothequeService service;

  const DetailsLivreScreen({
    super.key,
    required this.livre,
    required this.service,
  });

  @override
  State<DetailsLivreScreen> createState() =>
      _DetailsLivreScreenState();
}

class _DetailsLivreScreenState
    extends State<DetailsLivreScreen> {

  // Fonction de suppression
  Future<void> supprimerLivre() async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Supprimer le livre'),
          content: Text(
            'Voulez-vous vraiment supprimer '
            '"${widget.livre.titre}" ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                'Supprimer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (confirmation == true) {
      widget.service.supprimerLivre(widget.livre.id);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Livre supprimé avec succès !'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final livre = widget.livre;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails du livre'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          Center(
            child: Container(
              width: 150,
              height: 200,
              decoration: BoxDecoration(
                color: const Color(0xFFD8C6F5),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.menu_book,
                size: 80,
                color: AppTheme.bleuPrincipal,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            livre.titre,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppTheme.bleuPrincipal,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            livre.auteur,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 25),

          Card(
            color: Colors.white,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.category),
                  title: const Text('Catégorie'),
                  subtitle: Text(livre.categorie),
                ),

                const Divider(),

                ListTile(
                  leading: const Icon(Icons.bookmark),
                  title: const Text('Statut de lecture'),
                  subtitle: Text(livre.statut),
                ),

                const Divider(),

                ListTile(
  leading: Icon(
    livre.estFavori
        ? Icons.favorite
        : Icons.favorite_border,
    color: Colors.red,
  ),

  title: const Text('Favori'),

  subtitle: Text(
    livre.estFavori ? 'Oui' : 'Non',
  ),

  trailing: IconButton(
    icon: Icon(
      livre.estFavori
          ? Icons.favorite
          : Icons.favorite_border,
      color: Colors.red,
    ),

    onPressed: () {
      setState(() {
        widget.service.basculerFavori(livre.id);
      });
    },
  ),
),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Description',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(livre.description),

          const SizedBox(height: 20),

          const Text(
            'Notes personnelles',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            livre.notes.isEmpty
                ? 'Aucune note personnelle.'
                : livre.notes,
          ),

          const SizedBox(height: 25),

          // Bouton de modification
          ElevatedButton.icon(
            onPressed: () async {
              final resultat = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (context) => ModifierLivreScreen(
                    livre: livre,
                    service: widget.service,
                  ),
                ),
              );

              if (!mounted) return;

              if (resultat == true) {
                setState(() {});

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Livre modifié avec succès !',
                    ),
                  ),
                );
              }
            },
            icon: const Icon(Icons.edit),
            label: const Text('Modifier le livre'),
          ),

          const SizedBox(height: 15),

          // Bouton de suppression
          ElevatedButton.icon(
            onPressed: supprimerLivre,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Supprimer le livre'),
          ),
        ],
      ),
    );
  }
}
