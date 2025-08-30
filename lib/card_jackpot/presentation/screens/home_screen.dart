import 'package:flutter/material.dart';

import 'package:wintek/card_jackpot/presentation/widgets/background_stack.dart';
import 'package:wintek/card_jackpot/presentation/widgets/foreground_stack.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Stack(
            children: [
              // Background and Foreground Stacks

              // 1. Background Stack
              BackgroundStack(),

              // 2. Foreground Stack
              ForegroundStack(),
            ],
          ),
        ),
      ),
    );
  }
}
