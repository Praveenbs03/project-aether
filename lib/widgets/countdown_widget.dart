import 'dart:async';

import 'package:flutter/material.dart';

class CountdownWidget extends StatefulWidget {
  const CountdownWidget({super.key});

  @override
  State<CountdownWidget> createState() => _CountdownWidgetState();
}

class _CountdownWidgetState extends State<CountdownWidget> {
  late Timer timer;

  final DateTime bossTime = DateTime.now().add(Duration(hours: 2));

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(Duration(microseconds: 100), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Duration remaining = bossTime.difference(DateTime.now());
    if (remaining.isNegative) {
      remaining = Duration.zero;
    }
    String two(int value) => value.toString().padLeft(2, '0');

    final hours = two(remaining.inHours);

    final minutes = two(remaining.inMinutes.remainder(60));

    final seconds = two(remaining.inSeconds.remainder(60));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'World Boss Countdown',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              '$hours:$minutes:$seconds',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
