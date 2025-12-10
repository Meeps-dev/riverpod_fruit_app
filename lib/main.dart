import 'fruit_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_practice/home_screen.dart';

final fruitProvider = NotifierProvider<FruitNotifier, List<Fruit>>(
  FruitNotifier.new,
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🐝 1️⃣ Initialize Hive
  await Hive.initFlutter();

  // 🐝 2️⃣ Open a box (a small container for data)
  await Hive.openBox('fruitsBox');

  // 🐝 3️⃣ Wrap app in ProviderScope so Riverpod can work
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hive + Riverpod Fruits',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const FruitScreen(),
    );
  }
}
