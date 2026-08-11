import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(radius: 42, child: Icon(Icons.person, size: 42)),
          const SizedBox(height: 12),
          const Center(child: Text('PLAYER', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              title: const Text('Wallet Balance'),
              subtitle: const Text('Demo balance'),
              trailing: const Text('₹0'),
            ),
          ),
          Card(child: ListTile(title: const Text('Tournament History'), trailing: const Icon(Icons.chevron_right))),
          Card(child: ListTile(title: const Text('My Teams'), trailing: const Icon(Icons.chevron_right))),
          Card(child: ListTile(title: const Text('Settings'), trailing: const Icon(Icons.chevron_right))),
        ],
      ),
    );
  }
}
