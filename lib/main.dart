import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/providers/game_provider.dart';
import 'presentation/widgets/status_card.dart';
import 'presentation/widgets/input_section.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GameProvider(),
      child: const NumeroMagicoApp(),
    ),
  );
}

class NumeroMagicoApp extends StatelessWidget {
  const NumeroMagicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const GamePage(),
    );
  }
}

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    // context.watch: Escucha cambios para redibujar la UI
    final game = context.watch<GameProvider>();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('MAGIC NUMBER'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<GameProvider>().initGame(),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            StatusCard(
              message: game.message,
              isGameOver: game.isGameOver,
              hasWon: game.hasWon,
            ),
            const SizedBox(height: 30),
            if (!game.isGameOver)
              const InputSection()
            else
              ElevatedButton.icon(
                onPressed: () => context.read<GameProvider>().initGame(),
                icon: const Icon(Icons.replay),
                label: const Text('¿OTRA VEZ?'),
              ),
            const SizedBox(height: 40),
            // Uso de Row y Container para los intentos (Reto 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.favorite, color: Colors.red),
                const SizedBox(width: 8),
                Text('VIDAS: ${game.attemptsLeft}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}