import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/wintek/widgets/main_card_container.dart';

class MainCards extends StatelessWidget {
  const MainCards({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.5,
        crossAxisSpacing: 15,
        mainAxisSpacing: 17,
      ),
      itemBuilder: (context, index) {
        final color = AppColors.mainCardGradient[index];
        return MainCardContainer(gradientColors: color, title: 'Heart Ace');
      },
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 4,
    );
  }
}
