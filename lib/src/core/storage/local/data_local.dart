import 'package:flutter/material.dart';
import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/storage/models/account_option_model.dart';
import 'package:cryptocurrency/src/core/storage/models/coin_model.dart';
import 'package:cryptocurrency/src/core/storage/models/navigation_option_model.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';

final accountOptions = [
  AccountOptionModel(
      icon: Icons.arrow_upward_rounded,
      iconColor: AppColors.yellow,
      fillColor: AppColors.grey3,
      title: 'Enviar'),
  AccountOptionModel(
      icon: Icons.currency_exchange,
      iconColor: AppColors.white,
      fillColor: AppColors.blue2,
      title: 'Intercambiar'),
  AccountOptionModel(
      icon: Icons.arrow_downward_rounded,
      iconColor: AppColors.green2,
      fillColor: AppColors.grey3,
      title: 'Recibir')
];

final coins = [
  CoinModel(
      fillColor: AppColors.orange,
      icon: AppAssets.bitcoin,
      title: 'Bitcoin',
      increase: false,
      percentage: 1.42,
      tag: 'Blockchain',
      amount: 0.1,
      acronym: 'BTC',
      price: '\$65,000'),
  CoinModel(
      fillColor: AppColors.purple,
      icon: AppAssets.eth,
      title: 'ETH',
      increase: true,
      percentage: 2.4,
      tag: 'Tron',
      amount: 0.42,
      acronym: 'ETH',
      price: '\$20,000'),
  CoinModel(
      fillColor: AppColors.blue,
      icon: AppAssets.broxel,
      title: 'Broxels Plus',
      increase: true,
      percentage: 0.56,
      tag: 'Ether',
      amount: 40,
      acronym: 'BXP',
      price: '\$5,000'),
  CoinModel(
      fillColor: AppColors.green3,
      icon: AppAssets.usdt,
      title: 'USDT',
      increase: true,
      percentage: 0.56,
      tag: 'Ether',
      amount: 50.00,
      acronym: 'USDT',
      price: '\$1,000')
];

final navigationOptions = [
  NavigationOptionModel(
      icon: AppAssets.home, iconSize: 27, tag: 'Inicio', selected: true),
  NavigationOptionModel(icon: AppAssets.wallets, iconSize: 27, tag: 'Wallets'),
  NavigationOptionModel(icon: AppAssets.charts, iconSize: 27, tag: 'Mercado'),
  NavigationOptionModel(icon: AppAssets.reports, iconSize: 27, tag: 'Reportes'),
];
