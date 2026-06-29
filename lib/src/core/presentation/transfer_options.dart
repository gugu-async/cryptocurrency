import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/circle_icon.dart';
import 'package:cryptocurrency/src/core/storage/local/data_local.dart';
import 'package:flutter/material.dart';

class TransferOptions extends StatelessWidget {
  const TransferOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceAround,
      children: accountOptions
          .map(
            (item) => Column(
              children: [
                CircleIcon(
                  fillColor: item.title == 'Intercambiar'
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).canvasColor,
                  icon: item.title != 'Intercambiar' ? item.icon : null,
                  iconAssets: item.title == 'Intercambiar'
                      ? AppAssets.exchange
                      : null,
                  iconColor: item.iconColor,
                  iconSize: 24,
                ),
                const SizedBox(height: 10),
                Text(item.title, style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          )
          .toList(),
    );
  }
}
