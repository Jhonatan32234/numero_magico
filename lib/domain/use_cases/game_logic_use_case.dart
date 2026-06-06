import '../entities/game_result.dart';

class GameLogicUseCase {
  GameResult processGuess({
    required int guess,
    required int targetNumber,
    required int currentAttempts,
  }) {
    final newAttempts = currentAttempts - 1;

    if (guess == targetNumber) {
      return GameResult(
        attemptsLeft: newAttempts,
        message: '¡EXCELENTE! El número era $targetNumber.',
        hasWon: true,
        isGameOver: true,
      );
    }

    if (newAttempts <= 0) {
      return GameResult(
        attemptsLeft: 0,
        message: '¡GAME OVER! El número era $targetNumber.',
        hasWon: false,
        isGameOver: true,
      );
    }

    final difference = (guess - targetNumber).abs();
    final proximity = difference > 15 ? 'por MUCHO' : 'por POCO';
    final direction = guess > targetNumber ? 'te PASASTE' : 'te FALTÓ';

    return GameResult(
      attemptsLeft: newAttempts,
      message: 'No... $direction $proximity.',
      hasWon: false,
      isGameOver: false,
    );
  }
}