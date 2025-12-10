import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'main.dart';

class FruitScreen extends ConsumerWidget {
  const FruitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 🧃 1️⃣ Watch the fruits (updates UI when state changes)
    final fruits = ref.watch(fruitProvider);

    // 🍓 2️⃣ Get the notifier (to call add, clear, toggle methods)
    final fruitNotifier = ref.read(fruitProvider.notifier);

    // 💖 3️⃣ Get how many favorites there are
    final favoriteCount = fruitNotifier.favoriteCount;

    return Scaffold(
      appBar: AppBar(
        title: Text('🍎 Favorite Fruits ($favoriteCount liked)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: fruitNotifier.clearFavorites, // ✅ fixed
            tooltip: 'Clear all favorites',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          final fruit = fruits[index];
          return ListTile(
            title: Text(fruit.name),
            trailing: IconButton(
              icon: Icon(
                fruit.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: fruit.isFavorite ? Colors.red : null,
              ),
              onPressed: () => fruitNotifier.toggleFavorite(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: fruitNotifier.addRandomFruit,
        child: const Icon(Icons.add),
      ),
    );
  }
}
