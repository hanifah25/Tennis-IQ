import 'package:flutter/material.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: const [
        Icon(Icons.insights, size: 64, color: Color(0xFFC8F169)),
        SizedBox(height: 18),
        Text('Your progress, clearly.', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
        SizedBox(height: 8),
        Text('Your session history and performance charts will appear here as you record training.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60, height: 1.5)),
      ]),
    ),
  );
}
