
import 'package:flutter/material.dart';
import 'services/bibliotheque_service.dart';
import 'theme/app_theme.dart';
import 'widgets/navigation.dart';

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
      home: Navigation(service: service),
    );
  }
}
