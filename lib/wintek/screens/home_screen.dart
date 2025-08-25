import 'package:flutter/material.dart';

import 'package:wintek/wintek/widgets/background_stack.dart';
import 'package:wintek/wintek/widgets/foreground_stack.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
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
    );
  }
}
