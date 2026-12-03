import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../glass_settings.dart';

/// 原始联系人详情 demo 的按钮，代码原样搬过来。
class GlassActionButton extends StatelessWidget {
  const GlassActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.settings,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final LiquidGlassSettings? settings;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) => GlassButton(
          label: label,
          width: constraints.maxWidth,
          height: 50,
          shape: const LiquidRoundedSuperellipse(borderRadius: 12),
          settings: settings ??
              clearGlass.copyWith(
                glassColor: const Color(0x0AFFFFFF),
                frost: 0,
                frostOpacity: 0,
                frostWeight: 0,
                blur: .2,
                blurWeight: .15,
                thickness: 18,
              ),
          icon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 19, color: const Color(0xFF4459A9)),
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
          onTap: onTap ?? () {},
        ),
      );
}
