import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../glass_settings.dart';
import '../patterns/glass_sheet_scope.dart';
import '../tokens.dart';

/// 自带高光与阴影的独立玻璃按钮——不需要外部套任何环境。
///
/// 内部把 GlassSheetScope 的完整四层环境内建到按钮里：
/// AdaptiveGlass(useOwnLayer) → InheritedLiquidGlass → GlassIsolationScope → 近白衬底，
/// 因此无论放在普通页面还是彩色背景上，都有和联系人详情弹窗一致的
/// 强白色边缘高光和阴影，而且真机上不会出现黑条。
///
/// 用法：
///   GlassElevatedButton(label: '收藏', icon: Icons.star_border, onTap: () {})
///
/// 注意：这个组件自带近白衬底，是一个"自带底座"的按钮；
/// 若需要完全融入父级玻璃层（如底部导航里的按钮），用 GlassActionButton。
class GlassElevatedButton extends StatelessWidget {
  const GlassElevatedButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.settings,
    this.quality = GlassQuality.premium,
    this.width,
    this.height = 50,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final LiquidGlassSettings? settings;
  final GlassQuality quality;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final button = SizedBox(
      width: width,
      height: height,
      child: GlassButton(
        label: label,
        icon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 19, color: GlassColors.actionIcon),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF344678),
              ),
            ),
          ],
        ),
        width: width ?? double.infinity,
        height: height,
        shape: const LiquidRoundedSuperellipse(borderRadius: 12),
        settings: clearGlass.copyWith(
          glassColor: const Color(0x0AFFFFFF),
          frost: 0,
          frostOpacity: 0,
          frostWeight: 0,
          blur: .2,
          blurWeight: .15,
          thickness: 18,
        ),
        onTap: onTap ?? () {},
      ),
    );

    return ClipRRect(
      // AdaptiveGlass 父层 GPU cutout 的深色边不受 settings.shadow 控制，
      // 直接按衬底形状裁掉；按钮自身的高光和阴影保留。
      borderRadius: BorderRadius.circular(18),
      child: GlassSheetScope(
        settings: settings ?? sheetGlass,
        quality: quality,
        shape: const LiquidRoundedSuperellipse(borderRadius: 18),
        padding: const EdgeInsets.all(8),
        child: button,
      ),
    );
  }
}
