import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/app_bar_modal_w.dart';
import 'package:cryptocurrency/src/core/presentation/card_ui.dart';
import 'package:cryptocurrency/src/core/storage/models/coin_model.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:cryptocurrency/src/feactures/coinDetails/presentation/widgets/details_w.dart';
import 'package:cryptocurrency/src/feactures/coinDetails/presentation/widgets/movements_w.dart';
import 'package:flutter/material.dart';

class CoinDetailsScreen extends StatelessWidget {
  final CoinModel coin;

  const CoinDetailsScreen({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(10),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: .only(topLeft: .circular(30), topRight: .circular(30)),
      ),
      child: Column(
        children: [
          Container(
            margin: .only(top: 5, bottom: 10),
            width: 60,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.grey,
              borderRadius: .circular(30),
            ),
          ),
          AppBarModalW(title: coin.title),
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  DetailsW(coin: coin),
                  const SizedBox(height: 16),
                  CardUi(
                    padding: .symmetric(horizontal: 20, vertical: 5),
                    paddingCircle: const EdgeInsets.only(right: 8),
                    color: Theme.of(context).cardColor,
                    circleIconFillColor: coin.fillColor,
                    circleIcon: coin.icon,
                    circleIconSize: 0,
                     circleSize: 45,
                    circleIconPadding: 5,
                    title: coin.title,
                    percentage:
                        '${coin.increase ? '+' : '-'}${coin.percentage}%',
                    percentageColor: coin.increase
                        ? AppColors.green3
                        : AppColors.pink,
                    tag: '\u0020- ${coin.tag}',
                    amount: false,
                    lineChart: true,
                    lineChartIcon: coin.increase
                        ? AppAssets.lineChartPlus
                        : AppAssets.lineChartLess,
                    lineChartIconColor: coin.increase
                        ? AppColors.green
                        : AppColors.pink,
                    lineChartPaddingLeft: 25,
                    iconRight: true,
                    iconDataRight: Icons.arrow_forward,
                    iconDataRightColor: Theme.of(context).iconTheme.color,
                    iconDataRightSize: 30,
                  ),
                  MovementsW(coin: coin),
                  SizedBox(height: 40,)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
