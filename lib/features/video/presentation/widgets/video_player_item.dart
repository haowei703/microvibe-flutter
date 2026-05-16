import 'dart:async';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/utils/platform_utils.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/features/video/presentation/widgets/video_action_sidebar.dart';
import 'package:microvibe/features/comment/presentation/widgets/comment_bottom_sheet.dart';
import 'package:microvibe/features/comment/presentation/widgets/comment_side_panel.dart';
import 'package:microvibe/features/message/presentation/widgets/forward_video_sheet.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/core/utils/responsive_utils.dart';
import 'package:window_manager/window_manager.dart'
    if (dart.library.html) 'package:microvibe/core/stubs/window_manager_stub.dart';
import 'package:flutter/foundation.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/video/presentation/controllers/video_playback_manager.dart';
import 'package:microvibe/features/video/domain/usecases/update_video_history.dart';
import 'package:microvibe/features/video/domain/usecases/record_play_usecase.dart';
import 'package:microvibe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VideoPlayerItem extends StatefulWidget {
  final VideoEntity videoData;
  final bool isActive;
  final VoidCallback? onLike;
  final VoidCallback? onFollow;
  final VoidCallback? onFavorite;

  const VideoPlayerItem({
    super.key,
    required this.videoData,
    this.isActive = false,
    this.onLike,
    this.onFollow,
    this.onFavorite,
  });

  @override
  State<VideoPlayerItem> createState() => _VideoPlayerItemState();
}

class _VideoPlayerItemState extends State<VideoPlayerItem> {
  late final Player _player;
  late final VideoController _controller;

  bool _isPlaying = false;
  bool _showControls = false;
  bool _isSeeking = false;
  Timer? _hideControlsTimer;
  Timer? _historyTimer;

  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  late final StreamSubscription<bool> _playingSub;
  late final StreamSubscription<Duration> _positionSub;
  late final StreamSubscription<Duration> _durationSub;
  late final StreamSubscription<double> _rateSub;
  late final StreamSubscription<double> _volumeSub;
  late final StreamSubscription<bool> _completedSub;

  bool _isCommentPanelOpen = false;
  double _playbackRate = 1.0;
  double _volume = 100.0;
  bool _isMuted = false;
  bool _isFullScreen = false;
  double _lastVolume = 100.0;
  bool _showVolumeSlider = false;
  bool _isHistoryReportingFinished = false;
  late final AuthBloc _authBloc;

  @override
  void initState() {
    super.initState();
    _player = Player();
    _controller = VideoController(_player);
    _authBloc = context.read<AuthBloc>();

    _playingSub = _player.stream.playing.listen((playing) {
      if (mounted) setState(() => _isPlaying = playing);
    });
    _positionSub = _player.stream.position.listen((position) {
      if (mounted) setState(() => _position = position);
    });
    _durationSub = _player.stream.duration.listen((duration) {
      if (mounted) setState(() => _duration = duration);
    });
    _rateSub = _player.stream.rate.listen((rate) {
      if (mounted) setState(() => _playbackRate = rate);
    });
    _volumeSub = _player.stream.volume.listen((volume) {
      if (mounted) setState(() => _volume = volume);
    });
    _completedSub = _player.stream.completed.listen((completed) {
      if (completed) _recordPlay();
    });

    if (widget.videoData.videoUrl.isNotEmpty) {
      _player.open(Media(widget.videoData.videoUrl), play: false);
      _player.setPlaylistMode(PlaylistMode.loop);
      if (widget.isActive) {
        getIt<VideoPlaybackManager>().requestPlay(_player);
        _startHistoryReporting();
        _recordPlay();
      }
    }
  }

