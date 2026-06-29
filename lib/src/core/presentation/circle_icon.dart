import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CircleIcon extends StatelessWidget {
  final Color? fillColor;
  final double? padding;
  final String? iconAssets;
  final IconData? icon;
  final Color? iconColor;
  final double? iconSize;
  final double? size;
  const CircleIcon({
    super.key,
    required this.fillColor,
    this.padding = 10,
    this.iconAssets,
    this.iconColor,
    this.iconSize,
    this.icon, this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(padding!),
      decoration: BoxDecoration(shape: BoxShape.circle, color: fillColor),
      child: iconAssets != null
          ? SvgPicture.asset(
              iconAssets!,
              colorFilter: .mode(iconColor!, .srcIn),
              height:size==null? iconSize:null,
            )
          : Icon(icon, color: iconColor, size: iconSize),
    );
  }
}
