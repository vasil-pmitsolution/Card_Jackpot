import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/constants/images.dart';
import 'package:wintek/wintek/presentation/widgets/text.dart';

class MyHistoryTile extends StatelessWidget {
  const MyHistoryTile({super.key});

  @override
  Widget build(BuildContext context) {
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
        text: "0123456",
        fontSize: 19,
        fontWeight: FontWeight.w400,
      ),
      subtitle: AppText(
        text: "2024-02-27 03:02 PM",
        color: AppColors.unfocusedColor,
        fontWeight: FontWeight.w400,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            text: "success",
            fontWeight: FontWeight.w400,
            color: AppColors.successColor,
          ),
          AppText(
            text: "+₹500",
            fontWeight: FontWeight.w500,
            color: AppColors.successColor,
            fontSize: 17,
          ),
        ],
      ),
    );
  }
}
