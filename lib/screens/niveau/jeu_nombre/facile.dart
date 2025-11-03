import 'dart:math';

import 'package:flutter/material.dart';

class Facile extends StatefulWidget {
  const Facile({super.key});

  @override
  State<Facile> createState() => _FacileState();
}

class _FacileState extends State<Facile> {
  int _selectedIndex = 0;
  final Random _random = Random();
  final TextEditingController _controller = TextEditingController();
  int _randomNumber = 0;
  int _attempts = 0;
  String _message = "";
  bool _gameOver = false;
  final List<int> _guesses = [];

  //Paramètres
  int _maxNumber = 10;
  int _maxAttempts = 5;

  //score temporaire
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _resetGame() {
    setState(() {
      _randomNumber = _random.nextInt(
        _maxNumber + 1,
      ); //nombre aléatoire selon paramètre
      _attempts = 0;
      _message = "";
      _controller.clear();
      _gameOver = false;
      _guesses.clear();
      _score = 0;
    });
  }

  void _checkGuess() {
    if (_gameOver) return;

    final guess = int.tryParse(_controller.text);

    if (guess == null || guess < 0 || guess > _maxNumber) {
      setState(() {
        _message = 'Entrez un nombre valide entre 0 et $_maxNumber';
      });
      return;
    }

    setState(() {
      _attempts++;
      _guesses.add(guess);

      if (guess == _randomNumber) {
        _score = max(0, 100 - (_attempts - 1) * 10);
        _message =
            'Bravo !! Le nombre était $_randomNumber.\n'
            'Ton score : $_score points.';
        _gameOver = true;
      } else if (_attempts >= _maxAttempts) {
        _score = 0;
        _message = 'Perdu! Le nombre était $_randomNumber.\n'
        'Ton score : $_score points.';
        _gameOver = true;
      } else if (guess < _randomNumber) {
        _message = 'Trop petit! Tentative $_attempts/$_maxAttempts';
      } else {
        _message = 'Trop grand! Tentative $_attempts/$_maxAttempts';
      }
      _controller.clear();
    });
  }

  Widget _buildGameBody() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //affichage du score temporaire
          Text(
            'Score actuel : $_score',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color:Colors.teal,
            ),
          ),
          Text(
            'Devine le nombre (0 - $_maxNumber)',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: 'Entre ton nombre ici',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _checkGuess,
            icon: const Icon(Icons.check),
            label: const Text('Valider'),
          ),
          const SizedBox(height: 20),
          Text(
            _message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: _gameOver ? Colors.redAccent : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryPage() {
    return Center(
      child: _guesses.isEmpty
          ? const Text(
              'Aucune tentative pour l’instant.',
              style: TextStyle(fontSize: 20),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Historique des tentatives',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                ..._guesses.map(
                  (g) => Text('➡️$g', style: const TextStyle(fontSize: 18)),
                ),
              ],
            ),
    );
  }

  Widget _buildSettingsPage() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Paramètres du jeu',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Nombre max:', style: TextStyle(fontSize: 18)),
              DropdownButton<int>(
                value: _maxNumber,
                items: [10, 20, 50, 100]
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _maxNumber = value!;
                    _resetGame();
                  });
                },
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tentatives max:', style: TextStyle(fontSize: 18)),
              DropdownButton<int>(
                value: _maxAttempts,
                items: [3, 5, 7, 10]
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _maxAttempts = value!;
                    _resetGame();
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 80),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(child: _buildGameBody()),
            ),
          );
        },
      ),
      _buildHistoryPage(),
      _buildSettingsPage(),
    ];
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          'Jeu de Devinette',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 4,
        shadowColor: Colors.tealAccent,
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: pages[_selectedIndex],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 160.0),
        child: FloatingActionButton.extended(
          onPressed: _resetGame,
          icon: const Icon(Icons.refresh),
          label: const Text('Rejouer'),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            backgroundColor: Colors.white,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.teal.shade700,
            unselectedItemColor: Colors.grey.shade500,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
            showUnselectedLabels: true,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.videogame_asset_outlined),
                activeIcon: Icon(Icons.videogame_asset),
                label: 'Jeu',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search_outlined),
                activeIcon: Icon(Icons.search),
                label: 'Recherche',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined),
                activeIcon: Icon(Icons.settings),
                label: 'Paramètres',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
