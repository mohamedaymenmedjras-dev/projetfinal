
class Livre {
  String id;
  String titre;
  String auteur;
  String categorie;
  String description;
  String statut;
  String notes;
  bool estFavori;

  Livre({
    required this.id,
    required this.titre,
    required this.auteur,
    required this.categorie,
    required this.description,
    this.statut = 'À lire',
    this.notes = '',
    this.estFavori = false,
  });
}
