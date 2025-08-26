import 'package:flutter/material.dart';
import 'package:wintek/wintek/presentation/widgets/game_history_tile.dart';
import 'package:wintek/wintek/presentation/widgets/my_history_tile.dart';

class HistoryListSection extends StatelessWidget {
  final bool isGameHistory;
  const HistoryListSection({super.key, this.isGameHistory = false});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 12),
      shrinkWrap: true,
      physics: ScrollPhysics(),
      itemCount: 5,
      separatorBuilder: (context, index) => Divider(color: Color(0x1A202020)),
      itemBuilder: (context, index) {
        return isGameHistory ? GameHistoryTile() : MyHistoryTile();
      },
    );
  }
}
