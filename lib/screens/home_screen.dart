
import 'package:flutter/material.dart';
import '../widgets/feature_tile.dart';
import '../widgets/section_title.dart';
import 'stroke_analysis_screen.dart';
import 'movement_lab_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenServeLab,
  });

  final VoidCallback onOpenServeLab;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const Text(
            'PLAY SMARTER.',
            style: TextStyle(
              color: Color(0xFFC8F169),
              letterSpacing: 3,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Elevate your game.',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your personal tennis performance companion.',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF244333), Color(0xFF14271F)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'SERVE PERFORMANCE',
                      style: TextStyle(
                        letterSpacing: 1.4,
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.bolt, color: Color(0xFFC8F169)),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  '-- km/h',
                  style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Record a serve to start building your stats.',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
                const SizedBox(height: 18),
                Container(height: 1, color: Colors.white12),
                const SizedBox(height: 14),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Metric(label: 'SESSIONS', value: '0'),
                    _Metric(label: 'SERVES', value: '0'),
                    _Metric(label: 'ACCURACY', value: '--'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const SectionTitle('Explore your game', trailing: 'VIEW ALL'),
          const SizedBox(height: 14),
          FeatureTile(
            icon: Icons.speed,
            title: 'Serve Lab',
            subtitle: 'Record and review your serve',
            onTap: onOpenServeLab,
          ),
          FeatureTile(
  icon: Icons.sports_tennis,
  title: 'Stroke Analysis',
  subtitle: 'Analyze your tennis stroke technique',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StrokeAnalysisScreen(),
      ),
    );
  },
),
FeatureTile(
  icon: Icons.directions_run,
  title: 'Movement Lab',
  subtitle: 'Track agility and court movement',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MovementLabScreen(),
      ),
    );
  },
),
          const SizedBox(height: 12),
          const Text(
            'TENNIS IQ • TRAIN WITH PURPOSE',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white30,
              fontSize: 10,
              letterSpacing: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 9,
              letterSpacing: 1,
            ),
          ),
        ],
      );
}
