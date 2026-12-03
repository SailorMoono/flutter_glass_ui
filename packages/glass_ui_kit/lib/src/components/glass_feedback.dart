import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';
import 'glass_action_button.dart';

/// 提示条，统一默认类型和时长。
///
/// 用不透明底板自绘，而不是依赖库的 GlassToast：GlassToast 的 premium
/// 折射玻璃（默认 saturation 1.3）会在文字下方产生黄绿色色散条纹。
VoidCallback showGlassToast(
  BuildContext context, {
  required String message,
  Widget? icon,
  lg.GlassToastType type = lg.GlassToastType.success,
  lg.GlassToastPosition position = lg.GlassToastPosition.bottom,
  Duration duration = const Duration(seconds: 3),
  lg.GlassToastAction? action,
  lg.LiquidGlassSettings? settings,
  lg.GlassQuality? quality,
}) {
  final overlay = Overlay.of(context);
  final color = _toastSemanticColor(type);
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => Positioned(
      left: 0,
      right: 0,
      bottom: position == lg.GlassToastPosition.bottom ? 96 : null,
      top: position == lg.GlassToastPosition.top ? 48 : null,
      child: Center(
        child: _ToastBar(
          message: message,
          icon: icon ?? Icon(Icons.check_circle, color: color, size: 20),
          color: color,
          action: action,
          onDismiss: () => entry.remove(),
        ),
      ),
    ),
  );
  overlay.insert(entry);
  Future<void>.delayed(duration, () {
    if (entry.mounted) entry.remove();
  });
  return () {
    if (entry.mounted) entry.remove();
  };
}

Color _toastSemanticColor(lg.GlassToastType type) {
  switch (type) {
    case lg.GlassToastType.error:
      return const Color(0xFFD64545);
    case lg.GlassToastType.info:
      return const Color(0xFF3A72D8);
    case lg.GlassToastType.warning:
      return const Color(0xFFD98A1F);
    case lg.GlassToastType.neutral:
      return GlassColors.inkSecondary;
    case lg.GlassToastType.success:
      return const Color(0xFF2E9E5B);
  }
}

class _ToastBar extends StatelessWidget {
  const _ToastBar({
    required this.message,
    required this.icon,
    required this.color,
    required this.onDismiss,
    this.action,
  });

  final String message;
  final Widget icon;
  final Color color;
  final VoidCallback onDismiss;
  final lg.GlassToastAction? action;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400, minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F8FF),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33121C36),
              blurRadius: 18,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                message,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF242D48),
                ),
              ),
            ),
            if (action != null) ...[
              const SizedBox(width: 12),
              TextButton(
                onPressed: () {
                  action!.onPressed();
                  onDismiss();
                },
                child: Text(action!.label),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 二次确认弹窗，默认取消 + 确认两个动作。
Future<T?> showGlassConfirmDialog<T>({
  required BuildContext context,
  String? title,
  String? message,
  Widget? content,
  String cancelLabel = '取消',
  String confirmLabel = '确定',
  VoidCallback? onConfirm,
  bool isDestructive = false,
  lg.LiquidGlassSettings? settings,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    barrierColor: GlassColors.barrier,
    builder: (dialogContext) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Container(
          padding: const EdgeInsets.all(GlassSpacing.xxl),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F8FF),
            borderRadius: BorderRadius.circular(GlassRadii.lg),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title != null)
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: GlassTypography.title,
                ),
              if (message != null) ...[
                const SizedBox(height: GlassSpacing.md),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: GlassTypography.body,
                ),
              ],
              if (content != null) ...[
                const SizedBox(height: GlassSpacing.md),
                content,
              ],
              const SizedBox(height: GlassSpacing.xxl),
              Row(
                children: [
                  Expanded(
                    child: GlassActionButton(
                      label: cancelLabel,
                      icon: Icons.close,
                      settings: settings,
                      onTap: () => Navigator.pop(dialogContext),
                    ),
                  ),
                  const SizedBox(width: GlassSpacing.md),
                  Expanded(
                    child: GlassActionButton(
                      label: confirmLabel,
                      icon: isDestructive
                          ? Icons.delete_outline
                          : Icons.check,
                      settings: settings,
                      onTap: () {
                        onConfirm?.call();
                        Navigator.pop(dialogContext, true);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// 加载占位块，带轻微呼吸动画。
class GlassSkeleton extends StatefulWidget {
  const GlassSkeleton({
    super.key,
    this.width = double.infinity,
    this.height = 16,
    this.borderRadius = GlassRadii.sm,
    this.color,
  });

  final double width;
  final double height;
  final double borderRadius;
  final Color? color;

  @override
  State<GlassSkeleton> createState() => _GlassSkeletonState();
}

class _GlassSkeletonState extends State<GlassSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.45, end: 1).animate(_controller),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: widget.color ?? GlassColors.glassFill,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      ),
    );
  }
}
