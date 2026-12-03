import 'package:flutter/material.dart';
import 'package:glass_ui_kit/glass_ui_kit.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../contacts/contacts_page.dart';
import 'video_view.dart';

/// 组件风格展示主页，所有控件来自 glass_ui_kit。
const List<Color> _themeColors = <Color>[
  GlassColors.accent,
  Color(0xFF0F6E56),
  Color(0xFFB45309),
  Color(0xFFA32D2D),
  Color(0xFF534AB7),
];

class ShowcasePage extends StatefulWidget {
  const ShowcasePage({
    super.key,
    this.seedColor = GlassColors.accent,
    this.onThemeColorChanged,
  });

  final Color seedColor;
  final ValueChanged<Color>? onThemeColorChanged;

  @override
  State<ShowcasePage> createState() => _ShowcasePageState();
}

class _ShowcasePageState extends State<ShowcasePage> {
  int _tab = 0;
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<GlassTabItem> get _tabs => const [
        GlassTabItem(icon: Icon(Icons.widgets_outlined), label: '组件'),
        GlassTabItem(icon: Icon(Icons.palette_outlined), label: '令牌'),
        GlassTabItem(icon: Icon(Icons.article_outlined), label: '详情复刻'),
        GlassTabItem(icon: Icon(Icons.play_circle_outline), label: '视频'),
      ];

