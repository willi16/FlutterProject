import 'package:flutter/material.dart';

class JeuVoyant extends StatelessWidget {
  const JeuVoyant({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hello")),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/accueil');
              },
              child: Text("Jeu de nombres"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/jeu_voyant');
              },
              child: Text("Jeu des clairevoyants"),
            ),
          ],
        ),
      ),
    );
  }
  
}