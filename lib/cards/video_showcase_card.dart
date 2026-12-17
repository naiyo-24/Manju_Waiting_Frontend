import 'dart:ui_web' as ui_web;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:web/web.dart' as web;
import '../core/theme/colors.dart';

/// Right-side card that auto-plays and loops a clinic video.
/// Uses a native HTML5 <video> element on Web for reliable TV browser playback.
class VideoShowcaseCard extends StatefulWidget {
  final String? videoUrl;
  final String? assetPath;

  const VideoShowcaseCard({
    super.key,
    this.videoUrl,
    this.assetPath,
  });

  @override
  State<VideoShowcaseCard> createState() => _VideoShowcaseCardState();
}

class _VideoShowcaseCardState extends State<VideoShowcaseCard> {
  VideoPlayerController? _controller;
  bool _hasError = false;
  late final String _webViewType;

  @override
  void initState() {
    super.initState();
    _webViewType = 'clinic-video-${identityHashCode(this)}';
    if (kIsWeb) {
      _registerWebVideo();
    } else {
      _initVideo();
    }
  }

  void _registerWebVideo() {
    final asset = widget.assetPath?.trim();
    final url = widget.videoUrl?.trim();
    final src = (asset != null && asset.isNotEmpty)
        ? 'assets/$asset'
        : (url ?? '');

    ui_web.platformViewRegistry.registerViewFactory(_webViewType, (int viewId) {
      final video = web.HTMLVideoElement()
        ..src = src
        ..autoplay = true
        ..loop = true
        ..muted = true
        ..playsInline = true
        ..controls = false
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.objectFit = 'cover'
        ..style.border = 'none';
      video.play();
      return video;
    });
  }

  @override
  void didUpdateWidget(covariant VideoShowcaseCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!kIsWeb &&
        (oldWidget.videoUrl != widget.videoUrl ||
            oldWidget.assetPath != widget.assetPath)) {
      _disposeController();
      _initVideo();
    }
  }

  Future<void> _initVideo() async {
    final asset = widget.assetPath?.trim();
    final url = widget.videoUrl?.trim();
    if ((asset == null || asset.isEmpty) && (url == null || url.isEmpty)) {
      return;
    }

    setState(() => _hasError = false);
    final controller = (asset != null && asset.isNotEmpty)
        ? VideoPlayerController.asset(asset)
        : VideoPlayerController.networkUrl(Uri.parse(url!));
    _controller = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      await controller.play();
      if (mounted) setState(() {});
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  void _disposeController() {
    _controller?.dispose();
    _controller = null;
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryGreen.withValues(alpha: 0.25),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: kIsWeb
          ? HtmlElementView(viewType: _webViewType)
          : _buildNativePlayer(),
    );
  }

  Widget _buildNativePlayer() {
    final controller = _controller;
    final isReady =
        controller != null && controller.value.isInitialized && !_hasError;

    if (!isReady) {
      return _buildPlaceholder();
    }

    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: controller.value.size.width,
          height: controller.value.size.height,
          child: VideoPlayer(controller),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/doctor_bg.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/manju_logo.png',
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 16),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppColors.primaryGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
