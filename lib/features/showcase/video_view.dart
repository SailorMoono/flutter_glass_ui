import 'package:flutter/material.dart';
import 'package:glass_ui_kit/glass_ui_kit.dart';
import 'package:video_player/video_player.dart';

/// 用 glass_ui_kit 组件搭的视频播放页。
class VideoView extends StatefulWidget {
  const VideoView({super.key});

  @override
  State<VideoView> createState() => _VideoViewState();
}

class _VideoViewState extends State<VideoView> {
  static const _videoAsset = 'assets/videos/flower.mp4';

  late final VideoPlayerController _controller;
  bool _initialized = false;
  bool _showControls = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(_videoAsset);
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
    _controller.initialize().then((_) {
      if (!mounted) return;
      setState(() => _initialized = true);
    }).catchError((Object error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _format(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _togglePlay() {
    if (!_initialized) return;
    _controller.value.isPlaying ? _controller.pause() : _controller.play();
  }

  void _seekBy(int seconds) {
    if (!_initialized) return;
    final target = _controller.value.position + Duration(seconds: seconds);
    final duration = _controller.value.duration;
    if (target < Duration.zero) {
      _controller.seekTo(Duration.zero);
    } else if (target > duration) {
      _controller.seekTo(duration);
    } else {
      _controller.seekTo(target);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          eyebrow: 'VIDEO PLAYER',
          title: '视频播放',
          trailing: GlassCloseButton(
            icon: Icons.fullscreen_outlined,
            semanticLabel: '全屏',
            onTap: () {},
          ),
        ),
        const SizedBox(height: GlassSpacing.xxl),
        GestureDetector(
          onTap: () => setState(() => _showControls = !_showControls),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(GlassRadii.md),
            child: AspectRatio(
              aspectRatio: _initialized ? _controller.value.aspectRatio : 16 / 9,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF2B3A67), Color(0xFF121A33)],
                  ),
                ),
                child: _error != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(GlassSpacing.xl),
                          child: Text(
                            '视频加载失败：$_error',
                            style: GlassTypography.caption,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : _initialized
                        ? VideoPlayer(_controller)
                        : const Center(
                            child: CircularProgressIndicator(
                              color: GlassColors.accent,
                            ),
                          ),
              ),
            ),
          ),
        ),
        if (_showControls) ...[
          const SizedBox(height: GlassSpacing.md),
          GlassSurfaceCard(
            child: Column(
              children: [
                Row(
                  children: [
                    GlassCloseButton(
                      icon: _controller.value.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      semanticLabel:
                          _controller.value.isPlaying ? '暂停' : '播放',
                      size: 44,
                      onTap: _togglePlay,
                    ),
                    const SizedBox(width: GlassSpacing.md),
                    Expanded(
                      child: GlassValueSlider(
                        value: _initialized &&
                                _controller.value.duration.inMilliseconds > 0
                            ? (_controller.value.position.inMilliseconds /
                                    _controller.value.duration.inMilliseconds)
                                .clamp(0.0, 1.0)
                                .toDouble()
                            : 0,
                        onChanged: (value) {
                          if (!_initialized) return;
                          _controller.seekTo(
                            Duration(
                              milliseconds: (_controller
                                          .value.duration.inMilliseconds *
                                      value)
                                  .round(),
                            ),
                          );
                        },
                      ),
                    ),
                    Text(
                      '${_format(_controller.value.position)} / '
                      '${_format(_controller.value.duration)}',
                      style: GlassTypography.captionMuted,
                    ),
                  ],
                ),
                const SizedBox(height: GlassSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GlassCloseButton(
                      icon: Icons.replay_10,
                      semanticLabel: '后退 10 秒',
                      size: 44,
                      onTap: () => _seekBy(-10),
                    ),
                    GlassCloseButton(
                      icon: Icons.forward_10,
                      semanticLabel: '前进 10 秒',
                      size: 44,
                      onTap: () => _seekBy(10),
                    ),
                    GlassCloseButton(
                      icon: Icons.volume_up_outlined,
                      semanticLabel: '音量',
                      size: 44,
                      onTap: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: GlassSpacing.xl),
        GlassSurfaceCard(
          child: Row(
            children: [
              const GlassAvatar(
                label: 'G',
                color: GlassColors.accent,
                radius: 24,
              ),
              const SizedBox(width: GlassSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Glass UI Kit 演示视频', style: GlassTypography.cardTitle),
                    const SizedBox(height: 5),
                    Text('用 kit 组件搭建的播放器界面',
                        style: GlassTypography.caption),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: GlassSpacing.md),
        Row(
          children: [
            Expanded(
              child: GlassActionButton(
                label: '收藏',
                icon: Icons.star_border,
                onTap: () {},
              ),
            ),
            const SizedBox(width: GlassSpacing.md),
            Expanded(
              child: GlassActionButton(
                label: '分享',
                icon: Icons.share_outlined,
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}
