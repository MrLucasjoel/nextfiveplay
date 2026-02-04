import 'package:flutter/material.dart';

class ScoreView extends StatefulWidget {
  const ScoreView({super.key});

  @override
  State<ScoreView> createState() => _ScoreViewState();
}

class _ScoreViewState extends State<ScoreView> {
  int scoreA = 0;
  int scoreB = 0;

  void _incrementScoreA() {
    setState(() {
      scoreA++;
    });
  }

  void _incrementScoreB() {
    setState(() {
      scoreB++;
    });
  }

  void _resetScores() {
    setState(() {
      scoreA = 0;
      scoreB = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marcar Gols'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Placar: Time A $scoreA - Time B $scoreB',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _incrementScoreA,
                  child: const Text('Gol Time A'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _incrementScoreB,
                  child: const Text('Gol Time B'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _resetScores,
              child: const Text('Reiniciar Placar'),
            ),
          ],
        ),
      ),
    );
  }
}