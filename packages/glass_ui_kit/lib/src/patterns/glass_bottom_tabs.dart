import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../glass_settings.dart';
import '../tokens.dart';

/// 底部标签项，业务层只提供图标和文字。
@immutable
class GlassTabItem {
  const GlassTabItem({required this.icon, required this.label});

  final Widget icon;
  final String label;
}

/// 统一的玻璃底部导航。
class GlassBottomTabs extends StatelessWidget {
  const GlassBottomTabs({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTabSelected,
    this.settings,
  });

  final List<GlassTabItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final LiquidGlassSettings? settings;

  @override
  Widget build(BuildContext context) {
    return GlassTabBar.bottom(
      settings: settings ?? clearGlass,
      indicatorColor: GlassColors.indicator,
      selectedIndex: selectedIndex,
      onTabSelected: onTabSelected,
      tabs: items
          .map((item) => GlassTab(icon: item.icon, label: item.label))
          .toList(growable: false),
    );
  }
}
