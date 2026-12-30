import 'package:flutter/material.dart';
import '../widgets/feature_tile.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      Text('BUILD YOUR GAME', style: TextStyle(color: Color(0xFFC8F169), letterSpacing: 2, fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      Text('Training plans', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
      SizedBox(height: 8),
      Text('Structured practice ideas for every level.', style: TextStyle(color: Colors.white60)),
      SizedBox(height: 22),
      FeatureTile(icon: Icons.sports_tennis, title: 'Serve fundamentals', subtitle: 'Technique, rhythm, and placement'),
      FeatureTile(icon: Icons.track_changes, title: 'Consistency drills', subtitle: 'Build reliable rally patterns'),
      FeatureTile(icon: Icons.directions_run, title: 'Footwork & agility', subtitle: 'Move efficiently around the court'),
    ],
  );
}
