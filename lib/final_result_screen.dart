import 'package:flutter/material.dart';
import 'package:tech_trivia/trivia.dart';

class FinalResultsScreen extends StatelessWidget {
  final int total;
  final int score;
  final Trivia trivia;

  const FinalResultsScreen({
    super.key,
    required this.total,
    required this.score,
    required this.trivia,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Final Results'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: total + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Your Score: $score / $total',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            );
          }

          final qIndex = index - 1;
          final questionText = trivia.getQuestionText(qIndex);
          final correctIndex = trivia.getCorrectAnswerIndex(qIndex);
          final options = trivia.getOptions(qIndex);
          final userAnswer = trivia.userAnswers[qIndex];
          final isCorrect = userAnswer == correctIndex;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Q${index}: $questionText',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text(
                        'Your answer: ',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        userAnswer != null ? options[userAnswer] : 'No answer',
                        style: TextStyle(
                          color: isCorrect ? Colors.green : Colors.red,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  if (!isCorrect) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Text(
                          'Correct answer: ',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          options[correctIndex],
                          style: const TextStyle(color: Colors.green, fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(14)),
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Restart Quiz', style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}