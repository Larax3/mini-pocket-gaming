import 'package:flutter/material.dart';

class TTTScreen extends StatelessWidget {
  const TTTScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tic Tac Toe")),
      body: const Center(child: Text("Ovdje ide logika za Tic Tac Toe")),
    );
  }
}
