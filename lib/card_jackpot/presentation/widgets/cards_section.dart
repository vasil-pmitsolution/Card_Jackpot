import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/card_jackpot/presentation/widgets/card_numbers.dart';
import 'package:wintek/card_jackpot/presentation/widgets/main_cards.dart';
import 'package:wintek/card_jackpot/presentation/widgets/text.dart';
import 'package:wintek/card_jackpot/providers/time/time_provider.dart';

class CardsSection extends ConsumerWidget {
  final int selectedIndex;
  const CardsSection({super.key, required this.selectedIndex});

  // int seconds = 3;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    return SizedBox(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              MainCards(selectedIndex: selectedIndex),
              SizedBox(height: 10),
              CardNumbers(),
            ],
          ),
          timerState!.seconds > 5
              ? Container()
              : Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.cardUnfocusedColor,
                        width: 6,
                      ),
                    ),
                    child: Center(
                      child: AppText(
                        text: '0${timerState.seconds}',
                        color: Colors.white,
                        fontSize: 130,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
