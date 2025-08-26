import 'package:flutter/material.dart';
import 'package:wintek/wintek/presentation/widgets/text.dart';

class GameHistoryTile extends StatelessWidget {
  const GameHistoryTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListTile(
        title: AppText(
          text: "0123456",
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
