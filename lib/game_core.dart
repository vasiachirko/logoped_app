import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logoped_app/gamesettings.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  /// ===== СОСТОЯНИЕ ИГРЫ =====
  List<GameCard> cards = [];
  bool _isInitialized = false;

  /// ===== BUILD =====
  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(gameSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory Game'),
        automaticallyImplyLeading: false,
      ),
      body: settingsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (e, _) => Center(
          child: Text('Ошибка: $e'),
        ),

        /// ⬇️ ВОТ ЗДЕСЬ ВСЁ СВЯЗЫВАЕТСЯ
        data: (settings) {
          _initGameIfNeeded(settings);

          /// ⬇️ _buildGameUI ВЫЗЫВАЕТСЯ ЗДЕСЬ
          return _buildGameUI();
        },
      ),
    );
  }

  /// ===== ИНИЦИАЛИЗАЦИЯ ИГРЫ =====
  void _initGameIfNeeded(GameSettings settings) {
    if (_isInitialized) return;

    cards = generateCards(settings.pairsCount);
    _isInitialized = true;
  }

  /// ===== UI ИГРЫ =====
  Widget _buildGameUI() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cards.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () => onCardTap(index),
          child: _buildCard(cards[index]),
        );
      },
    );
  }

  /// ===== ОТОБРАЖЕНИЕ КАРТОЧКИ =====
  Widget _buildCard(GameCard card) {
    return Container(
      decoration: BoxDecoration(
        color: {card.isOpen: Colors.white, card.isMatched: Colors.green}[true] ?? Colors.blue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Animation(card: card),
    );
  }

  /// ===== ЛОГИКА НАЖАТИЯ =====
  void onCardTap(int index) {
    if (cards[index].isOpen || cards[index].isMatched) return;

    setState(() {
      cards[index].isOpen = true;
    });

    final openedCards =
        cards.where((c) => c.isOpen && !c.isMatched).toList();

    if (openedCards.length == 2) {
      _checkMatch(openedCards);
    }
  }

  /// ===== ПРОВЕРКА СОВПАДЕНИЯ =====
  void _checkMatch(List<GameCard> openedCards) {
    if (openedCards[0].icon == openedCards[1].icon) {
      setState(() {
        for (final card in openedCards) {
          card.isMatched = true;
        }
      });
    } else {
      Future.delayed(const Duration(milliseconds: 800), () {
        setState(() {
          for (final card in openedCards) {
            card.isOpen = false;
          }
        });
      });
    }
  }
}



class GameCard {
  final IconData icon;
  bool isOpen;
  bool isMatched;

  GameCard({
    required this.icon, 
    this.isOpen = false, 
    this.isMatched = false});

}

List<GameCard> generateCards(int pairsCount) {
  final icons = [
    Icons.star,
    Icons.favorite,
    Icons.cake,
    Icons.face,
    Icons.home,
    Icons.pets,
    Icons.flight,
    Icons.music_note,
    Icons.sports_esports,
    Icons.work,
    Icons.school,
    Icons.shopping_cart,
    Icons.directions_car,
  ];

  final selectedIcons = icons.take(pairsCount).toList();

  final cards = <GameCard>[];
  for (final icon in selectedIcons) {
    cards.add(GameCard(icon: icon));
    cards.add(GameCard(icon: icon));
  }

  cards.shuffle();
  return cards;
}

class Animation extends StatelessWidget {
  final GameCard card;

  const Animation({super.key, required this.card});


  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, animation) {
          final rotateAnim = Tween(begin: pi, end: 0.0).animate(animation);
          return AnimatedBuilder(
            animation: rotateAnim,
            child: child,
            builder: (context, child) {
              final isUnder = ValueKey(card.isOpen) != child!.key;
              var tilt = (animation.value - 0.5).abs() - 0.5;
              tilt *= isUnder ? -0.003 : 0.003;

              final value = rotateAnim.value;
              return Transform(
                transform: Matrix4.rotationY(value)..setEntry(3, 0, tilt),
                alignment: Alignment.center,
                child: child,
              );
            },
          );
        },
        layoutBuilder: (widget, list) => Stack(children: [widget!, ...list]),
        child: card.isOpen || card.isMatched
            ? _buildFront()
            : _buildBack(),
      );
  }

  Widget _buildFront() => Container(
        key: ValueKey(true),
        decoration: BoxDecoration(
          color: card.isMatched ? Colors.green.shade200 : Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Icon(card.icon, size: 40, color: Colors.black),
        ),
      );

  Widget _buildBack() => Container(
        key: ValueKey(false),
        decoration: BoxDecoration(
          color: Colors.blue.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Icon(Icons.help_outline, size: 32, color: Colors.white),
        ),
      );
}
