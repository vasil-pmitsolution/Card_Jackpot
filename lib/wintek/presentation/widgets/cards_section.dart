import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/wintek/presentation/widgets/card_numbers.dart';
import 'package:wintek/wintek/presentation/widgets/main_cards.dart';
import 'package:wintek/wintek/presentation/widgets/text.dart';

class CardsSection extends StatefulWidget {
  final int selectedIndex;
  const CardsSection({super.key, required this.selectedIndex});

  @override
  State<CardsSection> createState() => _CardsSectionState();
}

class _CardsSectionState extends State<CardsSection> {
  int seconds = 3;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds > -1) {
        setState(() {
          seconds--;
        });
      } else {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              MainCards(selectedIndex: widget.selectedIndex),
              SizedBox(height: 10),
              CardNumbers(),
            ],
          ),
          seconds < 0
              ? Container()
              : Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.unfocusedColor,
                        width: 6,
                      ),
                    ),
                    child: Center(
                      child: AppText(
                        text: '0$seconds',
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
