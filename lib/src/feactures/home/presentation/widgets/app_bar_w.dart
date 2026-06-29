import 'package:cryptocurrency/src/core/utils/state/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cryptocurrency/src/core/assets/app_assets.dart';

class AppBarW extends ConsumerWidget {
  const AppBarW({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        InkWell(
          onTap: () =>
              ref.read(isDarkModeProvider.notifier).update((st) => st = !st),
          child: CircleAvatar(
            radius: 15,
            backgroundImage: AssetImage(AppAssets.perfil),
          ),
        ),
        Row(
          spacing: 25,
          children: [
            SvgPicture.asset(
              AppAssets.scannerQr,
              colorFilter: .mode(Theme.of(context).iconTheme.color!, .srcIn),
              height: 20,
            ),
            SvgPicture.asset(
              AppAssets.notification,
              colorFilter: .mode(Theme.of(context).iconTheme.color!, .srcIn),
              height: 20,
            ),
          ],
        ),
      ],
    );
  }
}
