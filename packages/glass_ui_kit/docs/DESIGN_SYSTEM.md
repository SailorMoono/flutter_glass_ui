# glass_ui_kit 设计规范

这份文档是 `glass_ui_kit` 的唯一事实来源。新增页面时优先从这里取值，而不是在 widget 里写颜色或字号。

## 一、分层结构

| 层 | 位置 | 职责 | 是否依赖业务 |
| --- | --- | --- | --- |
| 令牌层 | `lib/src/tokens.dart`、`glass_settings.dart` | 颜色、字号、间距、圆角、玻璃参数 | 否 |
| 基础组件层 | `lib/src/components/` | 卡片、头像、背景、按钮 | 否 |
| 组合模式层 | `lib/src/patterns/` | 页头、分组标题、空状态、搜索框、底部标签 | 否 |
| 业务页面层 | 使用方项目 | 组装组件、处理数据与交互 | 是 |

规则：依赖只能从上往下。业务页面可以引用任何层；组件和模式不能反向依赖业务模型。

## 二、颜色令牌

定义于 `GlassColors`。

| 令牌 | 值 | 用途 |
| --- | --- | --- |
| `accent` | `#5265D8` | 主题种子色、头像默认色 |
| `inkPrimary` | `#242D48` | 页面主标题、大号数值 |
| `inkCard` | `#2C3550` | 卡片内标题 |
| `inkSecondary` | `#596780` | 正文、公司名称、分组标题 |
| `inkMuted` | `#78839F` | 辅助文字、眉题、计数 |
| `starGold` | `#C49A53` | 收藏星标 |
| `chevron` | `#A9B1C6` | 右箭头、空状态图标 |
| `actionText` | `#344678` | 操作按钮文字 |
| `actionIcon` | `#4459A9` | 操作按钮图标 |
| `glassBorder` | `#70FFFFFF` | 玻璃控件描边 |
| `glassFill` | `#33FFFFFF` | 玻璃卡片半透明填充 |
| `indicator` | `#225665C0` | 底部标签选中指示 |
| `barrier` | `#73121C36` | 模态遮罩 |
| `backdrop` | `#E6F1FC → #CAD6F3 → #E2D2ED` | 页面背景渐变 |

`GlassTokens`（`ThemeExtension`）暴露可覆盖的六个颜色：`primary`、`inkPrimary`、`inkSecondary`、`inkMuted`、`glassBorder`、`glassFill`。通过 `ThemeData.extensions: const {GlassTokens.standard}` 注入，换主题时替换这个令牌实例即可。

## 三、字体令牌

定义于 `GlassTypography`。

| 令牌 | 字号 | 字重 | 颜色 | 典型用途 |
| --- | --- | --- | --- | --- |
| `eyebrow` | 13 | 400 | `inkMuted` | 页面眉题，字距 2 |
| `pageTitle` | 38 | 800 | `inkPrimary` | 页面大标题，字距 -1 |
| `title` | 28 | 700 | `inkPrimary` | 详情标题 |
| `value` | 22 | 600 | `inkPrimary` | 电话号码等重要数值 |
| `cardTitle` | 17 | 600 | `inkCard` | 列表项标题 |
| `body` | 14 | 400 | `inkSecondary` | 正文、说明 |
| `caption` | 12 | 400 | `inkSecondary` | 公司、电话等次要信息 |
| `captionMuted` | 12 | 400 | `inkMuted` | 计数、占位提示 |
| `action` | 14 | 600 | `actionText` | 操作按钮文字 |

中文字体回退顺序：`PingFang SC`、`Microsoft YaHei`。

## 四、间距与圆角

定义于 `GlassSpacing` 与 `GlassRadii`。

| 令牌 | 值 |
| --- | --- |
| `xs` | 4 |
| `sm` | 8 |
| `md` | 12 |
| `lg` | 16 |
| `xl` | 20 |
| `xxl` | 24 |
| `xxxl` | 26 |

| 令牌 | 值 | 用途 |
| --- | --- | --- |
| `sm` | 12 | 按钮、小色块 |
| `md` | 20 | 列表卡片 |
| `lg` | 32 | 详情面板顶部 |

## 五、玻璃参数

