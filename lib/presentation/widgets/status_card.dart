import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final String message;
  final bool isGameOver;
  final bool hasWon;

  const StatusCard({super.key, required this.message, required this.isGameOver, required this.hasWon});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 40),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))],
          ),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        // CircleAvatar como badge usando Positioned (Reto 1)
        CircleAvatar(
          radius: 40,
          backgroundColor: isGameOver ? (hasWon ? Colors.green : Colors.red) : Colors.amber,
          child: Icon(
            isGameOver ? (hasWon ? Icons.emoji_events : Icons.close) : Icons.question_mark,
            size: 40, color: Colors.white,
          ),
        ),
      ],
    );
  }
}