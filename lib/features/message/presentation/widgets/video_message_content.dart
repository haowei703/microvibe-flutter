import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:remixicon/remixicon.dart';

class VideoMessageContent extends StatefulWidget {
  final String videoUrl;
  final String? title;
  final double width;
  final double height;

  const VideoMessageContent({
    super.key,
    required this.videoUrl,
    this.title,
    this.width = 220,
    this.height = 320,
  });

  @override
  State<VideoMessageContent> createState() => _VideoMessageContentState();
}

class _VideoMessageContentState extends State<VideoMessageContent> {
  late final Player _player;
  late final VideoController _controller;
  bool _isPlaying = false;
  bool _showControls = true;
  Timer? _hideControlsTimer;

  @override
  void initState() {
    super.initState();
    _player = Player();
    _controller = VideoController(_player);

    _player.stream.playing.listen((playing) {
      if (mounted) {
        setState(() => _isPlaying = playing);
        if (playing) {
          _startHideControlsTimer();
        } else {
          _cancelHideControlsTimer();
          setState(() => _showControls = true);
        }
      }
    });

    _player.open(Media(widget.videoUrl), play: false);
  }

  @override
  void dispose() {
    _cancelHideControlsTimer();
    _player.dispose();
    super.dispose();
  }

  void _startHideControlsTimer() {
    _cancelHideControlsTimer();
    setState(() => _showControls = true);
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  void _cancelHideControlsTimer() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = null;
  }

  void _togglePlay() {
    _player.playOrPause();
    if (_isPlaying) {
      _startHideControlsTimer();
    }
  }

  void _onTapVideo() {
    if (_isPlaying) {
      _startHideControlsTimer();
    }
    _togglePlay();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Colors.black,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _onTapVideo,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: widget.width.w,
                  height: widget.height.h,
                  child: Video(
                    controller: _controller,
                    fit: BoxFit.cover,
                    controls: NoVideoControls,
                  ),
                ),
                // 播放/暂停按钮（播放时 3 秒后自动隐藏）
                AnimatedOpacity(
                  opacity: _showControls ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    width: 54.w,
                    height: 54.w,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isPlaying ? Remix.pause_fill : Remix.play_fill,
                      color: Colors.white,
                      size: 32.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (widget.title != null && widget.title!.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Row(
                children: [
                  Icon(Remix.video_line, size: 16.sp, color: Colors.grey),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      widget.title!,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
