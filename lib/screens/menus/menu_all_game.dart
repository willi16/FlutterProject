import 'package:flutter/material.dart';

class Menuprincipal extends StatelessWidget {
  const Menuprincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: const Text("Menu"),
        leading: IconButton(
            onPressed: (){},
            icon:const Icon(Icons.home),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/jeu_nombre');
              },
              child: Text("Jeu de nombres"),
            ),
            const SizedBox(height: 20,),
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
