import 'ajouter_livre_screen.dart';
import 'details_livre_screen.dart';

import 'package:flutter/material.dart';

import '../services/bibliotheque_service.dart';
import '../theme/app_theme.dart';

class MesLivresScreen extends StatefulWidget {
  final BibliothequeService service;

  const MesLivresScreen({super.key, required this.service});

  @override
  State<MesLivresScreen> createState() => _MesLivresScreenState();
}

class _MesLivresScreenState extends State<MesLivresScreen> {
  final couleurs = [
    const Color(0xFFD8C6F5),
    const Color(0xFFCEE5FA),
    const Color(0xFFFAD5C5),
    const Color(0xFFBDE5D8),
  ];

  @override
  Widget build(BuildContext context) {
    final livres = widget.service.obtenirLivres();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes livres')),

      floatingActionButton: FloatingActionButton(
  backgroundColor: AppTheme.bleuPrincipal,
  foregroundColor: Colors.white,

  onPressed: () async {
    final resultat = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => AjouterLivreScreen(
          service: widget.service,
        ),
      ),
    );

    if (!context.mounted) return;

    if (resultat == true) {
      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Livre ajouté avec succès !'),
        ),
      );
    }
  },

  child: const Icon(Icons.add),
),

      body: livres.isEmpty
          ? const Center(child: Text('Aucun livre disponible'))
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: livres.length,
              itemBuilder: (context, index) {
                final livre = livres[index];

                return GestureDetector(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailsLivreScreen(
                          livre: livre,
                          service: widget.service,
                        ),
                      ),
                    );

                    if (!mounted) return;

                    setState(() {});
                  },
                  child: Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Container(
                            width: 65,
                            height: 90,
                            decoration: BoxDecoration(
                              color: couleurs[index % couleurs.length],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.menu_book,
                              size: 35,
                              color: AppTheme.bleuPrincipal,
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  livre.titre,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  livre.auteur,
                                  style: const TextStyle(color: Colors.grey),
                                ),

                                const SizedBox(height: 4),

                                Text(livre.categorie),

                                const SizedBox(height: 8),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE3EAF7),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Text(
                                    livre.statut,
                                    style: const TextStyle(
                                      color: AppTheme.bleuPrincipal,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          IconButton(
                            icon: Icon(
                              livre.estFavori
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: livre.estFavori ? Colors.red : Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                widget.service.basculerFavori(livre.id);
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
