import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import 'tournament_detail_screen.dart';

class TournamentListScreen extends StatelessWidget {
  const TournamentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = HomeScreen().tournaments;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text('Tournaments')),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: data.length,
          itemBuilder: (_, i) => Card(
            child: ListTile(
              title: Text(data[i].title),
              subtitle: Text('${data[i].mode} • Prize ₹${data[i].prizePool}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TournamentDetailScreen(tournament: data[i])),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
