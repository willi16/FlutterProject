import 'package:all_games/l10n/app_localizations.dart';

import 'package:all_games/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class JeuNombre extends StatelessWidget {
  const JeuNombre({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;// texte traduit via .arb
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.appTitle),
        // title: const Text("Numbers Game"),
        backgroundColor: Colors.blueGrey,
        actions: [
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            onSelected: (Locale locale) {
              Provider.of<LocaleProvider>(
                context,
                listen: false,
              ).setLocale(locale);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: Locale('fr'), child: Text("Français")),
              PopupMenuItem(value: Locale('en'), child: Text("English")),
              PopupMenuItem(value: Locale('de'), child: Text("Deutsch")),
              PopupMenuItem(value: Locale('ko',), child: Text("Kotokoli")),
              // PopupMenuItem(value: Locale('aj','BJ'), child: Text("Adja")),

            ],
          ),
        ],
        leading: Builder(
          builder: (context) => PopupMenuButton<String>(
            icon: const Icon(Icons.menu),
            onSelected: (value) {
              switch (value) {
                case 'changeLanguage':
                  //changer la langue;
                  break;
                case 'viewScores':
                  //Navigator.pushNamed(context, '/scores');
                  break;
                case 'resetGame':
                  //hdlkjfl
                  break;
                case 'quit':
                  //ldkkl
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'changeLanguage',
                child: ListTile(
                  leading: const Icon(Icons.translate),
                  title: Text("Changer la langue"),
                ),
              ),
              PopupMenuItem(
                value: 'viewScores',
                child: ListTile(
                  leading: const Icon(Icons.bar_chart),
                  title: Text("Voir le score"),
                ),
              ),
              PopupMenuItem(
                value: 'resetGame',
                child: ListTile(
                  leading: const Icon(Icons.refresh),
                  title: Text("reinitialiser"),
                ),
              ),
              PopupMenuItem(
                value: 'quit',
                child: ListTile(
                  leading: const Icon(Icons.exit_to_app),
                  title: Text("Quitter"),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/facile');
              },
              child: Text("Facile"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/jeu_voyant');
              },
              child: Text("Moyen"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/jeu_voyant');
              },
              child: Text("Difficile"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/accueil');
              },
              child: Text("Acceuil"),
            ),
          ],
        ),
      ),
    );
  }
}
