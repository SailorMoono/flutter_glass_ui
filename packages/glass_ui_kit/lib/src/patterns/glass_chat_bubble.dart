import 'package:flutter/material.dart';

import '../tokens.dart';

/// 气泡位于左侧（对方）或右侧（自己）。
enum GlassChatBubbleSide { incoming, outgoing }

/// 聊天气泡，统一左右布局、尾巴、发送者、时间和状态插槽。
class GlassChatBubble extends StatelessWidget {
  const GlassChatBubble({
    super.key,
    required this.message,
    this.side = GlassChatBubbleSide.incoming,
    this.sender,
    this.avatar,
    this.time,
    this.status,
    this.maxWidth = 280,
    this.onTap,
    this.messageStyle,
    this.bubbleColor,
  });

  final String message;
  final GlassChatBubbleSide side;
  final String? sender;
  final Widget? avatar;
  final String? time;
  final Widget? status;
  final double maxWidth;
  final VoidCallback? onTap;
  final TextStyle? messageStyle;
  final Color? bubbleColor;

  bool get _isOutgoing => side == GlassChatBubbleSide.outgoing;

  @override
  Widget build(BuildContext context) {
    final primary = GlassTokens.of(context).primary;
    final fill = bubbleColor ??
        (_isOutgoing
            ? primary.withValues(alpha: 0.16)
            : GlassColors.glassFill);
    final border = _isOutgoing
        ? primary.withValues(alpha: 0.32)
        : GlassColors.glassBorder;
    final radius = BorderRadius.only(
      topLeft: Radius.circular(18),
      topRight: Radius.circular(18),
      bottomLeft: Radius.circular(_isOutgoing ? 18 : 6),
      bottomRight: Radius.circular(_isOutgoing ? 6 : 18),
    );

    final bubble = Container(
      constraints: BoxConstraints(maxWidth: maxWidth),
      padding: const EdgeInsets.symmetric(
        horizontal: GlassSpacing.lg,
        vertical: GlassSpacing.md,
      ),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: radius,
        border: Border.all(color: border),
      ),
      child: Text(
        message,
        style: messageStyle ?? GlassTypography.body,
      ),
    );

    final column = Column(
      crossAxisAlignment:
          _isOutgoing ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (sender != null) ...[
          Text(sender!, style: GlassTypography.captionMuted),
          const SizedBox(height: 4),
        ],
        bubble,
        if (time != null || status != null) ...[
          const SizedBox(height: 5),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (time != null)
                Text(time!, style: GlassTypography.captionMuted),
              if (time != null && status != null)
                const SizedBox(width: 5),
              if (status != null) status!,
            ],
          ),
        ],
      ],
    );

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!_isOutgoing && avatar != null) ...[
          avatar!,
          const SizedBox(width: GlassSpacing.sm),
        ],
        Flexible(child: column),
        if (_isOutgoing && avatar != null) ...[
          const SizedBox(width: GlassSpacing.sm),
          avatar!,
        ],
      ],
    );

    if (onTap == null) return content;

    return Semantics(
      button: true,
      child: GestureDetector(onTap: onTap, child: content),
    );
  }
}
