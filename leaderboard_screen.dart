import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final teams = ['UG Empire', 'Desi Gamers', 'Titanium Army', 'Legend Squad', 'Team Hawk'];
    final points = [1250, 1120, 980, 870, 760];

    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: teams.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) => Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('${i + 1}')),
            title: Text(teams[i], style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: Text('${points[i]} pts'),
          ),
        ),
      ),
    );
  }
}
