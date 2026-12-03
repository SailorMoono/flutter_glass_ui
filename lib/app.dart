import 'package:flutter/material.dart';
import 'package:glass_ui_kit/glass_ui_kit.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import 'features/showcase/showcase_page.dart';

/// 去掉 Flutter 层的回弹指示与弹簧滚动，避免拉伸玻璃着色器的采样纹理。
class _NoOverscrollBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const ClampingScrollPhysics();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Color _seedColor = GlassColors.accent;

  void _changeThemeColor(Color color) {
    setState(() => _seedColor = color);
  }

  @override
  Widget build(BuildContext context) {
    return LiquidGlassWidgets.wrap(
      brightnessResolver: Theme.maybeBrightnessOf,
      child: ScrollConfiguration(
        behavior: _NoOverscrollBehavior(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: '组件展示 · Liquid Glass',
          theme: ThemeData(
            brightness: Brightness.light,
            colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
            fontFamilyFallback: const ['PingFang SC', 'Microsoft YaHei'],
            scaffoldBackgroundColor: Colors.transparent,
            extensions: {GlassTokens.standard.copyWith(primary: _seedColor)},
          ),
          home: ShowcasePage(
            seedColor: _seedColor,
            onThemeColorChanged: _changeThemeColor,
          ),
        ),
      ),
    );
  }
}
