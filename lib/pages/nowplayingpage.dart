import 'package:flutter/material.dart';

class NowPlayingPage extends StatelessWidget {
  const NowPlayingPage({Key? key}) : super(key: key);

  Widget _buildNowPlayingSection() {
    final List<Map<String, String>> movies = [
      {'title': 'Shang-Chi: Legend of the Ten Rings', 'duration': '2h 12m', 'players': '4 players', 'image': 'assets/shangchi.jpg'},
      {'title': 'Batman v Superman: Dawn of Justice', 'duration': '2h 10m', 'players': '2 players', 'image': 'assets/batman.jpg'},
      {'title': 'Avengers: Infinity War', 'duration': '2h 29m', 'genre': 'Action, Sci-fi', 'image': 'assets/avengers.jpg'},
      {'title': 'Guardians Of The Galaxy', 'duration': '2h 2m', 'genre': 'Action, Sci-fi', 'image': 'assets/guardians.jpg'},
    ];

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Now Playing', style: TextStyle(color: Colors.white, fontSize: 20)),
      const SizedBox(height: 10),
      ...movies.map((movie) => _buildMovieCard(movie)).toList(),
    ]);
  }

  Widget _buildMovieCard(Map<String, String> movie) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
          child: Image.asset(
            movie['image']!,
            width: 100,
            height: 120,
            fit: BoxFit.cover,
            errorBuilder: (ctx, error, stack) => Container(width: 100, height: 120, color: Colors.black26, child: const Icon(Icons.broken_image, color: Colors.white24)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(movie['title']!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Duration: ${movie['duration']}', style: const TextStyle(color: Colors.white70)),
              if (movie.containsKey('players')) Text('Players: ${movie['players']}', style: const TextStyle(color: Colors.white70)),
              if (movie.containsKey('genre')) Text('Genre: ${movie['genre']}', style: const TextStyle(color: Colors.white70)),
            ]),
          ),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Now Playing')), body: SafeArea(child: Padding(padding: const EdgeInsets.all(16), child: SingleChildScrollView(child: _buildNowPlayingSection()))));
  }
}
