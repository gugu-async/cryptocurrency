import 'package:cryptocurrency/src/core/presentation/card_ui.dart';
import 'package:cryptocurrency/src/core/storage/models/coin_model.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class MovementsW extends StatelessWidget {
  final CoinModel coin;
  const MovementsW({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .symmetric(vertical: 25),
      padding: .symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: .circular(16),
      ),
      child: Column(
        children: [
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Movimientos',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(fontWeight: .bold),
              ),
              Text(
                'Ver todos',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.blue2,
                  fontWeight: .bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          ...List.generate(3, (index) {
            return Padding(
              padding: .only(bottom: 20),
              child: CardUi(
                color: Theme.of(context).cardColor,
                padding: .all(8),
                paddingCircle: .only(right: 8),
                circleIcon: coin.icon,
                circleIconSize: 0,
                circleSize: 43,
                circleIconPadding: 8,
                circleIconFillColor: AppColors.grey8,
                title: 'Envio de ${coin.title}',
                tag: '20 de Octubre',
                amountTitle: '-0.004 ${coin.acronym}',
                amountTag: 'Enviado',
                amountTagColor: AppColors.green,
              ),
            );
          }),
        ],
      ),
    );
  }
}
