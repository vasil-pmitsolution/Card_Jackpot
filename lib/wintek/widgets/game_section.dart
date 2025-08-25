import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/wintek/widgets/bottum_history_tab.dart';
import 'package:wintek/wintek/widgets/card_numbers.dart';
import 'package:wintek/wintek/widgets/main_cards.dart';
import 'package:wintek/wintek/widgets/timer_section.dart';

class GameTabs extends StatefulWidget {
  const GameTabs({super.key});

  @override
  State<GameTabs> createState() => _GameTabsState();
}

class _GameTabsState extends State<GameTabs> {
  int selectedIndex = 0;

  final List<String> tabsNames = ["Hearts", "Diamonds", "Spades", "Clubs"];
  final List<IconData> tabIcons = [
    Icons.favorite,
    MdiIcons.cardsDiamond,
    MdiIcons.cardsSpade,
    MdiIcons.cardsClub,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        // Tabs Container
        Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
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
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(tabsNames.length, (index) {
              final isSelected = index == selectedIndex;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() => selectedIndex = index);
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.amber : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            padding: EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white
                                  : Color(0x1A9E9E9E),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              tabIcons[index],
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : Colors.grey[700],
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            tabsNames[index],
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isSelected
                                  ? Colors.black
                                  : Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        AnimatedSwitcher(
          duration: Duration(milliseconds: 400),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(0.2, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: Column(
            spacing: 18,
            key: ValueKey(selectedIndex),
            children: [
              TimerSection(),
              MainCards(),
              CardNumbers(),
              SizedBox(),
              BottumHistoryTab(),
              SizedBox(height: 100),
            ],
          ),
        ),
      ],
    );
  }
}