  void _openContacts() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const ContactsPage(),
      ),
    );
  }

  Widget get _content {
    if (_tab == 1) return const _TokensView();
    if (_tab == 2) return const _DetailReplicaView();
    if (_tab == 3) return const VideoView();
    return _ComponentsView(
      controller: _controller,
      onOpenContacts: _openContacts,
      seedColor: widget.seedColor,
      onThemeColorChanged: widget.onThemeColorChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassScaffold(
        background: const GlassBackdrop(),
        bottomBar: GlassBottomTabs(
          items: _tabs,
          selectedIndex: _tab,
          onTabSelected: (index) => setState(() => _tab = index),
        ),
        body: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 190),
                child: _content,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ComponentsView extends StatelessWidget {
  const _ComponentsView({
    required this.controller,
    required this.onOpenContacts,
    required this.seedColor,
    this.onThemeColorChanged,
  });

  final TextEditingController controller;
  final VoidCallback onOpenContacts;
  final Color seedColor;
  final ValueChanged<Color>? onThemeColorChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageHeader(
          eyebrow: 'GLASS UI KIT',
          title: '组件展示',
          trailing: Text('v0.1.0', style: GlassTypography.captionMuted),
        ),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(title: '主题颜色', count: 5, countSuffix: '个'),
        const SizedBox(height: GlassSpacing.md),
        Row(
          children: [
            for (final color in _themeColors)
              Padding(
                padding: const EdgeInsets.only(right: GlassSpacing.md),
                child: GestureDetector(
                  onTap: () => onThemeColorChanged?.call(color),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: color == seedColor
                            ? GlassColors.inkPrimary
                            : GlassColors.glassBorder,
                        width: color == seedColor ? 2.5 : 1,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: GlassSpacing.xxl),
        GlassSearchField(
          controller: controller,
          placeholder: '搜索组件（示例）',
          onChanged: (_) {},
        ),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(title: '基础组件', count: 4),
        GlassSurfaceCard(
          child: Row(
            children: [
              const GlassAvatar(label: '液', color: GlassColors.accent),
              const SizedBox(width: GlassSpacing.lg - 2.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GlassSurfaceCard + GlassAvatar',
                        style: GlassTypography.cardTitle),
                    const SizedBox(height: 5),
                    Text('卡片与头像都不依赖任何业务模型',
                        style: GlassTypography.caption),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right,
                  size: 15, color: GlassColors.chevron),
            ],
          ),
        ),
        GlassSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('GlassBackdrop', style: GlassTypography.cardTitle),
              const SizedBox(height: GlassSpacing.sm),
              Text('这页背景本身就是 GlassBackdrop：柔和渐变加三处光斑，'
                  '为玻璃控件提供衬底。',
                  style: GlassTypography.body),
            ],
          ),
        ),
        const SizedBox(height: GlassSpacing.lg),
        const SectionHeader(title: '操作按钮', count: 3),
        const SizedBox(height: GlassSpacing.lg),
        Row(
          children: [
            Expanded(
              child: GlassActionButton(
                label: '拨打电话',
                icon: Icons.phone_outlined,
                onTap: () {},
              ),
            ),
            const SizedBox(width: GlassSpacing.md),
            Expanded(
              child: GlassActionButton(
                label: '发送消息',
                icon: Icons.chat_bubble_outline,
                onTap: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: GlassSpacing.md),
        GlassActionButton(
          label: '打开联系人 Demo',
          icon: Icons.arrow_forward_ios,
          onTap: onOpenContacts,
        ),
        const SizedBox(height: GlassSpacing.md),
        GlassActionButton(
          label: '打开通用详情面板',
          icon: Icons.open_in_new,
          onTap: () => showGlassDetailSheet<void>(
            context: context,
            title: '通用详情面板',
            builder: (sheetContext) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlassSurfaceCard(
                  child: Text(
                    '这是用 kit 的 showGlassDetailSheet 打开的面板，'
                    '标题栏、渐变底、滚动区都由组件提供。',
                    style: GlassTypography.body,
                  ),
                ),
                const SizedBox(height: GlassSpacing.lg),
                GlassActionButton(
                  label: '知道了',
                  icon: Icons.check,
                  onTap: () => Navigator.pop(sheetContext),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(
          title: '滑块、进度与开关',
          count: 3,
          countSuffix: '个',
        ),

        const SizedBox(height: GlassSpacing.lg),
        const _SliderProgressDemo(),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(title: '扩展组件', count: 9, countSuffix: '个'),
        const SizedBox(height: GlassSpacing.lg),
        const _MoreComponentsDemo(),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(title: '聊天气泡', count: 1, countSuffix: '种'),
        const SizedBox(height: GlassSpacing.lg),
        const _ChatBubbleDemo(),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(title: '按钮', count: 2),
        const SizedBox(height: GlassSpacing.lg),
        GlassElevatedButton(
          label: '自带高光按钮',
          icon: Icons.auto_awesome,
          onTap: () {},
        ),
        const SizedBox(height: GlassSpacing.md),
        GlassActionButton(
          label: '普通按钮',
          icon: Icons.star_border,
          onTap: () {},
        ),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(title: '图标按钮', count: 1),
        const SizedBox(height: GlassSpacing.lg),
        Row(
          children: [
            GlassCloseButton(onTap: () {}),
            const SizedBox(width: GlassSpacing.md),
            const Text(
              'GlassCloseButton · 36×36',
              style: GlassTypography.caption,
            ),
          ],
        ),
        const SizedBox(height: GlassSpacing.xxl),
        const SectionHeader(title: '空状态', count: 1),
        GlassSurfaceCard(
          child: SizedBox(
            height: 170,
            child: EmptyState(
              icon: Icons.search_off,
              title: '没有找到组件',
              message: '换个关键词再试试',
            ),
          ),
        ),
      ],
    );
  }
}

class _TokensView extends StatelessWidget {
  const _TokensView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageHeader(
          eyebrow: 'DESIGN TOKENS',
          title: '设计令牌',
          trailing: Text('可主题化', style: GlassTypography.captionMuted),
        ),
        const SizedBox(height: GlassSpacing.xxl),
        GlassSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('颜色', style: GlassTypography.cardTitle),
              SizedBox(height: GlassSpacing.lg),
              Wrap(
                spacing: GlassSpacing.md,
                runSpacing: GlassSpacing.md,
                children: [
                  _Swatch(color: GlassColors.accent, label: 'accent'),
                  _Swatch(color: GlassColors.inkPrimary, label: 'inkPrimary'),
                  _Swatch(
                      color: GlassColors.inkSecondary, label: 'inkSecondary'),
                  _Swatch(color: GlassColors.inkMuted, label: 'inkMuted'),
                  _Swatch(color: GlassColors.starGold, label: 'starGold'),
                ],
              ),
            ],
          ),
        ),
        GlassSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('文字层级', style: GlassTypography.cardTitle),
              SizedBox(height: GlassSpacing.lg),
              Text('页面标题 38 / w800', style: GlassTypography.pageTitle),
              SizedBox(height: GlassSpacing.sm),
              Text('区块标题 28 / w700', style: GlassTypography.title),
              SizedBox(height: GlassSpacing.sm),
              Text('卡片标题 17 / w600', style: GlassTypography.cardTitle),
              SizedBox(height: GlassSpacing.sm),
              Text('正文 14 / w400', style: GlassTypography.body),
              SizedBox(height: GlassSpacing.sm),
              Text('说明 12 / w400', style: GlassTypography.captionMuted),
            ],
          ),
        ),
        GlassSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('圆角', style: GlassTypography.cardTitle),
              SizedBox(height: GlassSpacing.lg),
              Row(
                children: [
                  _RadiusSample(radius: GlassRadii.sm, label: '12'),
                  SizedBox(width: GlassSpacing.md),
                  _RadiusSample(radius: GlassRadii.md, label: '20'),
                  SizedBox(width: GlassSpacing.md),
                  _RadiusSample(radius: GlassRadii.lg, label: '32'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(GlassRadii.sm),
            border: Border.all(color: GlassColors.glassBorder),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: GlassTypography.captionMuted),
      ],
    );
  }
}

