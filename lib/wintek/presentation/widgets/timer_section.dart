import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/wintek/presentation/widgets/text.dart';

class TimerSection extends StatefulWidget {
  const TimerSection({super.key});

  @override
  State<TimerSection> createState() => _TimerSectionState();
}

class _TimerSectionState extends State<TimerSection> {
  static const maxSeconds = 180; // 3 minutes = 180 seconds
  int seconds = maxSeconds;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        timer.cancel();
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
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0'); // "03"
    final secs = (seconds % 60).toString().padLeft(2, '0'); // "00"
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('How to play'),
              SizedBox(height: 5),
              AppText(
                text: '0254550',
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Time Remaining'),
              SizedBox(height: 5),
              Row(
                children: [
                  buildBox(minutes[0]),
                  SizedBox(width: 4),
                  buildBox(minutes[1]),
                  SizedBox(width: 4),
                  buildBox(':'),
                  SizedBox(width: 4),
                  buildBox(secs[0]),
                  SizedBox(width: 4),
                  buildBox(secs[1]),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget buildBox(String text) {
  return Container(
    width: 22,
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
    decoration: BoxDecoration(
      color: AppColors.timerContainerColor,
      borderRadius: BorderRadius.circular(7),
    ),
    child: Center(
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}
