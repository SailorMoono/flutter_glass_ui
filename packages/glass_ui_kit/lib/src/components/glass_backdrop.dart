import 'package:flutter/material.dart';

import '../tokens.dart';

/// 柔和渐变背景 + 三个光斑，作为玻璃控件的衬底。
class GlassBackdrop extends StatelessWidget {
  const GlassBackdrop({
    super.key,
    this.colors = GlassColors.backdrop,
    this.showBlobs = true,
  });

  final List<Color> colors;
  final bool showBlobs;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors,
            ),
          ),
        ),
        if (showBlobs) ...const [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(1.1, -0.55),
                radius: 0.9,
                colors: [GlassColors.blobBlue, GlassColors.blobBlueClear],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-1.1, 0.4),
                radius: 0.85,
                colors: [GlassColors.blobCyan, GlassColors.blobCyanClear],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.8, 1.1),
                radius: 0.65,
                colors: [GlassColors.blobPink, GlassColors.blobPinkClear],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
