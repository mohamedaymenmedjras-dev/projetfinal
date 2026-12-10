
import 'package:flutter/material.dart';
import 'screens/accueil_screen.dart';
import 'services/bibliotheque_service.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(MaBibliotheque());
}

class MaBibliotheque extends StatelessWidget {
  MaBibliotheque({super.key});

  final BibliothequeService service =
      BibliothequeService();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Bibliothèque',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: AccueilScreen(service: service),
    );
  }
}
