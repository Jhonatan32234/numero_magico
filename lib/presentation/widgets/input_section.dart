import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class InputSection extends StatefulWidget {
  const InputSection({super.key});

  @override
  State<InputSection> createState() => _InputSectionState();
}

class _InputSectionState extends State<InputSection> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(); // Inicialización del estado local
  }

  @override
  void dispose() {
    _controller.dispose(); // Limpieza para evitar fugas de memoria
    super.dispose();
  }

  void _sendGuess() {
    final value = int.tryParse(_controller.text);
    if (value != null) {
      context.read<GameProvider>().makeGuess(value);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Tu apuesta (1-100)',
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          ),
          onSubmitted: (_) => _sendGuess(),
        ),
        const SizedBox(height: 15),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          onPressed: _sendGuess,
          child: const Text('ADIVINAR'),
        ),
      ],
    );
  }
}