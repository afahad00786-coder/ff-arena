import 'package:flutter/material.dart';
import '../../models/tournament_model.dart';

class TournamentDetailScreen extends StatelessWidget {
  final Tournament tournament;
  const TournamentDetailScreen({super.key, required this.tournament});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tournament Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(colors: [Color(0xFF4C1D95), Color(0xFF111827)]),
            ),
            child: Center(
              child: Text(tournament.title, textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            ),
          ),
          const SizedBox(height: 16),
          Text(tournament.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _row('Mode', tournament.mode),
          _row('Map', tournament.map),
          _row('Slots', '${tournament.joinedSlots}/${tournament.maxSlots}'),
          _row('Entry Fee', '₹${tournament.entryFee}'),
          _row('Prize Pool', '₹${tournament.prizePool}'),
          _row('Status', tournament.status),
          const SizedBox(height: 24),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
            onPressed: () => _join(context),
            child: const Text('JOIN TOURNAMENT'),
          ),
        ],
      ),
    );
  }

  Widget _row(String a, String b) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(a), Text(b, style: const TextStyle(fontWeight: FontWeight.bold))],
    ),
  );

  void _join(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Registration'),
        content: Text('Demo registration for ${tournament.title}. Firebase registration will be connected next.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }
}
