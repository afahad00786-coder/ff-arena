import 'package:flutter/material.dart';
import '../../models/tournament_model.dart';
import '../tournaments/tournament_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<Tournament> get tournaments => [
    Tournament(
      id: 'demo1',
      title: 'FF Arena Cup',
      mode: 'Squad',
      entryFee: 50,
      prizePool: 5000,
      maxSlots: 48,
      joinedSlots: 36,
      map: 'Bermuda',
      matchTime: DateTime(2026, 8, 20, 18),
      status: 'UPCOMING',
    ),
    Tournament(
      id: 'demo2',
      title: 'Warriors Duo',
      mode: 'Duo',
      entryFee: 20,
      prizePool: 2000,
      maxSlots: 32,
      joinedSlots: 18,
      map: 'Bermuda',
      matchTime: DateTime(2026, 8, 21, 19),
      status: 'UPCOMING',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            title: const Text('FF ARENA', style: TextStyle(fontWeight: FontWeight.w900)),
            actions: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
            ],
          ),
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF32116E), Color(0xFF111827)],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PLAY TO WIN', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  SizedBox(height: 4),
                  Text('BE THE CHAMPION', style: TextStyle(color: Color(0xFFFFC400), fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text('Join tournaments and compete with players.'),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text('Upcoming Tournaments', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                final t = tournaments[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF3B1C75),
                      child: Text(t.mode[0]),
                    ),
                    title: Text(t.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${t.mode} • ${t.joinedSlots}/${t.maxSlots} slots\nEntry ₹${t.entryFee} • Prize ₹${t.prizePool}'),
                    isThreeLine: true,
                    trailing: FilledButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => TournamentDetailScreen(tournament: t)),
                      ),
                      child: const Text('JOIN'),
                    ),
                  ),
                );
              },
              childCount: tournaments.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}
