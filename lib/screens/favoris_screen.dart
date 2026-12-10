
import 'package:flutter/material.dart';
import '../services/bibliotheque_service.dart';
import '../theme/app_theme.dart';
import 'details_livre_screen.dart';

class FavorisScreen extends StatefulWidget {
  final BibliothequeService service;

  const FavorisScreen({
    super.key,
    required this.service,
  });

  @override
  State<FavorisScreen> createState() =>
      _FavorisScreenState();
}

class _FavorisScreenState
    extends State<FavorisScreen> {

  @override
  Widget build(BuildContext context) {
    final favoris = widget.service.obtenirFavoris();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes favoris'),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              '${favoris.length} livre(s) favori(s)',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.bleuPrincipal,
              ),
            ),
          ),

          Expanded(
            child: favoris.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 80,
                          color: Colors.grey,
                        ),

                        SizedBox(height: 15),

                        Text(
                          'Aucun livre favori',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )

                : ListView.builder(
                    padding: const EdgeInsets.all(15),
                    itemCount: favoris.length,

                    itemBuilder: (context, index) {
                      final livre = favoris[index];

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(
                          bottom: 12,
                        ),

                        child: ListTile(
                          contentPadding:
                              const EdgeInsets.all(12),

                          leading: Container(
                            width: 55,
                            height: 70,

                            decoration: BoxDecoration(
                              color: const Color(0xFFD8C6F5),
                              borderRadius:
                                  BorderRadius.circular(8),
                            ),

                            child: const Icon(
                              Icons.menu_book,
                              size: 30,
                              color: AppTheme.bleuPrincipal,
                            ),
                          ),

                          title: Text(
                            livre.titre,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            '${livre.auteur}\n'
                            '${livre.categorie}\n'
                            '${livre.statut}',
                          ),

                          isThreeLine: true,

                          trailing: IconButton(
                            icon: const Icon(
                              Icons.favorite,
                              color: Colors.red,
                            ),

                            onPressed: () {
                              setState(() {
                                widget.service
                                    .basculerFavori(livre.id);
                              });

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Livre retiré des favoris',
                                  ),
                                ),
                              );
                            },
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
