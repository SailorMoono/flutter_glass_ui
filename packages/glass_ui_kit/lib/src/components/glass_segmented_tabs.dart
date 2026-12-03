import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';

@immutable
class GlassSegmentItem {
  const GlassSegmentItem({required this.label, this.icon});

  final String label;
  final Widget? icon;
}

/// 页内分段切换，区别于底部导航 GlassBottomTabs。
class GlassSegmentedTabs extends StatelessWidget {
  const GlassSegmentedTabs({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    this.settings,
    this.isolated = true,
    this.quality = lg.GlassQuality.premium,
  });

  final List<GlassSegmentItem> items;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final lg.LiquidGlassSettings? settings;
  final bool isolated;
  final lg.GlassQuality quality;

  @override
  Widget build(BuildContext context) {
    return lg.GlassIsolationScope(
      isolated: isolated,
      defaultQuality: quality,
      child: lg.GlassSegmentedControl(
        segments: items
            .map(
              (item) => lg.GlassSegment(
                label: item.label,
                icon: item.icon,
              ),
            )
            .toList(growable: false),
        selectedIndex: selectedIndex,
        onSegmentSelected: onChanged,
        indicatorColor: GlassTokens.of(context).primary,
        selectedTextStyle: GlassTypography.action,
        unselectedTextStyle: GlassTypography.caption,
        settings: settings,
      ),
    );
  }
}
