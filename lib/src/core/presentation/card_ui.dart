import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/circle_icon.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CardUi extends StatelessWidget {
  final Color? color;
  final Color? circleIconFillColor;
  final String circleIcon;
  final Color? circleIconColor;
  final double circleIconSize;
  final double? circleSize;
  final double? circleIconPadding;
  final String title;
  final String? percentage;
  final Color? percentageColor;
  final String tag;
  final bool? lineChart;
  final String? lineChartIcon;
  final Color? lineChartIconColor;
  final double? lineChartIconSize;
  final double? lineChartPaddingLeft;
  final double? lineChartPaddingRight;
  final bool? amount;
  final String? amountTitle;
  final String? amountTag;
  final Color? amountTagColor;
  final bool? iconRight;
  final String? iconAssetsRight;
  final Color? iconAssetsRightColor;
  final double? iconAssetsRightSize;
  final EdgeInsetsGeometry? paddingCircle;
  final IconData? iconDataRight;
  final double? iconDataRightSize;
  final Color? iconDataRightColor;
  final EdgeInsetsGeometry? padding;
  const CardUi({
    super.key,
    this.color,
    this.circleIconFillColor = AppColors.blue,
    required this.circleIcon,
    this.circleIconColor = AppColors.white,
    required this.circleIconSize,
    this.circleIconPadding = 15,
    required this.title,
    this.percentage,
    required this.tag,
    this.lineChart = false,
    this.lineChartIcon,
    this.lineChartIconColor = AppColors.green,
    this.amount = true,
    this.amountTitle,
    this.amountTag,
    this.iconRight = false,
    this.iconAssetsRight,
    this.iconAssetsRightColor,
    this.iconAssetsRightSize,
    this.percentageColor = AppColors.green,
    this.lineChartIconSize = 25,
    this.paddingCircle,
    this.iconDataRightSize,
    this.iconDataRightColor,
    this.iconDataRight,
    this.lineChartPaddingLeft,
    this.lineChartPaddingRight,
    this.amountTagColor,
    this.padding,
    this.circleSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).canvasColor,
        borderRadius: .circular(8),
      ),
      child: Row(
        children: [
          Padding(
            padding: paddingCircle ?? .symmetric(horizontal: 8),
            child: CircleIcon(
              fillColor: circleIconFillColor,
              iconAssets: circleIcon,
              iconColor: circleIconColor,
              iconSize: circleIconSize,
              padding: circleIconPadding,
              size: circleSize,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
                Row(
                  children: [
                    if (percentage != null) ...[
                      Text(
                        percentage!,
                        style: Theme.of(context).textTheme.labelMedium!
                            .copyWith(
                              color: percentageColor,
                              fontWeight: FontWeight.bold,
                            ),
                        maxLines: 1,
                        overflow: .ellipsis,
                      ),
                    ],
                    Expanded(
                      child: Text(
                        tag,
                        style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          color: AppColors.grey5,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: .ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (lineChart!) ...[
                  SizedBox(width: lineChartPaddingLeft),
                  SvgPicture.asset(
                    lineChartIcon ?? AppAssets.lineChartPlus,
                    height: lineChartIconSize,
                    colorFilter: .mode(lineChartIconColor!, .srcIn),
                  ),
                  SizedBox(width: lineChartPaddingRight),
                ],
                if (amount!) ...[
                  Column(
                    crossAxisAlignment: .end,
                    children: [
                      Text(
                        amountTitle!,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium!.copyWith(fontWeight: .bold),
                      ),
                      Text(
                        amountTag!,
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: amountTagColor ?? AppColors.grey5,
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                  ),
                ],
                if (iconRight!) ...[
                  if (iconAssetsRight != null) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 11),
                      child: SvgPicture.asset(
                        iconAssetsRight!,
                        colorFilter: .mode(iconAssetsRightColor!, .srcIn),
                        height: iconAssetsRightSize,
                      ),
                    ),
                  ] else ...[
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          iconDataRight,
                          size: iconDataRightSize,
                          color: iconDataRightColor,
                        ),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
