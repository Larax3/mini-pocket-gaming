import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'Tic Tac Toe',
        'route': '/ticTacToe',
        'color': Colors.orange,
        'icon': Icons.grid_3x3,
        'cross': 2,
        'main': 1,
      },
      {
        'title': 'Memory Game',
        'route': '/memoryGame',
        'color': Colors.green,
        'icon': Icons.memory,
        'cross': 2,
        'main': 2,
      },
      {
        'title': 'Snake',
        'route': '/snakeGame',
        'color': Colors.red,
        'icon': Icons.sports_esports,
        'cross': 2,
        'main': 2,
      },
      {
        'title': 'Rock Paper Scissors',
        'route': '/rockPaperScissors',
        'color': Colors.purple,
        'icon': Icons.sports_handball,
        'cross': 2,
        'main': 2,
      },
      {
        'title': 'Results',
        'route': '/results',
        'color': Colors.blueGrey,
        'icon': Icons.bar_chart,
        'cross': 1, // manja kartica
        'main': 1,
      },
      {
        'title': 'Settings',
        'route': '/settings',
        'color': Colors.blueGrey,
        'icon': Icons.settings,
        'cross': 1, // manja kartica
        'main': 1,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Mini Pocket Gaming")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: AlignedGridView.count(
          crossAxisCount: 2, // kontroliramo koliko "kolona" ima cijeli grid
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return GridTileWidget(item: item);
          },
        ),
      ),
    );
  }
}

class GridTileWidget extends StatelessWidget {
  final Map<String, dynamic> item;
  const GridTileWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, item['route']),
      child: Container(
        decoration: BoxDecoration(
          color: item['color'],
          borderRadius: BorderRadius.circular(7),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item['icon'], size: 40, color: Colors.white),
            const SizedBox(height: 8),
            Text(
              item['title'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
