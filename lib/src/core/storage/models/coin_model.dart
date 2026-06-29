import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CoinModel {
  Color fillColor;
  String icon;
  Color? iconColor;
  String title;
  bool increase;
  double percentage;
  String tag;
  double amount;
  String acronym;
  String price;
  String? typeCoin;

  CoinModel({
    required this.fillColor,
    required this.icon,
    this.iconColor = AppColors.white,
    required this.title,
    required this.increase,
    required this.percentage,
    required this.tag,
    required this.amount,
    required this.acronym,
    required this.price,
    this.typeCoin = 'MX',
  });
}
