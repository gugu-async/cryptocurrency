import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/card_ui.dart';
import 'package:cryptocurrency/src/core/presentation/copy_w.dart';
import 'package:cryptocurrency/src/core/presentation/transfer_options.dart';
import 'package:cryptocurrency/src/core/storage/models/coin_model.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetailsW extends StatelessWidget {
  final CoinModel coin;
  const DetailsW({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .only(top: 20),
      padding: .all(20),
      decoration: BoxDecoration(
        borderRadius: .circular(20),
        color: Theme.of(context).cardColor,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'Detalles',
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(fontWeight: .bold),
              ),
              Text(
                'Editar',
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: AppColors.blue2,
                  fontWeight: .bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          CardUi(
            padding: .all(8),
            paddingCircle: const EdgeInsets.only(right: 8),
            color: Theme.of(context).scaffoldBackgroundColor,
            circleIconFillColor: coin.fillColor,
            circleIcon: coin.icon,
            circleIconSize: 0,
            circleSize: 43,
            circleIconPadding: 8,
            title: coin.title,
            percentage: '${coin.increase ? '+' : '-'}${coin.percentage}%',
            percentageColor: coin.increase ? AppColors.green3 : AppColors.pink,
            tag: '\u0020- ${coin.tag}',
            amountTitle: '${coin.amount} ${coin.acronym}',
            amountTag: '${coin.price} MXN',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 17),
            child: Divider(height: 2),
          ),
          Text(
            "DIRECCIÓN DE CARGA",
            style: Theme.of(
              context,
            ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: .spaceBetween,
            spacing: 30,
            children: [
              CopyW(
                text: 'THHnDM7u37ZjG4awPWFSkwthRezNVgTFx',
                maxLines: 2,
                optionRight: false,
                style: Theme.of(context).textTheme.labelLarge!,
              ),
              SvgPicture.asset(AppAssets.copyQr, height: 30,colorFilter: .mode(Theme.of(context).iconTheme.color!,
               .srcIn),),
            ],
          ),
          const SizedBox(height: 40),
          const TransferOptions(),
        ],
      ),
    );
  }
}
