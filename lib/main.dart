import 'package:flutter/material.dart';
import 'package:logoped_app/subMenuLetters/submenu.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF5F7FF),
        body: SoundSelectionScreen(),
        bottomNavigationBar: BottomNavBar(),
      ),
    );
  }
}

final List<String> sounds1 = ['Р', 'Л', 'Ш'];
final List<String> sounds2 = ['Ж', 'З', 'С'];

class SoundSelectionScreen extends StatelessWidget {
  const SoundSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 160),
          const Text(
            'Выберите' + '\nпроблемный звук',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              fontFamily: 'Arial',
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Игра "Мемори" для отработки произношения',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 11,
              fontFamily: 'Arial',
            ),
          ),
          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MainScreenLetterButton(letter: sounds1[0], subMenuWidget: const SubmenuLetter1()),
              const SizedBox(width: 20),
              MainScreenLetterButton(letter: sounds1[1], subMenuWidget: const SubmenuLetter1()),
              const SizedBox(width: 20),
              MainScreenLetterButton(letter: sounds1[2], subMenuWidget: const SubmenuLetter1()),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MainScreenLetterButton(letter: sounds2[0], subMenuWidget: const SubmenuLetter1()),
              const SizedBox(width: 20),
              MainScreenLetterButton(letter: sounds2[1], subMenuWidget: const SubmenuLetter1()),
              const SizedBox(width: 20),
              MainScreenLetterButton(letter: sounds2[2], subMenuWidget: const SubmenuLetter1()),
            ],
          ),
        ],
      ),
    );
  }
}

class MainScreenLetterButton extends Card {
  final String letter;
  final StatelessWidget subMenuWidget;

  const MainScreenLetterButton({super.key, required this.letter, required this.subMenuWidget});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => subMenuWidget),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: SizedBox(
          width: 90,
          height: 130,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                letter,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text("15 слов", style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          NavigationBarButton(
            icon: Icons.videogame_asset,
            label: 'Проблемный звук',
            isActive: true,
          ),
          const SizedBox(width: 20),
          NavigationBarButton(
            icon: Icons.auto_fix_high,
            label: 'Конструктор уровня',
          ),
        ],
      ),
    );
  }
}

class NavigationBarButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const NavigationBarButton({
    super.key,
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: isActive ? Colors.blue : Colors.grey),
        Text(
          label,
          style: TextStyle(color: isActive ? Colors.blue : Colors.grey),
        ),
      ],
    );
  }
}
