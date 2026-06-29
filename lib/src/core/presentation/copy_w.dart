import 'package:cryptocurrency/src/core/assets/app_assets.dart';
import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CopyW extends StatelessWidget {
  final String text;
  final int? maxLines;
  final bool? optionRight;
  final TextStyle? style;
  const CopyW({
    super.key,
    required this.text,
    this.optionRight = true,
    this.maxLines = 1,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!optionRight!) ...[
            SvgPicture.asset(
              AppAssets.copy,
              height: 20,
              colorFilter: .mode(Theme.of(context).primaryColor, .srcIn),
            ),
            const SizedBox(width: 20),
          ],
          Flexible(
            child: Text(
              text,
              maxLines: maxLines,
              style:
                  style ??
                  Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          if (optionRight!) ...[
            const SizedBox(width: 20),
            SvgPicture.asset(
              AppAssets.copy,
              height: 20,
              colorFilter: .mode(Theme.of(context).primaryColor, .srcIn),
            ),
          ],
        ],
      ),
    );
  }
}
