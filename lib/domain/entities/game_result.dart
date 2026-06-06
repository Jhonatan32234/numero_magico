class GameResult {
  final int attemptsLeft;
  final String message;
  final bool isGameOver;
  final bool hasWon;

  GameResult({
    required this.attemptsLeft,
    required this.message,
    required this.isGameOver,
    required this.hasWon,
  });
}