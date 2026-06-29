import 'package:cryptocurrency/src/core/utils/utils.dart';
import 'package:cryptocurrency/src/feactures/targetCurrency/presentation/screens/target_currency_screen.dart';
import 'package:flutter/material.dart';
import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/card_ui.dart';
import 'package:cryptocurrency/src/core/presentation/transfer_options.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:cryptocurrency/src/feactures/home/presentation/widgets/app_bar_w.dart';

class AccountW extends StatelessWidget {
  const AccountW({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).cardColor,
      padding: .all(15),
      margin: .only(bottom: 10),
      child: Column(
        children: [
          AppBarW(),
          SizedBox(height: 10),
          Stack(
            children: [
              const Positioned.fill(
                child: Align(
                  alignment: .bottomCenter,
                  child: Divider(height: 3),
                ),
              ),
              Row(
                spacing: 30,
                mainAxisAlignment: .center,
                children: [
                  Column(
                    children: [
                      Text(
                        'Tokens',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      Container(
                        margin:  .only(top: 3),
                        width: 80,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          borderRadius: .circular(10),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'Coleccionables',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Container(
                        width: 80,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: .only(top: 20, bottom: 8),
            child: Text(
              'BALANCE TOTAL',
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: AppColors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(
            '\$100,000.00 MXN',
            style: Theme.of(
              context,
            ).textTheme.headlineLarge,
          ),
          Padding(
            padding: .only(top: 10, bottom: 25),
            child: InkWell(
              child: CardUi(
                circleIcon: AppAssets.broxel,
                circleIconSize: 29,
                title: 'Broxels',
                percentage: '+0.56 %',
                amountTitle: '40 BXP',
                amountTag: '\$5,000 MXN',
                iconRight: true,
                iconAssetsRight: AppAssets.downArrow,
                iconAssetsRightColor: AppColors.black.withValues(alpha: 0.4),
                iconAssetsRightSize: 7,
                tag: '\u0020- Red broxels',
              ),
              onTap: () =>
                  Utils.showModal(context, 0.81, const TargetCurrencyScreen()),
            ),
          ),
          TransferOptions(),
        ],
      ),
    );
  }
}
