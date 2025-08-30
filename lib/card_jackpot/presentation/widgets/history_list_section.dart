import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wintek/card_jackpot/presentation/widgets/game_history_tile.dart';
import 'package:wintek/card_jackpot/presentation/widgets/my_history_tile.dart';
import 'package:wintek/card_jackpot/presentation/widgets/text.dart';
import 'package:wintek/card_jackpot/providers/time/time_provider.dart';

class HistoryListSection extends ConsumerWidget {
  final bool isGameHistory;
  const HistoryListSection({super.key, this.isGameHistory = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allRounds = ref.watch(timerIdsProvider);

    return allRounds.isEmpty
        ? Padding(
            padding: const EdgeInsets.all(28.0),
            child: Center(
              child: AppText(text: "No History Start Your Game Now"),
            ),
          )
        : ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 12),
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemCount: allRounds.length,
            separatorBuilder: (context, index) =>
                Divider(color: Color(0x1A202020)),
            itemBuilder: (context, index) {
              final newRound = allRounds[index];
              return isGameHistory
                  ? GameHistoryTile(gameRound: newRound)
                  : MyHistoryTile(gameRound: newRound);
            },
          );
  }
}
