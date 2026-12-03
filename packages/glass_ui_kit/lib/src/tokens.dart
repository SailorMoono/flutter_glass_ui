import 'package:flutter/material.dart';

/// 项目级颜色令牌。组件只引用这里，不直接写死颜色值。
@immutable
class GlassColors {
  const GlassColors._();

  static const Color accent = Color(0xFF5265D8);
  static const Color inkPrimary = Color(0xFF242D48);
  static const Color inkCard = Color(0xFF2C3550);
  static const Color inkSecondary = Color(0xFF596780);
  static const Color inkMuted = Color(0xFF78839F);
  static const Color starGold = Color(0xFFC49A53);
  static const Color chevron = Color(0xFFA9B1C6);
  static const Color actionText = Color(0xFF344678);
  static const Color actionIcon = Color(0xFF4459A9);
  static const Color glassBorder = Color(0x70FFFFFF);
  static const Color glassFill = Color(0x33FFFFFF);
  static const Color indicator = Color(0x225665C0);
  static const Color barrier = Color(0x73121C36);

  /// 联系人 Demo 的背景渐变。
  static const List<Color> backdrop = <Color>[
    Color(0xFFE6F1FC),
    Color(0xFFCAD6F3),
    Color(0xFFE2D2ED),
  ];

  static const Color blobBlue = Color(0x9994A9EB);
  static const Color blobBlueClear = Color(0x0094A9EB);
  static const Color blobCyan = Color(0x887ED4DC);
  static const Color blobCyanClear = Color(0x007ED4DC);
  static const Color blobPink = Color(0x99E5ACCE);
  static const Color blobPinkClear = Color(0x00E5ACCE);

  static const List<Color> sheet = <Color>[
    Color(0xE6F1F5FF),
    Color(0xF5E9EFFB),
  ];
}

/// 字体令牌：字号、字重、颜色统一在这里定义。
class GlassTypography {
  const GlassTypography._();

  static const TextStyle eyebrow = TextStyle(
    fontSize: 13,
    color: GlassColors.inkMuted,
    letterSpacing: 2,
  );
  static const TextStyle pageTitle = TextStyle(
    fontSize: 38,
    fontWeight: FontWeight.w800,
    color: GlassColors.inkPrimary,
    letterSpacing: -1,
  );
  static const TextStyle title = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: GlassColors.inkPrimary,
  );
  static const TextStyle value = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: GlassColors.inkPrimary,
  );
  static const TextStyle cardTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: GlassColors.inkCard,
  );
  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: GlassColors.inkSecondary,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    color: GlassColors.inkSecondary,
  );
  static const TextStyle captionMuted = TextStyle(
    fontSize: 12,
    color: GlassColors.inkMuted,
  );
  static const TextStyle action = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: GlassColors.actionText,
  );
}

/// 间距令牌。
class GlassSpacing {
  const GlassSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 26;
}

/// 圆角令牌。
class GlassRadii {
  const GlassRadii._();

  static const double sm = 12;
  static const double md = 20;
  static const double lg = 32;
}

/// 可通过 ThemeData.extensions 覆盖的主题令牌。
@immutable
class GlassTokens extends ThemeExtension<GlassTokens> {
  const GlassTokens({
    this.primary = GlassColors.accent,
    this.inkPrimary = GlassColors.inkPrimary,
    this.inkSecondary = GlassColors.inkSecondary,
    this.inkMuted = GlassColors.inkMuted,
    this.glassBorder = GlassColors.glassBorder,
    this.glassFill = GlassColors.glassFill,
  });

  final Color primary;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color glassBorder;
  final Color glassFill;

  static const GlassTokens standard = GlassTokens();

  /// 读取主题中注入的令牌；未注入时回退到标准令牌。
  static GlassTokens of(BuildContext context) =>
      Theme.of(context).extension<GlassTokens>() ?? standard;

  @override
  GlassTokens copyWith({
    Color? primary,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkMuted,
    Color? glassBorder,
    Color? glassFill,
  }) {
    return GlassTokens(
      primary: primary ?? this.primary,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkMuted: inkMuted ?? this.inkMuted,
      glassBorder: glassBorder ?? this.glassBorder,
      glassFill: glassFill ?? this.glassFill,
    );
  }

  @override
  GlassTokens lerp(ThemeExtension<GlassTokens>? other, double t) {
    if (other is! GlassTokens) return this;
    return GlassTokens(
      primary: Color.lerp(primary, other.primary, t)!,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t)!,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
    );
  }
}
