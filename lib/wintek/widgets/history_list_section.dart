import 'package:flutter/material.dart';
import 'package:wintek/wintek/widgets/text.dart';

class HistoryListSection extends StatelessWidget {
  const HistoryListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 12),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 5,
      separatorBuilder: (context, index) => Divider(color: Color(0x1A202020)),
      itemBuilder: (context, index) {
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
      },
    );
  }
}
