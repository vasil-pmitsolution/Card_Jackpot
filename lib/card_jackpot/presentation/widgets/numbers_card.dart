import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/card_jackpot/presentation/widgets/bottum_sheet.dart';
import 'package:wintek/card_jackpot/presentation/widgets/text.dart';

class NumbersCard extends StatelessWidget {
  final int index;
  final int numberIndex;
  const NumbersCard({
    super.key,
    required this.index,
    required this.numberIndex,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Container(
        padding: EdgeInsets.all(numberIndex < 10 ? 22 : 15.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          gradient: RadialGradient(
            center: const Alignment(0.6, -0.3),
            radius: 0.9,
            colors: AppColors.numberCardGradient[index],
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xff000000).withOpacity(20 / 100),
              spreadRadius: 7,
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: AppText(
            text: numberIndex.toString(),
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      onTap: () {
        showModalBottomSheet(
          context: context,
          barrierColor: Colors.black.withOpacity(0.6),
          builder: (context) {
            return BottumSheet(numberIndex: numberIndex);
          },
        );
      },
    );
  }
}
