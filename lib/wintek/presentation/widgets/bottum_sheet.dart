import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wintek/constants/colors.dart';
import 'package:wintek/constants/strings.dart';
import 'package:wintek/wintek/presentation/widgets/selection_container.dart';
import 'package:wintek/wintek/presentation/widgets/text.dart';
import 'package:wintek/wintek/providers/selection/selection_provider.dart';

class BottumSheet extends ConsumerWidget {
  final int numberIndex;
  final bool isMainCard;
  BottumSheet({super.key, required this.numberIndex, this.isMainCard = false});

  final List<int> multipleValues = [1, 5, 10, 20, 50, 100];
  final List<int> balanceValues = [10, 50, 100, 1000];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selection = ref.watch(selectionProvider);
    final notifier = ref.read(selectionProvider.notifier);
    final double width = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondPrimaryColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header section of the bottum sheet
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Center(
              child: AppText(
                text: isMainCard
                    ? 'SELECT ${AppStrings.mainCardTypes[numberIndex]}'
                    : 'SELECT NUMBER ${AppStrings.mainCardTypes[numberIndex]}',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppColors.secondPrimaryColor,
              ),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Balance Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppText(
                      text: 'Balance',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                    Row(
                      children: List.generate(balanceValues.length, (index) {
                        final val = balanceValues[index];
                        return Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: SelectContainer(
                            index: index,
                            selectedIndex: balanceValues.indexOf(
                              selection.walletValue,
                            ),
                            value: val.toString(),
                            onTap: () => notifier.selectWallet(val),
                          ),
                        );
                      }),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // Quantity Row
                //
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppText(
                      text: 'Quantity',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                    Row(
                      children: [
                        // Decrease button untill 1
                        InkWell(
                          onTap: () {
                            if (selection.quantity > 1) {
                              notifier.selectQuantity(selection.quantity - 1);
                            }
                          },
                          child: Container(
                            color: AppColors.primaryColor,
                            padding: const EdgeInsets.symmetric(
                              vertical: 2,
                              horizontal: 15,
                            ),
                            child: const AppText(
                              text: '-',
                              fontSize: 22,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),

                        // Quantity display container
                        // increase quantity based on user interaction
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[200]!),
                          ),
                          child: AppText(
                            text: selection.quantity.toString(),
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        // Increase button from 1
                        InkWell(
                          onTap: () {
                            notifier.selectQuantity(selection.quantity + 1);
                          },
                          child: Container(
                            color: AppColors.primaryColor,
                            padding: const EdgeInsets.symmetric(
                              vertical: 2,
                              horizontal: 15,
                            ),
                            child: const AppText(
                              text: '+',
                              fontSize: 22,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // Multipliers Row
                // while pressing the each multiplies button the amount will increase based on the selection
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: List.generate(multipleValues.length, (index) {
                    final val = multipleValues[index];
                    final selectedIndex = multipleValues.indexOf(
                      selection.multiplier,
                    );
                    return Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: SelectContainer(
                        index: index,
                        selectedIndex: selectedIndex,
                        value: 'X$val',
                        onTap: () => notifier.selectMultiplier(val),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Bottum side of the bottumsheet contains two buttons - Back and Total Amount .
          Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  width: width * 0.45,
                  padding: const EdgeInsets.all(16),
                  color: Colors.black,
                  child: Center(
                    child: AppText(
                      text: 'BLACK',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: AppColors.secondPrimaryColor,
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  width: width * 0.55,
                  padding: const EdgeInsets.all(16),
                  color: Colors.amber,
                  child: Center(
                    child: AppText(
                      text: 'TOTAL AMOUNT : ${selection.total}',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: AppColors.secondPrimaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
