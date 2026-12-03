import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glass_ui_kit/glass_ui_kit.dart';

void main() {
  test('standard tokens expose the documented values', () {
    expect(GlassTokens.standard.primary, GlassColors.accent);
    expect(GlassTypography.pageTitle.fontSize, 38);
    expect(GlassRadii.md, 20);
    expect(GlassSpacing.sm, 8);
  });

  test('tokens can be overridden through copyWith', () {
    const custom = GlassTokens(primary: Color(0xFF000000));
    final updated = GlassTokens.standard.copyWith(primary: custom.primary);
    expect(updated.primary, const Color(0xFF000000));
    expect(updated.inkPrimary, GlassColors.inkPrimary);
  });
}
