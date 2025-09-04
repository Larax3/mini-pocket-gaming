import 'package:flutter/material.dart';

class RPSScreen extends StatelessWidget {
  const RPSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tic Tac Toe")),
      body: const Center(child: Text("Ovdje ide logika za Tic Tac Toe")),
    );
  }
}
