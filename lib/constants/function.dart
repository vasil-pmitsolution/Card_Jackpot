import 'package:flutter/material.dart';
import 'package:wintek/wintek/presentation/widgets/bottum_sheet.dart';

void showBottomSheet(BuildContext context, int numberIndex) {
  showModalBottomSheet(
    context: context,
    barrierColor: Colors.black.withOpacity(0.6),
    builder: (context) {
      return BottumSheet(numberIndex: numberIndex);
    },
  );
}
