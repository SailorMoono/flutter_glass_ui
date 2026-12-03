import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

/// 圆形玻璃关闭按钮：详情面板、弹窗、页面顶部都可复用。
///
/// 默认不传 settings，保留 GlassButton 的继承/默认边缘高光；
/// 需要自定义时才显式传入。
class GlassCloseButton extends StatelessWidget {
  const GlassCloseButton({
    super.key,
    required this.onTap,
    this.size = 36,
    this.icon = Icons.close,
    this.iconSize,
    this.settings,
    this.semanticLabel = '关闭',
    this.isolated = true,
    this.quality = GlassQuality.premium,
  });

  final VoidCallback onTap;
  final double size;
  final IconData icon;
  final double? iconSize;
  final LiquidGlassSettings? settings;
  final String semanticLabel;
  final bool isolated;
  final GlassQuality quality;

  @override
  Widget build(BuildContext context) {
    return GlassIsolationScope(
      isolated: isolated,
      defaultQuality: quality,
      child: GlassButton(
        label: semanticLabel,
        icon: Icon(icon, size: iconSize ?? size * 0.5),
        width: size,
        height: size,
        settings: settings,
        onTap: onTap,
      ),
    );
  }
}
