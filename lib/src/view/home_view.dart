import 'package:flutter/material.dart';
import 'recording_view.dart';
import 'score_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.title});

  final String title;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  void _goToScore() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ScoreView()),
    );
  }

  void _goToRecordingA() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecordingView()),
    );
  }

  void _goToRecordingB() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecordingView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _goToRecordingA,
              child: const Text('Filmar A'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _goToScore,
              child: const Text('Iniciar Partida / Marcar Gols'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _goToRecordingB,
              child: const Text('Filmar B'),
            ),
          ],
        ),
      ),
    );
  }
}