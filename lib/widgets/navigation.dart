
import 'package:flutter/material.dart';
import '../screens/accueil_screen.dart';
import '../services/bibliotheque_service.dart';
import '../theme/app_theme.dart';

class Navigation extends StatefulWidget {
  final BibliothequeService service;

  const Navigation({
    super.key,
    required this.service,
  });

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  int indexActuel = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      AccueilScreen(service: widget.service),

      Scaffold(
        appBar: AppBar(title: const Text('Mes livres')),
        body: const Center(child: Text('Mes livres')),
      ),

      Scaffold(
        appBar: AppBar(title: const Text('Catégories')),
        body: const Center(child: Text('Catégories')),
      ),

      Scaffold(
        appBar: AppBar(title: const Text('Mes favoris')),
        body: const Center(child: Text('Mes favoris')),
      ),

      Scaffold(
        appBar: AppBar(title: const Text('Recherche')),
        body: const Center(child: Text('Recherche')),
      ),
    ];

    return Scaffold(
      body: pages[indexActuel],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexActuel,

        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        selectedItemColor: AppTheme.bleuPrincipal,

        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {
            indexActuel = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Mes livres',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Catégories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
        ],
      ),
    );
  }
}
