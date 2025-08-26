import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/constants/images.dart';
import 'package:wintek/constants/strings.dart';
import 'package:wintek/wintek/presentation/widgets/bottum_sheet.dart';
import 'package:wintek/wintek/presentation/widgets/text.dart';

class MainCardContainer extends StatelessWidget {
  final int index;
  const MainCardContainer({super.key, required this.index});
  @override
  Widget build(BuildContext context) {
    final cardName = AppStrings.mainCardTypes[index];
    final List<Color> gradientColors = AppColors.mainCardGradient[index];

    return InkWell(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: Color(0xFF304B7A),

          gradient: RadialGradient(radius: 1.5, colors: gradientColors),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(AppImages.cardImage),
            ),
            SizedBox(width: 17),
            AppText(
              text: cardName,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ],
        ),
      ),
      onTap: () {
        showModalBottomSheet(
          context: context,
          barrierColor: Colors.black.withOpacity(0.6),
          builder: (context) {
            return BottumSheet(numberIndex: index, isMainCard: true);
          },
        );
      },
    );
  }
}
