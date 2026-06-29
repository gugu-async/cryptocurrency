import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/presentation/circle_icon.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CodeQrW extends StatelessWidget {
  const CodeQrW({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(
          AppAssets.qr,
          height: MediaQuery.of(context).size.height * 0.24,
          colorFilter: .mode(Theme.of(context).iconTheme.color!, .srcIn),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: CircleIcon(
              fillColor: AppColors.blue,
              iconAssets: AppAssets.broxel,
              iconColor: AppColors.white,
              iconSize: 35,
              padding: 18,
            ),
          ),
        ),
      ],
    );
  }
}