  @override
  void didUpdateWidget(VideoPlayerItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive) {
      if (widget.isActive) {
        getIt<VideoPlaybackManager>().requestPlay(_player);
        _startHistoryReporting();
        _recordPlay();
      } else {
        getIt<VideoPlaybackManager>().pause(_player);
        _stopHistoryReporting();
      }
    }
    if (widget.videoData.videoUrl != oldWidget.videoData.videoUrl) {
      _player.open(Media(widget.videoData.videoUrl), play: false);
      if (widget.isActive) {
        getIt<VideoPlaybackManager>().requestPlay(_player);
      }
    }
  }

  @override
  void dispose() {
    _hideControlsTimer?.cancel();
    _positionSub.cancel();
    _durationSub.cancel();
    _playingSub.cancel();
    _rateSub.cancel();
    _volumeSub.cancel();
    _completedSub.cancel();
    _stopHistoryReporting(sendFinal: true);
    getIt<VideoPlaybackManager>().onPlayerDisposed(_player);
    _player.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    _player.playOrPause();
    _showControlsTemporarily();
  }

  void _showControlsTemporarily() {
    setState(() => _showControls = true);
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showControls = false);
    });
  }

  Future<void> _recordPlay() async {
    // Check if playing own video
    final authState = _authBloc.state;
    final currentUserId = authState.maybeWhen(
      authenticated: (user) => user.id,
      orElse: () => null,
    );
    if (currentUserId == widget.videoData.userId) return;

    await getIt<RecordPlayUseCase>()
        .call(RecordPlayParams(videoId: widget.videoData.id))
        .run();
  }

  void _startHistoryReporting() {
    if (_isHistoryReportingFinished) return;
    _historyTimer?.cancel();
    _historyTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_isPlaying && !_isHistoryReportingFinished) {
        _reportHistory();
      }
    });
  }

  void _stopHistoryReporting({bool sendFinal = false}) {
    if (sendFinal) {
      _reportHistory();
    }
    _historyTimer?.cancel();
    _historyTimer = null;
  }

  Future<void> _reportHistory() async {
    if (_duration == Duration.zero || _isHistoryReportingFinished) return;

    // Check authentication status
    final authState = _authBloc.state;
    final bool isAuthenticated = authState.map(
      initial: (_) => false,
      loading: (_) => false,
      authenticated: (_) => true,
      unauthenticated: (_) => false,
    );

    if (!isAuthenticated) return;

    // Check if playing own video
    final currentUserId = authState.maybeWhen(
      authenticated: (user) => user.id,
      orElse: () => null,
    );
    if (currentUserId == widget.videoData.userId) return;

    final manualFinished =
        (_position.inMilliseconds / _duration.inMilliseconds) >= 0.9;

    final result = await getIt<UpdateVideoHistory>()
        .call(
          UpdateVideoHistoryParams(
            videoId: widget.videoData.id,
            position: _position.inSeconds,
            duration: _duration.inSeconds,
            finished: manualFinished,
          ),
        )
        .run();

    result.fold(
      (failure) => null, // Ignore error for background reporting
      (isActuallyFinished) {
        if (isActuallyFinished && mounted) {
          setState(() {
            _isHistoryReportingFinished = true;
            _stopHistoryReporting();
          });
        }
      },
    );
  }

  void _onSeekStart() => setState(() => _isSeeking = true);
  void _onSeekEnd() => setState(() => _isSeeking = false);

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String _buildTagsText() {
    final raw = widget.videoData.tags;
    if (raw.isEmpty) {
      return '';
    }
    return raw
        .split(',')
        .where((t) => t.trim().isNotEmpty)
        .map((t) => '#${t.trim()}')
        .join('  ');
  }

  void _onToggleCommentPanel() {
    setState(() {
      _isCommentPanelOpen = !_isCommentPanelOpen;
    });
  }

  void _setRate(double rate) {
    _player.setRate(rate);
    setState(() => _playbackRate = rate);
  }

  void _setVolume(double volume) {
    _player.setVolume(volume);
    setState(() {
      _volume = volume;
      if (volume > 0) {
        _isMuted = false;
        _lastVolume = volume;
      } else {
        _isMuted = true;
      }
    });
  }

  void _toggleMute() {
    setState(() {
      if (_isMuted) {
        _setVolume(_lastVolume > 0 ? _lastVolume : 100.0);
      } else {
        _lastVolume = _volume;
        _setVolume(0);
      }
    });
  }

  Future<void> _toggleFullScreen() async {
    if (kIsWeb) return; // Web fullscreen needs different logic, skip for now
    final isFull = await windowManager.isFullScreen();
    await windowManager.setFullScreen(!isFull);
    if (mounted) setState(() => _isFullScreen = !isFull);
  }

  @override
  Widget build(BuildContext context) {
    if (!PlatformUtils.isMobile) {
      return _buildDesktopLayout(context);
    }
    return _buildMobileLayout(context);
  }

  Widget _buildMobileLayout(BuildContext context) {
    final hasVideo = widget.videoData.videoUrl.isNotEmpty;
    final tagsText = _buildTagsText();

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _togglePlayPause,
      child: Stack(
        children: [
          // ── Video / Cover ──────────────────────────────────────────────────
          Positioned.fill(
            child: Container(
              color: Colors.black,
              child: hasVideo
                  ? Video(
                      controller: _controller,
                      fit: BoxFit.contain,
                      fill: Colors.black,
                      controls: NoVideoControls,
                    )
                  : ImageUtils.networkImage(
                      widget.videoData.coverUrl,
                      fit: BoxFit.cover,
                    ),
            ),
          ),

          // ── Gradient overlay ───────────────────────────────────────────────
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      Color(0x88000000),
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // ── Play/Pause icon (shown briefly on tap) ─────────────────────────
          if (_showControls && !_isSeeking)
            Center(
              child: AnimatedOpacity(
                opacity: _showControls ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  width: 64.rW,
                  height: 64.rW,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 36.rSp,
                  ),
                ),
              ),
            ),

          // ── Right sidebar (hidden while seeking) ──────────────────────────
          if (!_isSeeking)
            Positioned(
              right: 12.rW,
              bottom: 16.rH,
              child: VideoActionSidebar(
                userAvatar: widget.videoData.user?.avatar ?? '',
                isFollowed: widget.videoData.isFollowing,
                likeCount: widget.videoData.likeCount,
                commentCount: widget.videoData.commentCount,
                favoriteCount: widget.videoData.favoriteCount,
                shareCount: widget.videoData.shareCount,
                isFavorited: widget.videoData.isFavorited,
                isLiked: widget.videoData.isLiked,
                onLikeTap: () => widget.onLike?.call(),
                onCommentTap: () {
                  CommentBottomSheet.show(
                    context,
                    widget.videoData.id,
                    widget.videoData.commentCount,
                  );
                },
                onFavoriteTap: () => widget.onFavorite?.call(),
                onShareTap: () =>
                    ForwardVideoSheet.show(context, widget.videoData),
                onFollowTap: () => widget.onFollow?.call(),
                onAvatarTap: () {
                  context.pushNamed(
                    RoutePaths.userProfile.name,
                    pathParameters: {'userId': '${widget.videoData.userId}'},
                  );
                },
              ),
            ),

          // ── Bottom info (hidden while seeking) ────────────────────────────
          if (!_isSeeking)
            Positioned(
              left: 16.rW,
              right: 80.rW,
              bottom: 16.rH,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '@${widget.videoData.user?.nickname ?? 'Unknown'}',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4.rH),
                  Text(
                    widget.videoData.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  if (tagsText.isNotEmpty) ...[
                    SizedBox(height: 4.rH),
                    Text(
                      tagsText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
            ),

          // ── Progress bar ───────────────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _ProgressBar(
              position: _position,
              duration: _duration,
              isSeeking: _isSeeking,
              onSeekStart: _onSeekStart,
              onSeekEnd: _onSeekEnd,
              onSeek: (d) => _player.seek(d),
              formatDuration: _formatDuration,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            color: Colors.black,
            child: Stack(
              children: [
                // Centered Video
                Center(
                  child: widget.videoData.videoUrl.isNotEmpty
                      ? Video(
                          controller: _controller,
                          fit: BoxFit.contain,
                          fill: Colors.black,
                          controls: NoVideoControls,
                        )
                      : ImageUtils.networkImage(
                          widget.videoData.coverUrl,
                          fit: BoxFit.contain,
                        ),
                ),

                // Bottom Control Bar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 60,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black87],
                      ),
                    ),
                    child: Column(
                      children: [
                        // Desktop Progress Bar
                        SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 2,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 6,
                            ),
                            overlayShape: SliderComponentShape.noOverlay,
                            activeTrackColor: AppColors.lightSecondary,
                            inactiveTrackColor: Colors.white30,
                            thumbColor: Colors.white,
                          ),
                          child: Slider(
                            value: _duration.inMilliseconds == 0
                                ? 0.0
                                : (_position.inMilliseconds /
                                          _duration.inMilliseconds)
                                      .clamp(0.0, 1.0),
                            onChanged: (v) {
                              final pos = Duration(
                                milliseconds: (v * _duration.inMilliseconds)
                                    .round(),
                              );
                              _player.seek(pos);
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  _isPlaying ? Icons.pause : Icons.play_arrow,
                                  color: Colors.white,
                                ),
                                onPressed: _togglePlayPause,
                              ),
                              Text(
                                '${_formatDuration(_position)} / ${_formatDuration(_duration)}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                              const Spacer(),

                              // Volume Control
                              MouseRegion(
                                onEnter: (_) =>
                                    setState(() => _showVolumeSlider = true),
                                onExit: (_) =>
                                    setState(() => _showVolumeSlider = false),
                                child: Row(
                                  children: [
                                    if (_showVolumeSlider)
                                      SizedBox(
                                        width: 100,
                                        child: SliderTheme(
                                          data: SliderThemeData(
                                            trackHeight: 2,
                                            thumbShape:
                                                const RoundSliderThumbShape(
                                                  enabledThumbRadius: 4,
                                                ),
                                            overlayShape:
                                                SliderComponentShape.noOverlay,
                                            activeTrackColor: Colors.white,
                                            inactiveTrackColor: Colors.white24,
                                            thumbColor: Colors.white,
                                          ),
                                          child: Slider(
                                            value: _volume,
                                            min: 0,
                                            max: 100,
                                            onChanged: (v) => _setVolume(v),
                                          ),
                                        ),
                                      ),
                                    IconButton(
                                      icon: Icon(
                                        _isMuted || _volume == 0
                                            ? Icons.volume_off
                                            : _volume < 30
                                            ? Icons.volume_down
                                            : Icons.volume_up,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      onPressed: _toggleMute,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              // Playback Speed
                              Theme(
                                data: Theme.of(context).copyWith(
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  splashColor: Colors.transparent,
                                ),
                                child: PopupMenuButton<double>(
                                  initialValue: _playbackRate,
                                  tooltip: '倍速播放',
                                  onSelected: _setRate,
                                  offset: const Offset(0, -220),
                                  color: Colors.black.withValues(alpha: 0.9),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    child: Text(
                                      _playbackRate == 1.0
                                          ? '倍速'
                                          : '${_playbackRate}x',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                  itemBuilder: (context) => [
                                    _buildRateItem(2.0),
                                    _buildRateItem(1.5),
                                    _buildRateItem(1.25),
                                    _buildRateItem(1.0),
                                    _buildRateItem(0.75),
                                    _buildRateItem(0.5),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              // Fullscreen Toggle
                              IconButton(
                                icon: Icon(
                                  _isFullScreen
                                      ? Icons.fullscreen_exit
                                      : Icons.fullscreen,
                                  color: Colors.white,
                                ),
                                onPressed: _toggleFullScreen,
                              ),
                              const SizedBox(width: 8),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Interaction Sidebar
                Positioned(
                  right: 20,
                  bottom: 100,
                  child: VideoActionSidebar(
                    userAvatar: widget.videoData.user?.avatar ?? '',
                    isFollowed: widget.videoData.isFollowing,
                    likeCount: widget.videoData.likeCount,
                    commentCount: widget.videoData.commentCount,
                    favoriteCount: widget.videoData.favoriteCount,
                    shareCount: widget.videoData.shareCount,
                    isFavorited: widget.videoData.isFavorited,
                    isLiked: widget.videoData.isLiked,
                    onLikeTap: () => widget.onLike?.call(),
                    onCommentTap: _onToggleCommentPanel,
                    onFavoriteTap: () => widget.onFavorite?.call(),
                    onShareTap: () =>
                        ForwardVideoSheet.show(context, widget.videoData),
                    onFollowTap: () => widget.onFollow?.call(),
                    onAvatarTap: () {
                      context.pushNamed(
                        RoutePaths.userProfile.name,
                        pathParameters: {
                          'userId': '${widget.videoData.userId}',
                        },
                      );
                    },
                  ),
                ),

                // Info Overlay
                Positioned(
                  left: 20,
                  bottom: 80,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '@${widget.videoData.user?.nickname ?? 'Unknown'}',
                        style: AppTextStyles.titleMedium.copyWith(
                          fontSize: 18,
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.videoData.title,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontSize: 14,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Side Panel with transition
        ClipRect(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: _isCommentPanelOpen ? 450 : 0,
            child: OverflowBox(
              minWidth: 450,
              maxWidth: 450,
              alignment: Alignment.centerLeft,
              child: CommentSidePanel(
                videoId: widget.videoData.id,
                commentCount: widget.videoData.commentCount,
                onClose: _onToggleCommentPanel,
              ),
            ),
          ),
        ),
      ],
    );
  }

  PopupMenuItem<double> _buildRateItem(double rate) {
    final isSelected = _playbackRate == rate;
    return PopupMenuItem<double>(
      value: rate,
      height: 32,
      child: Center(
        child: Text(
          '${rate}x',
          style: TextStyle(
            color: isSelected ? AppColors.lightSecondary : Colors.white,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final Duration position;
  final Duration duration;
  final bool isSeeking;
  final ValueChanged<Duration> onSeek;
  final VoidCallback onSeekStart;
  final VoidCallback onSeekEnd;
  final String Function(Duration) formatDuration;

  const _ProgressBar({
    required this.position,
    required this.duration,
    required this.isSeeking,
    required this.onSeek,
    required this.onSeekStart,
    required this.onSeekEnd,
    required this.formatDuration,
  });

  @override
  Widget build(BuildContext context) {
    final total = duration.inMilliseconds;
    final current = position.inMilliseconds.clamp(0, total == 0 ? 1 : total);
    final progress = total == 0 ? 0.0 : current / total;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (isSeeking)
          Padding(
            padding: EdgeInsets.only(bottom: 6.rH),
            child: Text(
              '${formatDuration(position)}  /  ${formatDuration(duration)}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.rSp,
                fontWeight: FontWeight.w600,
                shadows: const [Shadow(color: Colors.black54, blurRadius: 8)],
              ),
            ),
          ),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: isSeeking ? 2.rH : 1.5.rH,
            thumbShape: RoundSliderThumbShape(
              enabledThumbRadius: isSeeking ? 5.rR : 1.5.rR,
            ),
            overlayShape: SliderComponentShape.noOverlay,
            activeTrackColor: const Color(0xFFFF0050),
            inactiveTrackColor: Colors.white30,
            thumbColor: Colors.white,
          ),
          child: Slider(
            value: progress.toDouble(),
            onChangeStart: (_) => onSeekStart(),
            onChangeEnd: (_) => onSeekEnd(),
            onChanged: (v) {
              if (total == 0) return;
              onSeek(Duration(milliseconds: (v * total).round()));
            },
          ),
        ),
      ],
    );
  }
}
