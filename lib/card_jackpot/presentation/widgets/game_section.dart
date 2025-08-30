import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/constants/icons.dart';
import 'package:wintek/constants/strings.dart';
import 'package:wintek/card_jackpot/presentation/widgets/bottum_history_tab.dart';
import 'package:wintek/card_jackpot/presentation/widgets/cards_section.dart';
import 'package:wintek/card_jackpot/presentation/widgets/timer_section.dart';
import 'package:wintek/card_jackpot/providers/time/time_provider.dart';

class GameTabs extends ConsumerStatefulWidget {
  const GameTabs({super.key});

  @override
  ConsumerState<GameTabs> createState() => _GameTabsState();
}

class _GameTabsState extends ConsumerState<GameTabs> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(timerControllerProvider).start(ref, fromSeconds: 180);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
            children: List.generate(AppStrings.tabsNames.length, (index) {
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
                      color: isSelected
                          ? AppColors.cardPrimaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                      border: isSelected
                          ? Border.all(
                              color: AppColors.gameTabContainerBorderColor,
                              width: 2,
                            )
                          : null,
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
                              AppICons.tabIcons[index],
                              color: isSelected
                                  ? AppColors.cardPrimaryColor
                                  : AppColors.cardUnfocusedColor,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            AppStrings.tabsNames[index],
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
            key: ValueKey(selectedIndex),
            children: [
              // The Three minutes of the timer section for each round of card play
              TimerSection(),
              SizedBox(height: 10),

              // The widget includes main 4 cards and other 9 numbers of cards
              // The widget inclues 2 other sub widgets for main cards and numbers
              CardsSection(selectedIndex: selectedIndex),

              SizedBox(height: 5),
              //  A devider added for the supperation history and the game section
              Divider(),

              SizedBox(height: 5),
              // This is the part of History of the game
              // It containes Two buttons for Game History and My histroy
              BottumHistoryTab(),
            ],
          ),
        ),
      ],
    );
  }
}
