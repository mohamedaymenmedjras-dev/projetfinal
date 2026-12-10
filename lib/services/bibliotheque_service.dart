
import '../models/livre.dart';

class BibliothequeService {
  final List<Livre> livres = [
    Livre(
      id: '1',
      titre: 'Le Petit Prince',
      auteur: 'Antoine de Saint-Exupéry',
      categorie: 'Romans',
      description: 'Un voyage poétique et inoubliable.',
      statut: 'En cours',
      estFavori: true,
    ),
    Livre(
      id: '2',
      titre: 'Dune',
      auteur: 'Frank Herbert',
      categorie: 'Science-fiction',
      description: 'Une aventure sur une planète désertique.',
      estFavori: true,
    ),
    Livre(
      id: '3',
      titre: 'Clean Code',
      auteur: 'Robert C. Martin',
      categorie: 'Informatique',
      description: 'Un guide pour écrire du code de qualité.',
      estFavori: true,
    ),
    Livre(
      id: '4',
      titre: 'Les Misérables',
      auteur: 'Victor Hugo',
      categorie: 'Romans',
      description: 'Un roman sur la justice et la société.',
    ),
  ];

  // Consulter les livres
  List<Livre> obtenirLivres() {
    return livres;
  }

  // Ajouter un livre
  void ajouterLivre(Livre livre) {
    livres.add(livre);
  }

  // Modifier un livre
  void modifierLivre(Livre livre) {
    int index = livres.indexWhere((l) => l.id == livre.id);

    if (index != -1) {
      livres[index] = livre;
    }
  }

  // Supprimer un livre
   void supprimerLivre(String id) {
    livres.removeWhere((livre) => livre.id == id);
  }

  void basculerFavori(String id) {
    final index = livres.indexWhere(
      (livre) => livre.id == id,
    );

    if (index != -1) {
      livres[index].estFavori =
          !livres[index].estFavori;
    }
  }

    List<Livre> obtenirFavoris() {
    return livres.where(
      (livre) => livre.estFavori,
    ).toList();
  }

  List<Livre> rechercherLivres(String recherche) {
    final mot = recherche.trim().toLowerCase();

    return livres.where((livre) {
      return livre.titre.toLowerCase().contains(mot) ||
          livre.auteur.toLowerCase().contains(mot) ||
          livre.categorie.toLowerCase().contains(mot);
    }).toList();
  }
}