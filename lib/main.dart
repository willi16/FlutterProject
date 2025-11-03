import 'package:all_games/screens/niveau/jeu_nombre/facile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

//import de l'app
import 'package:all_games/l10n/app_localizations.dart';
import 'package:all_games/screens/menus/jeu_nombre.dart';
import 'package:all_games/screens/menus/jeu_voyant.dart';
import 'package:all_games/screens/menus/menu_all_game.dart';
import 'locale_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => LocaleProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //Récupérer la langue actuelle depuis le provider
    final provider = Provider.of<LocaleProvider>(context);

    return MaterialApp(
      // home: Menuprincipal(),
      //supportedLocales: [Locale('en', 'US'), Locale('fr', 'FR')],
      
      //langue actuelle
      locale: provider.locale,

      supportedLocales: AppLocalizations.supportedLocales,
      // locale: Locale('fr', 'FR'), //force la langue
      //Délégués de traductions
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      initialRoute: '/accueil',
      routes: {
        '/accueil': (context) => Menuprincipal(),
        '/jeu_nombre': (context) => JeuNombre(),
        '/jeu_voyant': (context) => JeuVoyant(),
        '/facile' : (context) => Facile(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
