import 'package:flutter/material.dart';
import 'package:wintek/constants/images.dart';
import 'package:wintek/wintek/widgets/text.dart';

class MainCardContainer extends StatelessWidget {
  final String title;
  final List<Color> gradientColors;
  const MainCardContainer({
    super.key,
    required this.title,
    required this.gradientColors,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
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
            text: "Heart Ace",
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 18,
          ),
        ],
      ),
    );
  }
}
