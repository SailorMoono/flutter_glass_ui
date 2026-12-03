import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../glass_settings.dart';
import '../tokens.dart';

/// 精确复刻 GlassModalSheet 给子内容的玻璃环境。
///
/// 层级完全照搬 glass_modal_sheet_internal.dart 的 _SheetLayout：
///   AdaptiveGlass(useOwnLayer: true)      —— 建立真实 LiquidGlassLayer / render link
///     → InheritedLiquidGlass(childSettings, hasExplicitSettings: false)
///       → GlassIsolationScope(isolated: true)
///         → 近白渐变衬底 (GlassColors.sheet) —— 盖在玻璃表面之上
///           → child
///
/// 详情页按钮的强高光且无黑条，依赖上面每一层都在正确的位置。
/// 缺 useOwnLayer 父层，或衬底放错位置，真机都会出现黑条。
class GlassSheetScope extends StatelessWidget {
  const GlassSheetScope({
    super.key,
    required this.child,
    this.settings,
    this.quality = GlassQuality.premium,
    this.shape = const LiquidRoundedSuperellipse(borderRadius: 20),
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final LiquidGlassSettings? settings;
  final GlassQuality quality;
  final LiquidShape shape;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final effectiveSettings = settings ?? sheetGlass;
    return AdaptiveGlass(
      shape: shape,
      settings: effectiveSettings,
      quality: quality,
      useOwnLayer: true,
      child: InheritedLiquidGlass(
        settings: effectiveSettings,
        quality: quality,
        hasExplicitSettings: false,
        child: GlassIsolationScope(
          isolated: true,
          defaultQuality: quality,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: GlassColors.sheet,
              ),
            ),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
