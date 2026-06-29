import 'package:cryptocurrency/src/core/storage/local/data_local.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavigationBarUi extends StatelessWidget {
  const NavigationBarUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).cardColor,
      height: 60,
      child: Stack(
        children: [
          const Divider(height: 5),
          Row(
            mainAxisAlignment: .spaceAround,
            children: navigationOptions
                .map(
                  (item) => Column(
                    children: [
                      Container(
                        margin: .only(bottom: 10),
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: item.selected!
                              ? AppColors.blue2
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      SvgPicture.asset(
                        item.icon,
                        height: 20,
                        colorFilter: .mode(
                          item.selected! ? AppColors.blue2 : AppColors.grey5,
                          .srcIn,
                        ),
                      ),
                      Text(
                        item.tag,
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: item.selected!
                              ? AppColors.blue2
                              : AppColors.grey5,
                        ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
