
import 'package:flutter/material.dart';
import '../services/bibliotheque_service.dart';
import '../theme/app_theme.dart';

class AccueilScreen extends StatelessWidget {
  final BibliothequeService service;

  const AccueilScreen({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    final livres = service.obtenirLivres();

    final couleurs = [
      const Color(0xFFD8C6F5),
      const Color(0xFFCEE5FA),
      const Color(0xFFFAD5C5),
      const Color(0xFFBDE5D8),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Bibliothèque'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Bienvenue !',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppTheme.bleuPrincipal,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Gérez votre bibliothèque personnelle.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 24),

          // Nombre de livres
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.bleuPrincipal,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.menu_book,
                  color: Colors.white,
                  size: 40,
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${livres.length} livres',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Dans votre bibliothèque',
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Livres récents',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          // Affichage dynamique des livres
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: livres.length,
            gridDelegate:
                const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              mainAxisExtent: 220,
            ),
            itemBuilder: (context, index) {
              final livre = livres[index];

              return Card(
                color: Colors.white,
                elevation: 1,
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        color: couleurs[index % couleurs.length],
                        child: const Icon(
                          Icons.menu_book,
                          size: 55,
                          color: AppTheme.bleuPrincipal,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            livre.titre,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            livre.auteur,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
