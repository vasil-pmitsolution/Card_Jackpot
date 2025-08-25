import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/wintek/widgets/history_list_section.dart';
import 'package:wintek/wintek/widgets/text.dart';

class BottumHistoryTab extends StatefulWidget {
  const BottumHistoryTab({super.key});

  @override
  State<BottumHistoryTab> createState() => _BottumHistoryTabState();
}

class _BottumHistoryTabState extends State<BottumHistoryTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Buttons Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildButton(0, "Game History"),
            SizedBox(width: 15),
            _buildButton(1, "My History"),
          ],
        ),

        const SizedBox(height: 20),
        if (selectedIndex == 0)
          Container(
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.primaryColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  text: 'Period',
                  // fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
                AppText(
                  text: 'Result',
                  // fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ),
        // ListView changes based on button
        HistoryListSection(),
      ],
    );
  }

  Widget _buildButton(int index, String text) {
    final isSelected = selectedIndex == index;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 18),
          backgroundColor: isSelected
              ? AppColors.primaryColor
              : Colors.grey[300],
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () {
          setState(() {
            selectedIndex = index;
          });
        },
        child: AppText(text: text, fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }
}
