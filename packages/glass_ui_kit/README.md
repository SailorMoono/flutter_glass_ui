# glass_ui_kit

从「液态玻璃联系人 Demo」中抽取的 Flutter 组件风格库。把颜色、字号、间距、圆角和玻璃参数收敛为令牌，并提供不依赖业务模型的通用组件，方便在后续项目中直接复用。

## 快速接入

```yaml
dependencies:
  flutter:
    sdk: flutter
  glass_ui_kit:
    path: ../glass_ui_kit
```

应用入口需要用 `liquid_glass_widgets` 包装：

```dart
LiquidGlassWidgets.wrap(
  brightnessResolver: Theme.maybeBrightnessOf,
  child: MaterialApp(
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: GlassColors.accent),
      extensions: const {GlassTokens.standard},
    ),
    home: const MyPage(),
  ),
);
```

页面组合示例：

```dart
GlassScaffold(
  background: const GlassBackdrop(),
  bottomBar: GlassBottomTabs(
    items: const [
      GlassTabItem(icon: Icon(Icons.list), label: '全部'),
      GlassTabItem(icon: Icon(Icons.star), label: '收藏'),
    ],
    selectedIndex: 0,
    onTabSelected: (index) {},
  ),
  body: Padding(
    padding: const EdgeInsets.all(GlassSpacing.xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(eyebrow: 'MY APP', title: '标题'),
        SizedBox(height: GlassSpacing.xxl),
        GlassSearchField(placeholder: '搜索'),
        SizedBox(height: GlassSpacing.lg),
        GlassSurfaceCard(child: Text('内容卡片')),
      ],
    ),
  ),
);
```

## 运行组件展示

```sh
cd example
flutter pub get
flutter run -d <device-id>
```

展示页包含三个标签：**组件**（卡片、头像、搜索、按钮、空状态）、**令牌**（色板、文字层级、圆角）、**关于**（接入方式）。

## 目录结构

```
glass_ui_kit/
  lib/
    glass_ui_kit.dart          # 统一导出
    src/tokens.dart            # 颜色 / 字号 / 间距 / 圆角 / ThemeExtension
    src/glass_settings.dart    # clearGlass / sheetGlass / actionGlass
    src/components/            # 通用基础组件
    src/patterns/              # 页面级组合模式
  docs/DESIGN_SYSTEM.md        # 完整设计规范
  example/                     # 可运行的组件展示应用
  test/                        # 令牌测试
```

## 设计原则

1. 页面不写死颜色和字号，只引用令牌。
2. 组件不依赖业务模型，只接收通用参数。
3. 样式覆盖通过 `ThemeData.extensions` 的 `GlassTokens` 完成。
4. 新增组件时先判断它属于 `components` 还是 `patterns`，并在 example 中补上展示。

详细规范见 [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md)。
