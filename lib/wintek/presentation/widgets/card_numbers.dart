import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/wintek/presentation/widgets/numbers_card.dart';

class CardNumbers extends StatelessWidget {
  const CardNumbers({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              int ind = 10 - index;
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                ), // only horizontal
                child: NumbersCard(index: index, numberIndex: ind),
              );
            }),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (index) {
              int numberIndex = 5 - index;
              int ind = index + 5;
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                ), // only horizontal
                child: NumbersCard(index: ind, numberIndex: numberIndex),
              );
            }),
          ),
        ],
      ),
    );
  }
}
