📱 RiverFruit — A Clean Riverpod State Management Demo

A lightweight Flutter application showcasing modern state management using Riverpod, clean folder structure, and reactive UI updates.
Built for scalability, readability, and a joyful developer experience. 🍃✨

🚀 Features

🔄 Reactive State Management using Riverpod (Notifier + AsyncNotifier patterns)

🧩 Clean Architecture folder structure (presentation, domain, data)

🍎 Favorite Fruit Demo showing how to manage local state cleanly

⚡ Hot Reload Friendly: UI updates instantly on state changes

📐 Beginner-friendly and production-ready code patterns

📂 Project Structure
lib/
 ├── main.dart
 ├── features/
 │    └── fruits/
 │          ├── presentation/
 │          │      └── fruit_screen.dart
 │          ├── application/
 │          │      └── fruit_notifier.dart
 │          └── domain/
 │                 └── fruit_model.dart
 └── core/
       └── widgets/


Each layer has a purpose, like a well-organized kitchen:

domain holds your models (pure, simple)

application holds your business logic (Riverpod Notifiers)

presentation holds your UI (Flutter widgets)

🛠️ Tech Stack
Tool	Purpose
Flutter	UI
Riverpod	State management
Dart	Core language
Material 3	UI Components
▶️ Running the App

Install packages:

flutter pub get


Run on device:

flutter run

📦 State Management Logic (Riverpod)

Example Notifier used for managing favorite fruit count:

class FruitNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void addFavorite() {
    state++;
  }

  void removeFavorite() {
    if (state > 0) state--;
  }
}

final fruitProvider = NotifierProvider<FruitNotifier, int>(() {
  return FruitNotifier();
});

🖼️ UI Example (ConsumerWidget)
class FruitScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(fruitProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Fruit Counter")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Favorite Count: $count"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => ref.read(fruitProvider.notifier).addFavorite(),
              child: Text("Add"),
            ),
          ],
        ),
      ),
    );
  }
}

🌍 GitHub Setup Instructions

Follow these commands inside your project folder:

1) Initialize Git
git init

2) Add all files
git add .

3) Commit
git commit -m "Initial Riverpod project"

4) Add remote

Replace yourusername and your-repo-name:

git remote add origin https://github.com/yourusername/your-repo-name.git

5) Push
git push -u origin main


If your default branch is master, then:

git push -u origin master

🤝 Contribution

PRs are welcome. Open issues anytime.
The code is intentionally simple for beginners learning Riverpod.

📜 License

MIT License — use it freely in your own projects.
