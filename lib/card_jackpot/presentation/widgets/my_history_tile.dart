import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/constants/images.dart';
import 'package:wintek/card_jackpot/domain/timer_model.dart';
import 'package:wintek/card_jackpot/presentation/widgets/text.dart';

class MyHistoryTile extends ConsumerWidget {
  final GameModel gameRound;

  const MyHistoryTile({super.key, required this.gameRound});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String dateTime = DateFormat(
      'yyyy-MM-dd hh:mm a',
    ).format(gameRound.dateTime).toString();

    return ListTile(
      leading: Row(
        spacing: 10,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(child: Image.asset(AppImages.kingImage, fit: BoxFit.fill)),
          AppText(text: "K", fontSize: 14, fontWeight: FontWeight.w400),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: VerticalDivider(thickness: 0.6),
          ),
        ],
      ),
      title: AppText(
        text: gameRound.id,
        fontSize: 19,
        fontWeight: FontWeight.w400,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 5),
          AppText(
            text: dateTime,
            color: AppColors.cardUnfocusedColor,
            fontWeight: FontWeight.w400,
          ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            text: "success",
            fontWeight: FontWeight.w400,
            color: AppColors.successTextColor,
          ),
          AppText(
            text: "+₹500",
            fontWeight: FontWeight.w500,
            color: AppColors.successTextColor,
            fontSize: 17,
          ),
        ],
      ),
    );
  }
}
