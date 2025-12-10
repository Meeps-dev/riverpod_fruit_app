import 'dart:convert';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Simple model (same as before)
class Fruit {
  final String name;
  final bool isFavorite;
  Fruit({required this.name, this.isFavorite = false});

  Map<String, dynamic> toMap() => {'name': name, 'isFavorite': isFavorite};

  factory Fruit.fromMap(Map<String, dynamic> map) {
    return Fruit(
      name: map['name'] as String,
      isFavorite: map['isFavorite'] as bool,
    );
  }
}

class FruitNotifier extends Notifier<List<Fruit>> {
  late final Box _box;

  @override
  List<Fruit> build() {
    // Ensure the box is opened in main() before runApp
    _box = Hive.box('fruitsBox');

    final saved = _box.get('fruits');
    if (saved != null && saved is String) {
      try {
        final List decoded = jsonDecode(saved) as List;
        return decoded
            .map((e) => Fruit.fromMap(Map<String, dynamic>.from(e as Map)))
            .toList();
      } catch (_) {
        // If parsing fails, return default list
      }
    }
    // default items if nothing saved
    return [
      Fruit(name: 'Apple'),
      Fruit(name: 'Banana'),
      Fruit(name: 'Mango'),
      Fruit(name: 'Orange'),
    ];
  }

  // ---------- private helper to persist current state ----------
  void _saveToHive() {
    final List<Map<String, dynamic>> asMaps = state
        .map((f) => f.toMap())
        .toList();
    _box.put('fruits', jsonEncode(asMaps));
  }

  // <<< ADD THIS GETTER >>>
  int get favoriteCount => state.where((f) => f.isFavorite).length;

  // ---------- state-modifying methods ----------
  void toggleFavorite(int index) {
    state = [
      for (int i = 0; i < state.length; i++)
        if (i == index)
          Fruit(name: state[i].name, isFavorite: !state[i].isFavorite)
        else
          state[i],
    ];
    _saveToHive(); // persist change
  }

  void addRandomFruit() {
    final fruitNames = [
      'Pineapple',
      'Strawberry',
      'Grapes',
      'Watermelon',
      'Papaya',
      'Blueberry',
      'Kiwi',
      'Cherry',
    ];
    final randomName = fruitNames[Random().nextInt(fruitNames.length)];
    state = [...state, Fruit(name: randomName)];
    _saveToHive(); // persist change
  }

  void clearFavorites() {
    state = state.map((f) => Fruit(name: f.name, isFavorite: false)).toList();
    _saveToHive(); // persist change
  }

  void clearAllFruits() {
    state = [];
    _saveToHive(); // persist change
  }
}

// Provider

final fruitProvider = NotifierProvider<FruitNotifier, List<Fruit>>(
  () => FruitNotifier(),
);
