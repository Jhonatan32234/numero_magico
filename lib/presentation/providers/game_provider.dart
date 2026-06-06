import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/use_cases/game_logic_use_case.dart';

class GameProvider extends ChangeNotifier {
  final GameLogicUseCase _useCase = GameLogicUseCase();

  late int _targetNumber;
  int _attemptsLeft = 6;
  String _message = '¡Adivina el número (1-100)!';
  bool _isGameOver = false;
  bool _hasWon = false;

  // Getters
  int get attemptsLeft => _attemptsLeft;
  String get message => _message;
  bool get isGameOver => _isGameOver;
  bool get hasWon => _hasWon;

  GameProvider() {
    initGame();
  }

  void initGame() {
    _targetNumber = Random().nextInt(100) + 1;
    _attemptsLeft = 6;
    _message = '¡Adivina el número (1-100)!';
    _isGameOver = false;
    _hasWon = false;
    notifyListeners();
  }

  void makeGuess(int guess) {
    if (_isGameOver) return;

    final result = _useCase.processGuess(
      guess: guess,
      targetNumber: _targetNumber,
      currentAttempts: _attemptsLeft,
    );

    _attemptsLeft = result.attemptsLeft;
    _message = result.message;
    _isGameOver = result.isGameOver;
    _hasWon = result.hasWon;

    notifyListeners();
  }
}