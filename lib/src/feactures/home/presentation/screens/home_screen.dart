import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/card_ui.dart';
import 'package:cryptocurrency/src/core/presentation/circle_icon.dart';
import 'package:cryptocurrency/src/core/presentation/navigation_bar_ui.dart';
import 'package:cryptocurrency/src/core/storage/local/data_local.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:cryptocurrency/src/core/utils/utils.dart';
import 'package:cryptocurrency/src/feactures/coinDetails/presentation/screens/coin_details_screen.dart';
import 'package:cryptocurrency/src/feactures/home/presentation/widgets/account_w.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AccountW(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Container(
                  color: Theme.of(context).cardColor,
                  padding: .all(13),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            "Monedas",
                            style: Theme.of(
                              context,
                            ).textTheme.titleSmall!.copyWith(fontWeight: .bold),
                          ),
                          Row(
                            children: [
                              const CircleIcon(
                                fillColor: AppColors.blue2,
                                icon: Icons.add,
                                iconColor: AppColors.white,
                                iconSize: 15,
                                padding: 1,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Agregar",
                                style: Theme.of(context).textTheme.labelMedium!
                                    .copyWith(color: AppColors.blue2),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      ...coins
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: GestureDetector(
                                child: Column(
                                  children: [
                                    CardUi(
                                      color: Theme.of(context).cardColor,
                                      circleIconFillColor: item.fillColor,
                                      circleIcon: item.icon,
                                      circleIconColor: item.iconColor,
                                      circleIconSize: 0,
                                      circleSize: 45,
                                      circleIconPadding: 10,
                                      title: item.title,
                                      percentage:
                                          '${item.increase ? '+' : '-'}${item.percentage}%',
                                      percentageColor: item.increase
                                          ? AppColors.green3
                                          : AppColors.pink,
                                      tag: '\u0020- ${item.tag}',
                                      lineChart: true,
                                      lineChartIcon: item.increase
                                          ? AppAssets.lineChartPlus
                                          : AppAssets.lineChartLess,
                                      lineChartIconColor: item.increase
                                          ? AppColors.green
                                          : AppColors.pink,
                                      lineChartPaddingRight: 10,
                                      amount: true,
                                      amountTitle:
                                          '${item.amount} ${item.acronym}',
                                      amountTag:
                                          '${item.price} ${item.typeCoin}',
                                    ),
                                  ],
                                ),
                                onTap: () => Utils.showModal(context, 0.94,
                                    CoinDetailsScreen(coin: item)),
                              ),
                            ),
                          ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(child: NavigationBarUi()),
    );
  }
}