定义于 `lib/src/glass_settings.dart`，基于 `LiquidGlassSettings.ios26Light`。

| 参数 | `clearGlass` | `sheetGlass` | `actionGlass` |
| --- | --- | --- | --- |
| `glassColor` | `#20FFFFFF` | `#C2EFF3FF` | `#0AFFFFFF` |
| `blur` | 0.4 | 继承 | 0.2 |
| `blurWeight` | 0.35 | 0.8 | 0.15 |
| `frost` | 3 | 16 | 0 |
| `frostOpacity` | 0.12 | 0.65 | 0 |
| `frostWeight` | 0.3 | 1.4 | 0 |
| `saturation` | 1.15 | 继承 | 继承 |
| `thickness` | 24 | 继承 | 18 |

- `clearGlass`：列表卡片、搜索框、底部标签栏。
- `sheetGlass`：底部详情面板，霜感更强、更厚重。
- `actionGlass`：面板内操作按钮，接近透明以免玻璃叠玻璃。

## 六、组件清单

### 基础组件（`src/components/`）

| 组件 | 关键参数 | 说明 |
| --- | --- | --- |
| `GlassSurfaceCard` | `child`、`onTap`、`padding`、`margin`、`borderRadius` | 通用玻璃卡片，点击时带 InkWell 水波纹；改名以避开依赖库同名组件 |
| `GlassAvatar` | `label`、`color`、`radius` | 文字头像，只取首字，不依赖联系人模型 |
| `GlassBackdrop` | `colors`、`showBlobs` | 渐变背景与三处光斑，作为玻璃控件衬底 |
| `GlassActionButton` | `label`、`icon`、`onTap`、`width`、`height`、`settings`、`enabled` | 图标 + 文字的玻璃按钮，与最初联系人详情 demo 使用同一套 GlassButton 配置，默认撑满父宽度 |
| `GlassElevatedButton` | `label`、`icon`、`onTap`、`settings`、`quality`、`width`、`height` | 自带高光和阴影的独立按钮，内部已封装 GlassSheetScope 的完整玻璃环境，任意页面直接用即有详情弹窗级高光、无黑条、两侧无深色边 |
| `GlassCloseButton` | `onTap`、`size`、`icon`、`iconSize`、`settings`、`isolated`、`quality` | 36×36 圆形关闭按钮；默认不传 settings、自带独立分层，保留边缘高光 |
| `GlassValueSlider` | `value`、`onChanged`、`min`、`max`、`divisions`、`activeColor`、`inactiveColor`、`settings`、`isolated`、`quality` | 玻璃滑块，默认主题色轨道；命名为 ValueSlider 以避开依赖库同名组件 |
| `GlassProgressBar` | `value`、`height`、`color`、`backgroundColor`、`settings`、`isolated`、`quality` | 线性玻璃进度条；value 为 null 时显示不确定进度 |
| `GlassValueSwitch` | `value`、`onChanged`、`activeColor`、`inactiveColor`、`width`、`height`、`settings`、`isolated`、`quality` | 玻璃开关，默认主题色；命名为 ValueSwitch 以避开依赖库同名组件 |
| `GlassListRow` | `title`、`subtitle`、`leading`、`trailing`、`onTap` | 设置行 / 列表行，统一标题与副标题样式 |
| `GlassInputField` | `controller`、`placeholder`、`prefixIcon`、`suffixIcon`、`obscureText`、`settings` | 通用输入框；命名为 InputField 以避开依赖库同名组件 |
| `GlassSegmentedTabs` | `items`、`selectedIndex`、`onChanged` | 页内分段切换，区别于底部导航 |
| `GlassTagChip` | `label`、`icon`、`onTap`、`selected` | 标签 Chip，选中色跟随主题 |
| `GlassCountBadge` / `GlassCountBadge.dot` | `child`、`count`、`position`、`dotColor` | 未读数或状态圆点徽章 |
| `GlassSeparator` | `thickness`、`indent`、`endIndent`、`color`、`axis` | 玻璃分隔线 |
| `GlassSkeleton` | `width`、`height`、`borderRadius`、`color` | 带呼吸动画的加载占位块 |

### 组合模式（`src/patterns/`）

