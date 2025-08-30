import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/card_jackpot/presentation/widgets/text.dart';
import 'package:wintek/card_jackpot/providers/time/time_provider.dart';

class TimerSection extends ConsumerWidget {
  TimerSection({super.key});

  String minute = '00';
  String second = '00';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    if (timerState != null) {
      minute = (timerState.seconds ~/ 60).toString().padLeft(2, '0');
      second = (timerState.seconds % 60).toString().padLeft(2, '0');
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardPrimaryColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(text: 'How to play', fontSize: 12),
              SizedBox(height: 5),
              AppText(
                // text: '0254550',
                text: timerState!.id.toString(),
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Time Remaining'),
              SizedBox(height: 5),
              Row(
                children: [
                  buildBox(minute[0]),
                  SizedBox(width: 4),
                  buildBox(minute[1]),
                  SizedBox(width: 4),
                  buildBox(':'),
                  SizedBox(width: 4),
                  buildBox(second[0]),
                  SizedBox(width: 4),
                  buildBox(second[1]),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget buildBox(String text) {
  return Container(
    width: 22,
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
    decoration: BoxDecoration(
      color: AppColors.timerContainerColor,
      borderRadius: BorderRadius.circular(7),
    ),
    child: Center(
      child: AppText(
        text: text,
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
