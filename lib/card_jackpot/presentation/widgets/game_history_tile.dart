import 'package:flutter/material.dart';
import 'package:wintek/card_jackpot/domain/timer_model.dart';
import 'package:wintek/card_jackpot/presentation/widgets/text.dart';

class GameHistoryTile extends StatelessWidget {
  final GameModel gameRound;
  const GameHistoryTile({super.key, required this.gameRound});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListTile(
        title: AppText(
          text: gameRound.id,
          fontSize: 19,
          fontWeight: FontWeight.w400,
        ),
        trailing: Row(
          spacing: 10,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(child: Image.asset('assets/images/king.png')),
            AppText(text: "K", fontSize: 16, fontWeight: FontWeight.w400),
          ],
        ),
      ),
    );
  }
}
