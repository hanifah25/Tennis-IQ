import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const CircleAvatar(radius: 42, backgroundColor: Color(0xFF244333), child: Icon(Icons.person, size: 42, color: Color(0xFFC8F169))),
      const SizedBox(height: 16),
      const Center(child: Text('Tennis Player', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900))),
      const Center(child: Text('Beginner • Edit profile coming soon', style: TextStyle(color: Colors.white54))),
      const SizedBox(height: 28),
      _item(Icons.person_outline, 'Player details'),
      _item(Icons.settings_outlined, 'App settings'),
      _item(Icons.help_outline, 'Help & support'),
      _item(Icons.info_outline, 'About Tennis IQ'),
    ],
  );

  Widget _item(IconData icon, String title) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: const Color(0xFF14271F), borderRadius: BorderRadius.circular(16)),
    child: Row(children: [Icon(icon, color: const Color(0xFFC8F169)), const SizedBox(width: 14), Text(title)]),
  );
}
