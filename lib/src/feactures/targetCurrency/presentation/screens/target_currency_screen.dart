import 'package:flutter/material.dart';
import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/app_bar_modal_w.dart';
import 'package:cryptocurrency/src/core/presentation/card_ui.dart';
import 'package:cryptocurrency/src/core/presentation/copy_w.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:cryptocurrency/src/feactures/targetCurrency/presentation/widgets/code_qr_w.dart';

class TargetCurrencyScreen extends StatelessWidget {
  const TargetCurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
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
            const AppBarModalW(title: 'Moneda destino'),
            const SizedBox(height: 10),
            CardUi(
              color: Theme.of(context).cardColor,
              padding:  .only(right: 18),
              circleIcon: AppAssets.broxel,
              circleIconSize: 33,
              title: 'Broxels',
              percentage: '+0.56 %',
              amountTitle: '40 BXP',
              amountTag: '\$5,000 MXN',
              iconAssetsRight: AppAssets.downArrow,
              iconAssetsRightColor: AppColors.black.withValues(alpha: 0.4),
              iconAssetsRightSize: 8,
              tag: '\u0020- Red broxels',
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: .circular(15),
                  color: Theme.of(context).cardColor,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      'Detalles',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontWeight: .bold,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 10,
                      ),
                      child: Text(
                        'Comparte el codigo QR o la dirección para recibir dinero',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                    const CodeQrW(),
                    const SizedBox(height: 10),
                    Text(
                      'Dirección de tu wallet',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontWeight: .bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    const CopyW(text: 'THHnDMZ...sKWTHreZnvGtfX'),
                    Container(
                      margin:  .only(top: 13, bottom: 5),
                      width: MediaQuery.of(context).size.width * 0.8,
                      height: 45,
                      decoration: BoxDecoration(
                        borderRadius: .circular(10),
                        color: Theme.of(context).primaryColor,
                      ),
                      child: Center(
                        child: Text(
                          'Compartir wallet',
                          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            color: AppColors.white,
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
