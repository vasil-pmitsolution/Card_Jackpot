import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';

import 'package:wintek/card_jackpot/domain/timer_model.dart';

final timerIdsProvider = StateProvider<List<GameModel>>((ref) => []);
final timerProvider = StateProvider<GameModel?>((ref) => null);
final timerControllerProvider = Provider((ref) => GameController());

class GameController {
  Timer? _timer;

  void start(WidgetRef ref, {int fromSeconds = 180}) {
    final dateTimeNow = DateTime.now();
    final millisecond = dateTimeNow.millisecondsSinceEpoch.toString();
    final newId = millisecond.substring(millisecond.length - 7);
    int current = fromSeconds;

    // Save the  ID
    final list = [...ref.read(timerIdsProvider)];
    list.add(GameModel(id: newId, seconds: current, dateTime: dateTimeNow));
    ref.read(timerIdsProvider.notifier).state = list;
    // Save initial state
    ref.read(timerProvider.notifier).state = GameModel(
      id: newId,
      seconds: current,
      dateTime: dateTimeNow,
    );

    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (current > 0) {
        current--;

        // Update the provider with new time
        ref.read(timerProvider.notifier).state = GameModel(
          id: newId,
          seconds: current,
          dateTime: dateTimeNow,
        );
        // if (current == 5) {}
      } else {
        timer.cancel();

        // Start again automatically with a new ID
        start(ref, fromSeconds: fromSeconds);
      }
    });
  }
}
