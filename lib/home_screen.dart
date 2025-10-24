import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tech_trivia/trivia.dart';

import 'final_result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Trivia _trivia = Trivia();
  int score = 0;
  int remainingTime = 15;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    remainingTime = 15;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime == 0) {
        timer.cancel();
        _moveNext(auto: true);
      } else {
        setState(() => remainingTime--);
      }
    });
  }

  void _moveNext({bool auto = false}) {
    if (!auto) _timer?.cancel();
    setState(() {
      if (_trivia.theEnd()) {
        _timer?.cancel();
        _showFinalResults();
      } else {
        _trivia.otherTrivia();
        _startTimer();
      }
    });
  }

  void viewReply(int selectedIndex) {
    _trivia.recordAnswer(selectedIndex);
    if (_trivia.isCorrect(selectedIndex)) score++;
    _moveNext();
  }

  void _showFinalResults() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FinalResultsScreen(
          total: _trivia.totalQuestions,
          score: score,
          trivia: _trivia,
        ),
      ),
    ).then((_) {
      setState(() {
        score = 0;
        _trivia.startOver();
        _startTimer();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final options = _trivia.findOptions();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tech Trivia'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Time Left: $remainingTime s',
                style: const TextStyle(fontSize: 18, color: Colors.redAccent),
              ),
              const SizedBox(height: 10),
              Expanded(
                flex: 6,
                child: Center(
                  child: Text(
                    _trivia.findTrivia(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 22.0, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              ...List.generate(options.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.all(14),
                    ),
                    onPressed: () => viewReply(index),
                    child: Text(
                      options[index],
                      style: const TextStyle(fontSize: 18.0, color: Colors.white),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _trivia.previousTrivia();
                        _startTimer();
                      });
                    },
                    child: const Text(
                      'Previous',
                      style: TextStyle(fontSize: 18.0, color: Colors.black),
                    ),
                  ),
                  Text(
                    '${_trivia.currentIndex + 1} / ${_trivia.totalQuestions}',
                    style: const TextStyle(fontSize: 18.0),
                  ),
                  TextButton(
                    onPressed: _moveNext,
                    child: const Text(
                      'Next',
                      style: TextStyle(fontSize: 18.0, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


