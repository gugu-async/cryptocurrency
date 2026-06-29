class NavigationOptionModel {
  String icon;
  bool? selected;
  double iconSize;
  String tag;
  NavigationOptionModel({
    required this.icon,
    this.selected = false,
    required this.iconSize,
    required this.tag,
  });
}