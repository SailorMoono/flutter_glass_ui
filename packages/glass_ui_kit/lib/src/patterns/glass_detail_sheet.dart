import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../components/glass_close_button.dart';
import '../glass_settings.dart';
import '../tokens.dart';

/// 详情面板的统一内容骨架：近白渐变底、标题栏、滚动内容区。
class GlassDetailSheetContent extends StatelessWidget {
  const GlassDetailSheetContent({
    super.key,
    required this.title,
    required this.onClose,
    required this.child,
    this.maxWidth = 520,
    this.titleStyle = GlassTypography.caption,
  });

  final String title;
  final VoidCallback onClose;
  final Widget child;
  final double maxWidth;
  final TextStyle titleStyle;

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle(
      style: Theme.of(context).textTheme.bodyMedium ?? const TextStyle(),
      child: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: GlassColors.sheet,
            ),
          ),
          child: SingleChildScrollView(
            child: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      GlassSpacing.xxl,
                      GlassSpacing.lg,
                      GlassSpacing.xxl,
                      GlassSpacing.xxl,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(title, style: titleStyle),
                            const Spacer(),
                            GlassCloseButton(onTap: onClose),
                          ],
                        ),
                        const SizedBox(height: GlassSpacing.lg),
                        child,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 显示与联系人详情同风格的玻璃面板。
///
/// builder 收到的是面板内部的 BuildContext，可直接用 Navigator.pop 返回结果。
Future<T?> showGlassDetailSheet<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
  double halfSize = 0.68,
  double fullSize = 0.92,
  LiquidGlassSettings? settings,
}) {
  return GlassModalSheet.show<T>(
    context: context,
    halfSize: halfSize,
    fullSize: fullSize,
    enableInteractionGlow: false,
    enableSaturationGlow: false,
    interactionScale: 1,
    suppressInteractionOnChildren: true,
    barrierColor: GlassColors.barrier,
    settings: settings ?? sheetGlass,
    horizontalMargin: GlassSpacing.sm + 2.0,
    bottomMargin: GlassSpacing.sm + 2.0,
    topBorderRadius: GlassRadii.lg,
    padding: EdgeInsets.zero,
    builder: (sheetContext) => GlassDetailSheetContent(
      title: title,
      onClose: () => Navigator.pop(sheetContext),
      child: builder(sheetContext),
    ),
  );
}
