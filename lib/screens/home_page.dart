import 'package:flutter/material.dart';
import 'package:kuis_123230078/models/game_data.dart';
import 'package:kuis_123230078/screens/detail_page.dart';
import 'package:kuis_123230078/screens/login_page.dart';
import 'package:kuis_123230078/screens/profile_page.dart';

class HomePage extends StatelessWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome, $username"),
        actions: [
          Row(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(right: 24.0),
                child: IconButton(
                  icon: Icon(Icons.person),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfilePage(username: username),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(right: 24.0),
                child: IconButton(
                  icon: Icon(Icons.logout),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: gameList.length,
        itemBuilder: (context, index) {
          final game = gameList[index];
          return _GameCard(game: game);
        },
      ),
    );
  }
}

class _GameCard extends StatefulWidget {
  final GameStore game;

  const _GameCard({required this.game});

  @override
  State<_GameCard> createState() => _GameCardState();
}

class _GameCardState extends State<_GameCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(game: widget.game),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _GamePoster(imgUrl: widget.game.imageUrls[0]),
              const SizedBox(width: 12),
              Expanded(child: _GameInfo(game: widget.game)),
            ],
          ),
        ),
      ),
    );
  }
}

class _GamePoster extends StatelessWidget {
  final String imgUrl;

  const _GamePoster({required this.imgUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Image.network(imgUrl, width: 80, height: 80, fit: BoxFit.cover),
    );
  }
}

class _GameInfo extends StatelessWidget {
  final GameStore game;

  const _GameInfo({required this.game});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _GameTitleRow(game: game),
        const SizedBox(height: 4),
        Text(game.price, style: TextStyle(color: Colors.grey[700])),
      ],
    );
  }
}

class _GameTitleRow extends StatelessWidget {
  final GameStore game;

  const _GameTitleRow({required this.game});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            game.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ],
    );
  }
}