| 组件 | 关键参数 | 说明 |
| --- | --- | --- |
| `PageHeader` | `eyebrow`、`title`、`trailing` | 眉题 + 大标题 + 尾部信息 |
| `SectionHeader` | `title`、`count`、`countSuffix` | 列表分组标题与数量 |
| `EmptyState` | `icon`、`title`、`message` | 统一空状态 |
| `GlassSearchField` | `controller`、`placeholder`、`onChanged`、`settings` | 预设令牌的玻璃搜索框 |
| `GlassBottomTabs` | `items`、`selectedIndex`、`onTabSelected` | 预设令牌的玻璃底部导航 |
| `showGlassDetailSheet` / `GlassDetailSheetContent` | `title`、`builder`、`halfSize`、`fullSize`、`settings` | 联系人详情同风格弹窗；统一面板配置、渐变底、标题栏与滚动内容区 |
| `showGlassToast` | `message`、`type`、`position`、`duration`、`action` | 玻璃提示条，统一类型和时长 |
| `showGlassConfirmDialog` | `title`、`message`、`confirmLabel`、`cancelLabel`、`onConfirm`、`isDestructive` | 二次确认弹窗，用 GlassSurfaceCard + GlassActionButton 自绘，避免依赖库弹窗的折射彩边 |
| `GlassTopBar` | `title`、`leading`、`actions`、`onBack` | 顶部导航栏，与 GlassBottomTabs 配套 |
| `GlassSheetScope` | `child`、`settings`、`quality`、`shape`、`padding` | 精确复刻 GlassModalSheet 给子内容的完整玻璃衬底，让任意页面里的玻璃控件获得和详情弹窗一致的强边缘高光且无黑条。层级：AdaptiveGlass(useOwnLayer:true) → InheritedLiquidGlass(hasExplicitSettings:false) → GlassIsolationScope(isolated:true) → 近白渐变衬底。用于把一组按钮/控件放进弹窗级玻璃环境 |
| `GlassChatBubble` | `message`、`side`、`sender`、`avatar`、`time`、`status`、`maxWidth` | 聊天气泡，支持收发两侧、尾巴、时间与状态，强调色跟随主题 |

## 七、使用约定

1. 入口必须调用 `LiquidGlassWidgets.wrap(...)`，否则玻璃着色器不会初始化。
2. 页面背景用 `GlassBackdrop`，页面骨架用 `GlassScaffold`。
3. 不要在页面里写 `Color(0xFF...)`、`fontSize: 17` 这类字面量，先在令牌中定义再引用。
4. 组件不接受 `Contact` 这类业务对象，只接收 `String`、`Color`、`Widget`、`VoidCallback` 等通用类型。
5. 需要换色时优先用 `ThemeData.extensions` 覆盖 `GlassTokens`，不要逐个改组件。
6. 不要在 `GlassSurfaceCard` / `GlassContainer` 内嵌 `GlassButton` 等交互玻璃控件，会出现玻璃叠玻璃的视觉退化；把按钮放在卡片外部或同一层级。
7. `GlassActionButton` 不再叠加独立分层或额外阴影，和最初的联系人详情 demo 使用同一个 `GlassButton` 构造方式；`GlassCloseButton` 保持原 demo 的独立分层配置不变。
8. 主题色切换通过 `ThemeData.extensions: {GlassTokens.standard.copyWith(primary: color)}` 实现；滑块、进度条、开关、分段控件、Chip、徽章的默认强调色会读取 `GlassTokens.of(context).primary`，组件页面点击色块即可验证。

## 八、接入新项目

```yaml
dependencies:
  glass_ui_kit:
    path: ../glass_ui_kit
```

如果放在独立仓库，把 `path` 换成 `git:` 地址即可。包名和目录名 `glass_ui_kit` 保持一致，避免多处引用混乱。

## 九、新增组件的流程

1. 判断层级：纯展示与交互放 `components`；页面级组合放 `patterns`。
2. 只使用令牌，不写死样式值。
3. 参数保持业务无关，必要时提供 `settings` 覆盖点。
4. 在 `lib/glass_ui_kit.dart` 中导出。
5. 在 `example/lib/main.dart` 的对应标签页加展示样例。
6. 运行 `flutter analyze` 与 `flutter test` 确认无回归。
