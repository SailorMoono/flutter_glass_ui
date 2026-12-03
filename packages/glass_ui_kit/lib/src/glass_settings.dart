import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

/// 列表、搜索框、标签栏使用的清透玻璃。
final LiquidGlassSettings clearGlass =
    LiquidGlassSettings.ios26Light.copyWith(
  glassColor: const Color(0x20FFFFFF),
  blur: 0.4,
  blurWeight: 0.35,
  frost: 3,
  frostOpacity: 0.12,
  frostWeight: 0.3,
  saturation: 1.15,
  thickness: 24,
);

/// 底部详情面板使用的更厚重玻璃。
final LiquidGlassSettings sheetGlass = clearGlass.copyWith(
  glassColor: const Color(0xC2EFF3FF),
  frost: 16,
  frostOpacity: 0.65,
  frostWeight: 1.4,
  blurWeight: 0.8,
);

/// 详情面板里的操作按钮使用的轻量玻璃。
final LiquidGlassSettings actionGlass = clearGlass.copyWith(
  glassColor: const Color(0x0AFFFFFF),
  frost: 0,
  frostOpacity: 0,
  frostWeight: 0,
  blur: 0.2,
  blurWeight: 0.15,
  thickness: 18,
);
