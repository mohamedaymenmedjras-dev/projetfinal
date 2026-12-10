
import 'package:flutter/material.dart';
import '../services/bibliotheque_service.dart';
import '../theme/app_theme.dart';
import 'details_livre_screen.dart';

class CategoriesScreen extends StatefulWidget {
  final BibliothequeService service;

  const CategoriesScreen({
    super.key,
    required this.service,
  });

  @override
  State<CategoriesScreen> createState() =>
      _CategoriesScreenState();
}

class _CategoriesScreenState
    extends State<CategoriesScreen> {

  String categorieSelectionnee = 'Toutes';

  final categories = [
    'Toutes',
    'Romans',
    'Science-fiction',
    'Informatique',
    'Histoire',
    'Biographie',
    'Autres',
  ];

  @override
  Widget build(BuildContext context) {

    final livres = widget.service.obtenirLivres();

    final livresFiltres = categorieSelectionnee == 'Toutes'
        ? livres
        : livres.where((livre) {
            return livre.categorie == categorieSelectionnee;
          }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catégories'),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Explorer les catégories',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppTheme.bleuPrincipal,
              ),
            ),
          ),

          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),
              itemCount: categories.length,

              itemBuilder: (context, index) {
                final categorie = categories[index];

                final nombre = categorie == 'Toutes'
                    ? livres.length
                    : livres.where((livre) {
                        return livre.categorie == categorie;
                      }).length;

                final selectionnee =
                    categorieSelectionnee == categorie;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      categorieSelectionnee = categorie;
                    });
                  },

                  child: Container(
                    width: 130,
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: selectionnee
                          ? AppTheme.bleuPrincipal
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.category,
                          size: 28,
                          color: selectionnee
                              ? Colors.white
                              : AppTheme.bleuPrincipal,
                        ),

                        const SizedBox(height: 8),

                        Text(
                          categorie,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: selectionnee
                                ? Colors.white
                                : AppTheme.bleuPrincipal,
                          ),
                        ),

                        Text(
                          '$nombre livre(s)',
                          style: TextStyle(
                            fontSize: 12,
                            color: selectionnee
                                ? Colors.white
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              '${livresFiltres.length} livre(s) disponible(s)',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: livresFiltres.isEmpty
                ? const Center(
                    child: Text(
                      'Aucun livre dans cette catégorie',
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    itemCount: livresFiltres.length,

                    itemBuilder: (context, index) {
                      final livre = livresFiltres[index];

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(
                          bottom: 12,
                        ),

                        child: ListTile(
                          contentPadding:
                              const EdgeInsets.all(12),

                          leading: Container(
                            width: 50,
                            height: 65,
                            decoration: BoxDecoration(
                              color: const Color(0xFFD8C6F5),
                              borderRadius:
                                  BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.menu_book,
                              color: AppTheme.bleuPrincipal,
                            ),
                          ),

                          title: Text(
                            livre.titre,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            '${livre.auteur}\n${livre.statut}',
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),

                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailsLivreScreen(
                                  livre: livre,
                                  service: widget.service,
                                ),
                              ),
                            );

                            if (!mounted) return;

                            setState(() {});
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
