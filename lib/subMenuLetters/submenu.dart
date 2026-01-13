import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logoped_app/game_core.dart';
import 'package:logoped_app/gamesettings.dart';

class SubmenuLetter1 extends StatelessWidget {
  const SubmenuLetter1({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: const Color(0xFFF5F7FF),
          body: const SubMenuScreen(),
        ),
      ),
    );
  }
}

class SubMenuScreen extends ConsumerWidget {
  const SubMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 80),
          const Text(
            'Выберите' + '\nсложность',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              fontFamily: 'Arial',
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Звук Р',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 11,
              fontFamily: 'Arial',
            ),
          ),
          const SizedBox(height: 10),

          DifficultyButton(
            label: 'Легко',
            difficulty: '5 пар карточек',
            circleColor: Colors.green,
            onCardTap: () async {
              // Действие при нажатии на карту "Легко"
              await ref
                  .read(gameSettingsProvider.notifier)
                  .setDifficulty('easy');
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GameScreen()),
                );
              }
            },
          ),
          SizedBox(height: 20),
          DifficultyButton(
            label: 'Средне',
            difficulty: '10 пар карточек',
            circleColor: Colors.yellow,
            onCardTap: () async {
              // Действие при нажатии на карту "Средне"
              await ref
                  .read(gameSettingsProvider.notifier)
                  .setDifficulty('medium');
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GameScreen()),
                );
              }
            },
          ),
          SizedBox(height: 20),
          DifficultyButton(
            label: 'Сложно',
            difficulty: '15 пар карточек',
            circleColor: Colors.red,
            onCardTap: () async {
              // Действие при нажатии на карту "Сложно"
              await ref
                  .read(gameSettingsProvider.notifier)
                  .setDifficulty('hard');
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GameScreen()),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

class DifficultyButton extends Card {
  final String label;
  final String difficulty;
  final Color circleColor;
  final VoidCallback? _onCardTap;

  const DifficultyButton({
    super.key,
    required this.label,
    required this.difficulty,
    required this.circleColor,
    VoidCallback? onCardTap,
  }) : _onCardTap = onCardTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        _onCardTap!();
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: SizedBox(
          width: 300,
          height: 150,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.circle, size: 50, color: circleColor),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(difficulty, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