class _RadiusSample extends StatelessWidget {
  const _RadiusSample({required this.radius, required this.label});

  final double radius;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 48,
          decoration: BoxDecoration(
            color: GlassColors.glassFill,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: GlassColors.glassBorder),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: GlassTypography.captionMuted),
      ],
    );
  }
}

/// 用 glass_ui_kit 组件复刻的联系人详情面板。
class _DetailReplicaView extends StatelessWidget {
  const _DetailReplicaView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageHeader(
          eyebrow: 'COMPONENT REPLICA',
          title: '详情复刻',
          trailing: Text('全部由 kit 组件搭建',
              style: GlassTypography.captionMuted),
        ),
        const SizedBox(height: GlassSpacing.xxl),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xE6F1F5FF), Color(0xF5E9EFFB)],
            ),
            borderRadius: BorderRadius.circular(GlassRadii.lg),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('联系人详情', style: GlassTypography.caption),
                  const Spacer(),
                  GlassCloseButton(onTap: () {}),
                ],
              ),
              const SizedBox(height: GlassSpacing.lg),
              Row(
                children: [
                  const GlassAvatar(
                      label: '李', color: GlassColors.accent, radius: 32),
                  const SizedBox(width: GlassSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('李梦琪', style: GlassTypography.title),
                        const SizedBox(height: 5),
                        Text('设计部 · 产品设计师',
                            style: GlassTypography.caption),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: GlassSpacing.xxl),
              GlassSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('手机号码', style: GlassTypography.caption),
                    const SizedBox(height: 6),
                    Text('138 0013 8000', style: GlassTypography.value),
                    const SizedBox(height: GlassSpacing.lg),
                    const Text('电子邮箱', style: GlassTypography.caption),
                    const SizedBox(height: 6),
                    Text('li.mengqi@example.com', style: GlassTypography.body),
                  ],
                ),
              ),
              const SizedBox(height: GlassSpacing.xl),
              Row(
                children: [
                  Expanded(
                    child: GlassActionButton(
                      label: '拨打电话',
                      icon: Icons.phone_outlined,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: GlassSpacing.md),
                  Expanded(
                    child: GlassActionButton(
                      label: '发送消息',
                      icon: Icons.chat_bubble_outline,
                      onTap: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: GlassSpacing.md),
              GlassActionButton(
                label: '收藏联系人',
                icon: Icons.star_border,
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChatBubbleDemo extends StatelessWidget {
  const _ChatBubbleDemo();

  @override
  Widget build(BuildContext context) {
    final primary = GlassTokens.of(context).primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassChatBubble(
          message: '你好，聊天气泡也封装好了。',
          sender: '李梦琪',
          avatar: const GlassAvatar(
            label: '李',
            color: GlassColors.accent,
            radius: 16,
          ),
          time: '09:41',
        ),
        const SizedBox(height: GlassSpacing.lg),
        GlassChatBubble(
          message: '主题色切换、左右布局、尾巴和时间状态都支持。',
          side: GlassChatBubbleSide.outgoing,
          avatar: GlassAvatar(label: '我', color: primary, radius: 16),
          time: '09:42',
          status: Icon(
            Icons.done_all,
            size: 13,
            color: primary,
          ),
        ),
        const SizedBox(height: GlassSpacing.lg),
        GlassChatBubble(
          message: '那我看看效果。',
          avatar: const GlassAvatar(
            label: '李',
            color: GlassColors.accent,
            radius: 16,
          ),
          time: '09:43',
        ),
      ],
    );
  }
}

class _MoreComponentsDemo extends StatefulWidget {
  const _MoreComponentsDemo();

  @override
  State<_MoreComponentsDemo> createState() => _MoreComponentsDemoState();
}

class _MoreComponentsDemoState extends State<_MoreComponentsDemo> {
  int _segment = 0;
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassSegmentedTabs(
          items: const [
            GlassSegmentItem(label: '日'),
            GlassSegmentItem(label: '周'),
            GlassSegmentItem(label: '月'),
          ],
          selectedIndex: _segment,
          onChanged: (index) => setState(() => _segment = index),
        ),
        const SizedBox(height: GlassSpacing.lg),
        GlassInputField(
          controller: _controller,
          placeholder: '请输入内容',
        ),
        const SizedBox(height: GlassSpacing.md),
        GlassSurfaceCard(
          padding: EdgeInsets.zero,
          child: GlassListRow(
            title: '账号同步',
            subtitle: '上次同步：今天 09:30',
            leading: const Icon(Icons.cloud_done_outlined,
                color: GlassColors.accent),
            trailing: const Icon(Icons.chevron_right,
                size: 15, color: GlassColors.chevron),
            onTap: () {},
          ),
        ),
        const SizedBox(height: GlassSpacing.md),
        const Row(
          children: [
            GlassTagChip(label: '设计', selected: true),
            SizedBox(width: GlassSpacing.sm),
            GlassTagChip(label: '开发'),
          ],
        ),
        const SizedBox(height: GlassSpacing.md),
        const Row(
          children: [
            GlassCountBadge(
              count: 3,
              child: Icon(Icons.notifications_none, size: 28),
            ),
            SizedBox(width: GlassSpacing.xl),
            GlassCountBadge.dot(
              child: Icon(Icons.mail_outline, size: 28),
            ),
          ],
        ),
        const SizedBox(height: GlassSpacing.md),
        const GlassSeparator(),
        const SizedBox(height: GlassSpacing.md),
        const GlassSkeleton(height: 14),
        const SizedBox(height: GlassSpacing.md),
        const GlassSkeleton(width: 180, height: 14),
        const SizedBox(height: GlassSpacing.lg),
        Row(
          children: [
            Expanded(
              child: GlassActionButton(
                label: '显示提示',
                icon: Icons.notifications_none,
                onTap: () => showGlassToast(
                  context,
                  message: '这是 kit 的玻璃提示条',
                ),
              ),
            ),
            const SizedBox(width: GlassSpacing.md),
            Expanded(
              child: GlassActionButton(
                label: '确认弹窗',
                icon: Icons.help_outline,
                onTap: () => showGlassConfirmDialog<bool>(
                  context: context,
                  title: '确认操作',
                  message: '这是 kit 的玻璃确认弹窗',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SliderProgressDemo extends StatefulWidget {
  const _SliderProgressDemo();

  @override
  State<_SliderProgressDemo> createState() => _SliderProgressDemoState();
}

class _SliderProgressDemoState extends State<_SliderProgressDemo> {
  double _value = 0.35;
  bool _switchOn = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassValueSlider(
          value: _value,
          onChanged: (value) => setState(() => _value = value),
        ),
        const SizedBox(height: GlassSpacing.lg),
        GlassProgressBar(value: _value),
        const SizedBox(height: GlassSpacing.sm),
        Text(
          '当前值 ${(_value * 100).round()}%',
          style: GlassTypography.captionMuted,
        ),
        const SizedBox(height: GlassSpacing.lg),
        Row(
          children: [
            Text(
              '开启动效',
              style: GlassTypography.caption,
            ),
            const Spacer(),
            GlassValueSwitch(
              value: _switchOn,
              semanticLabel: '开启动效',
              onChanged: (value) => setState(() => _switchOn = value),
            ),
          ],
        ),
      ],
    );
  }
}
