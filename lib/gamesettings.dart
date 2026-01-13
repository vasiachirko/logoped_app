import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ===== МОДЕЛЬ =====
class GameSettings {
  final int level;
  final String difficulty;

  const GameSettings({
    required this.level,
    required this.difficulty,
  });

  factory GameSettings.initial() {
    return const GameSettings(
      level: 1,
      difficulty: 'easy',
    );
  }

  /// ===== ГЕТТЕРЫ =====

  bool get isEasy => difficulty == 'easy';
  bool get isMedium => difficulty == 'medium';
  bool get isHard => difficulty == 'hard';

  int get pairsCount {
    switch (difficulty) {
      case 'easy':
        return 4;
      case 'medium':
        return 8;
      case 'hard':
        return 12;
      default:
        return 4;
    }
  }

  GameSettings copyWith({
    int? level,
    String? difficulty,
  }) {
    return GameSettings(
      level: level ?? this.level,
      difficulty: difficulty ?? this.difficulty,
    );
  }
}

/// ===== PROVIDER =====

final gameSettingsProvider =
    AsyncNotifierProvider<GameSettingsNotifier, GameSettings>(
  GameSettingsNotifier.new,
);

/// ===== NOTIFIER =====

class GameSettingsNotifier extends AsyncNotifier<GameSettings> {
  /// ⬇️ вызывается автоматически при первом read/watch
  @override
  Future<GameSettings> build() async {
    final prefs = await SharedPreferences.getInstance();

    return GameSettings(
      level: prefs.getInt('level') ?? 1,
      difficulty: prefs.getString('difficulty') ?? 'easy',
    );
  }

  /// ===== МЕТОДЫ ИЗМЕНЕНИЯ =====

  Future<void> setDifficulty(String newDifficulty) async {
    final prefs = await SharedPreferences.getInstance();

    // переводим состояние в loading (опционально, но правильно)
    state = const AsyncLoading();

    await prefs.setString('difficulty', newDifficulty);

    // обновляем state
    state = AsyncData(
      state.value!.copyWith(difficulty: newDifficulty),
    );
  }

  Future<void> setLevel(int newLevel) async {
    final prefs = await SharedPreferences.getInstance();

    state = const AsyncLoading();

    await prefs.setInt('level', newLevel);

    state = AsyncData(
      state.value!.copyWith(level: newLevel),
    );
  }

  Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();

    state = const AsyncLoading();

    await prefs.remove('level');
    await prefs.remove('difficulty');

    state = AsyncData(GameSettings.initial());
  }
}
