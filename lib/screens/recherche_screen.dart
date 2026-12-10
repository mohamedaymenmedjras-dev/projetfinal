
import 'package:flutter/material.dart';
import '../services/bibliotheque_service.dart';
import '../theme/app_theme.dart';
import 'details_livre_screen.dart';

class RechercheScreen extends StatefulWidget {
  final BibliothequeService service;

  const RechercheScreen({
    super.key,
    required this.service,
  });

  @override
  State<RechercheScreen> createState() =>
      _RechercheScreenState();
}

class _RechercheScreenState
    extends State<RechercheScreen> {

  final rechercheController = TextEditingController();

  String recherche = '';

  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final resultats =
        widget.service.rechercherLivres(recherche);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recherche'),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Rechercher un livre',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppTheme.bleuPrincipal,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
            ),

            child: TextField(
              controller: rechercheController,

              decoration: InputDecoration(
                hintText: 'Titre, auteur ou catégorie...',
                prefixIcon: const Icon(Icons.search),

                suffixIcon: recherche.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          rechercheController.clear();

                          setState(() {
                            recherche = '';
                          });
                        },
                      )
                    : null,
              ),

              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              '${resultats.length} résultat(s)',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: resultats.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 80,
                          color: Colors.grey,
                        ),

                        SizedBox(height: 15),

                        Text(
                          'Aucun livre trouvé',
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
                    itemCount: resultats.length,

                    itemBuilder: (context, index) {
                      final livre = resultats[index];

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
                            '${livre.categorie}',
                          ),

                          trailing: IconButton(
                            icon: Icon(
                              livre.estFavori
                                  ? Icons.favorite
                                  : Icons.favorite_border,

                              color: livre.estFavori
                                  ? Colors.red
                                  : Colors.grey,
                            ),

                            onPressed: () {
                              setState(() {
                                widget.service
                                    .basculerFavori(livre.id);
                              });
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
