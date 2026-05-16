import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:extended_text_field/extended_text_field.dart';
import 'package:microvibe/core/constants/api_constants.dart';
import 'package:microvibe/core/utils/image_utils.dart';
import 'package:remixicon/remixicon.dart';
import 'package:image_picker/image_picker.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';
import 'package:microvibe/features/message/presentation/bloc/chat_bloc.dart';
import 'package:microvibe/features/message/presentation/widgets/video_message_content.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:audioplayers/audioplayers.dart';

import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';

class ChatPage extends StatelessWidget {
  final int conversationId;
  final String username;
  final ConversationEntity? conversation;

  const ChatPage({
    super.key,
    required this.conversationId,
    required this.username,
    this.conversation,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ChatBloc>(param1: conversation)
        ..add(
          ChatEvent.loadMessages(
            conversationId: conversationId,
            username: username,
          ),
        ),
      child: _ChatView(username: username, conversationId: conversationId),
    );
  }
}

class _ChatView extends StatefulWidget {
  final int conversationId;
  final String username;
  const _ChatView({required this.conversationId, required this.username});

  @override
  State<_ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<_ChatView> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendText(String text) {
    if (text.trim().isNotEmpty) {
      context.read<ChatBloc>().add(
        ChatEvent.sendMessage(content: text.trim(), type: ChatMessageType.text),
      );
      _scrollToBottom();
    }
  }

  void _onSend() {
    if (_textController.text.trim().isNotEmpty) {
      _sendText(_textController.text);
      _textController.clear();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        // 当 reverse: true 时，滚动到 0 位置就是底部（最新消息）
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showMediaPicker() {
    final chatBloc = context.read<ChatBloc>();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: chatBloc,
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Remix.image_line, color: Colors.blue),
                title: const Text('图片'),
                onTap: () async {
                  final nav = Navigator.of(context);
                  final ImagePicker picker = ImagePicker();
                  final XFile? image = await picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (image != null && mounted) {
                    chatBloc.add(
                      ChatEvent.sendMessage(
                        content: '[图片]',
                        type: ChatMessageType.image,
                        localFilePath: image.path,
                      ),
                    );
                  }
                  nav.pop();
                },
              ),
              ListTile(
                leading: const Icon(Remix.video_line, color: Colors.orange),
                title: const Text('视频'),
                onTap: () async {
                  final nav = Navigator.of(context);
                  final ImagePicker picker = ImagePicker();
                  final XFile? video = await picker.pickVideo(
                    source: ImageSource.gallery,
                  );
                  if (video != null && mounted) {
                    chatBloc.add(
                      ChatEvent.sendMessage(
                        content: '[视频]',
                        type: ChatMessageType.video,
                        localFilePath: video.path,
                      ),
                    );
                  }
                  nav.pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEmojiPicker() {
    final chatBloc = context.read<ChatBloc>();
    final emojis = [
      '😀',
      '😂',
      '🥰',
      '😍',
      '😊',
      '😎',
      '🤔',
      '😴',
      '🙄',
      '😱',
      '👍',
      '🔥',
      '❤️',
      '✨',
      '🎉',
    ];
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: chatBloc,
        child: Container(
          height: 250.h,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 6,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: emojis.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  _sendText(emojis[index]);
                  Navigator.pop(context);
                },
                child: Center(
                  child: Text(emojis[index], style: TextStyle(fontSize: 28.sp)),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : const Color(0xFFF5F5F5),
        elevation: 0,
        shape: isDark
            ? null
            : Border(
                bottom: BorderSide(
                  color: Colors.black.withValues(alpha: 0.05),
                  width: 0.5,
                ),
              ),
        title: Column(
          children: [
            Text(
              widget.username,
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '30分钟前在线',
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 10.sp,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Remix.more_2_fill, size: 22.sp),
            onPressed: () {},
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                if (state.status == ChatStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  reverse: true,
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message = state.messages[index];
                    return _MessageBubble(message: message);
                  },
                );
              },
            ),
          ),
          _ChatInputArea(
            controller: _textController,
            onSend: _onSend,
            onEmoji: _showEmojiPicker,
            onMedia: _showMediaPicker,
            onQuickAction: _sendText,
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessageEntity message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        mainAxisAlignment: message.isMine
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isMine)
            UserAvatar(avatarUrl: message.senderAvatar, size: 24.r),
          SizedBox(width: 8.w),
          // 上传进度指示器（显示在消息左侧）
          if (message.isMine && message.isUploading)
            Padding(
              padding: EdgeInsets.only(right: 8.w, top: 8.h),
              child: SizedBox(
                width: 28.w,
                height: 28.w,
                child: CircularProgressIndicator(
                  value: message.uploadProgress > 0
                      ? message.uploadProgress
                      : null,
                  strokeWidth: 2.5,
                  backgroundColor: Colors.grey.withValues(alpha: 0.2),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.secondary,
                  ),
                ),
              ),
            ),
          Flexible(
            child: Column(
              crossAxisAlignment: message.isMine
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                _BubbleContent(message: message),
                if (message.isMine && !message.isUploading)
                  Padding(
                    padding: EdgeInsets.only(top: 2.h, right: 4.w),
                    child: Text(
                      message.isRead ? '已读' : '未读',
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: 10.sp,
                        color: message.isRead ? Colors.grey : Colors.blue,
                      ),
                    ),
                  ),
                SizedBox(height: 4.h),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          if (message.isMine)
            UserAvatar(
              avatarUrl: null, // Should get from AuthBloc or pass down
              size: 24.r,
            ),
        ],
      ),
    );
  }
}

class _BubbleContent extends StatelessWidget {
  final ChatMessageEntity message;
  const _BubbleContent({required this.message});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    switch (message.type) {
      case ChatMessageType.text:
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: message.isMine
                ? const Color(0xFF3B82F6)
                : (isDark ? const Color(0xFF374151) : Colors.white),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
              bottomLeft: Radius.circular(message.isMine ? 16.r : 2.r),
              bottomRight: Radius.circular(message.isMine ? 2.r : 16.r),
            ),
            boxShadow: [
              if (!message.isMine)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
            ],
          ),
          child: Text(
            message.content,
            style: AppTextStyles.bodyMedium.copyWith(
              color: message.isMine
                  ? Colors.white
                  : (isDark ? Colors.white : Colors.black87),
              fontSize: 15.sp,
            ),
          ),
        );
      case ChatMessageType.video:
        final videoUrl = message.videoUrl ?? '';
        if (videoUrl.isEmpty) {
          return Container(
            width: 220.w,
            height: 280.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: const Center(
              child: Icon(Icons.videocam_off, size: 48, color: Colors.grey),
            ),
          );
        }
        return VideoMessageContent(
          videoUrl: ApiConstants.normalizeUrl(videoUrl),
          title: message.videoTitle,
        );
      case ChatMessageType.image:
        final imageUrl = message.imageUrl ?? '';
        // 判断是否为本地文件：非空且不以 http 开头且文件存在
        final isLocal =
            imageUrl.isNotEmpty &&
            !imageUrl.startsWith('http') &&
            File(imageUrl).existsSync();

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: isLocal
                ? Image.file(File(imageUrl), width: 200.w, fit: BoxFit.cover)
                : imageUrl.isNotEmpty
                ? ImageUtils.networkImage(
                    imageUrl,
                    width: 200.w,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 200.w,
                    height: 200.w,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(Icons.image, size: 48, color: Colors.grey),
                    ),
                  ),
          ),
        );
      case ChatMessageType.audio:
        return _VoiceMessageContent(message: message);
      case ChatMessageType.videoShare:
        return _VideoShareContent(message: message);
    }
  }
}

class _VoiceMessageContent extends StatefulWidget {
  final ChatMessageEntity message;
  const _VoiceMessageContent({required this.message});

  @override
  State<_VoiceMessageContent> createState() => _VoiceMessageContentState();
}

class _VoiceMessageContentState extends State<_VoiceMessageContent> {
  late AudioPlayer _player;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() => _isPlaying = state == PlayerState.playing);
      }
    });
    _player.onDurationChanged.listen((d) {
      if (mounted) setState(() => _duration = d);
    });
    _player.onPositionChanged.listen((p) {
      if (mounted) setState(() => _position = p);
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _togglePlay() async {
    if (_isPlaying) {
      await _player.pause();
    } else {
      final url = widget.message.audioUrl;
      if (url != null) {
        if (url.startsWith('http')) {
          await _player.play(UrlSource(url));
        } else {
          await _player.play(DeviceFileSource(url));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final message = widget.message;

    return GestureDetector(
      onTap: _togglePlay,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        width: 160.w,
        decoration: BoxDecoration(
          color: message.isMine
              ? const Color(0xFF3B82F6)
              : (isDark ? const Color(0xFF374151) : Colors.white),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            if (!message.isMine)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              _isPlaying ? Remix.stop_circle_line : Remix.play_circle_line,
              color: message.isMine ? Colors.white : Colors.blue,
              size: 22.sp,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: CustomPaint(
                size: Size(double.infinity, 20.h),
                painter: _VoiceWavePainter(
                  color: message.isMine ? Colors.white54 : Colors.grey.shade300,
                  progress: _duration.inMilliseconds > 0
                      ? _position.inMilliseconds / _duration.inMilliseconds
                      : 0.0,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Text(
              '${_duration.inSeconds > 0 ? _duration.inSeconds : (message.content.contains(' ') ? message.content.split(' ').last.replaceAll('"', '') : '0')}"',
              style: AppTextStyles.bodySmall.copyWith(
                color: message.isMine ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VoiceWavePainter extends CustomPainter {
  final Color color;
  final double progress;
  _VoiceWavePainter({required this.color, this.progress = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.w
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = color.withValues(alpha: 1.0)
      ..strokeWidth = 2.w
      ..strokeCap = StrokeCap.round;

    final double width = size.width;
    final double height = size.height;
    const int count = 8;
    final double spacing = width / (count + 1);

    for (int i = 0; i < count; i++) {
      final double h = (i % 2 == 0 ? 0.6 : 0.4) * height;
      final double x = spacing * (i + 1);
      final double currentProgress = i / count;

      canvas.drawLine(
        Offset(x, (height - h) / 2),
        Offset(x, (height + h) / 2),
        currentProgress < progress ? activePaint : paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _VoiceWavePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

class _ChatInputArea extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onEmoji;
  final VoidCallback onMedia;
  final Function(String) onQuickAction;

  const _ChatInputArea({
    required this.controller,
    required this.onSend,
    required this.onEmoji,
    required this.onMedia,
    required this.onQuickAction,
  });

  @override
  State<_ChatInputArea> createState() => _ChatInputAreaState();
}

class _ChatInputAreaState extends State<_ChatInputArea> {
  bool _showSendButton = false;
  late final AudioRecorder _audioRecorder;
  bool _isRecording = false;
  DateTime? _recordingStartTime;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
    _audioRecorder = AudioRecorder();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    _audioRecorder.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = widget.controller.text.trim().isNotEmpty;
    if (hasText != _showSendButton) {
      setState(() {
        _showSendButton = hasText;
      });
    }
  }

  Future<void> _startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        final dir = await getTemporaryDirectory();
        final path = p.join(
          dir.path,
          'audio_${DateTime.now().millisecondsSinceEpoch}.m4a',
        );

        const config = RecordConfig();
        await _audioRecorder.start(config, path: path);

        setState(() {
          _isRecording = true;
          _recordingStartTime = DateTime.now();
        });
      } else {
        // Handle permission denied
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('需要麦克风权限才能录音')));
        }
      }
    } catch (e) {
      debugPrint('Error starting recording: $e');
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      if (path != null && _recordingStartTime != null) {
        final duration = DateTime.now().difference(_recordingStartTime!);
        if (duration.inSeconds >= 1) {
          // Send voice message
          if (mounted) {
            context.read<ChatBloc>().add(
              ChatEvent.sendMessage(
                content: '[语音] ${duration.inSeconds}"',
                type: ChatMessageType.audio,
                localFilePath: path,
              ),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('录音时间太短')));
          }
        }
      }
    } catch (e) {
      debugPrint('Error stopping recording: $e');
    } finally {
      setState(() {
        _isRecording = false;
        _recordingStartTime = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Quick Actions
        Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            children: [
              _QuickActionButton(
                icon: '👋',
                label: '打招呼',
                onTap: () => widget.onQuickAction('👋 打招呼'),
              ),
              _QuickActionButton(
                icon: '❤️',
                label: '比心',
                onTap: () => widget.onQuickAction('❤️ 比心'),
              ),
              _QuickActionButton(
                icon: '👍',
                label: '赞',
                onTap: () => widget.onQuickAction('👍 赞'),
              ),
              _QuickActionButton(
                icon: '🐶',
                label: '狗头',
                onTap: () => widget.onQuickAction('🐶'),
              ),
              _QuickActionButton(
                icon: '😅',
                label: '捂脸',
                onTap: () => widget.onQuickAction('😅'),
              ),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF111827) : Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(
                  color: isDark
                      ? Colors.white12
                      : Colors.black.withValues(alpha: 0.05),
                  width: 0.5,
                ),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Remix.grid_fill,
                      size: 24.sp,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.zero,
                      decoration: const BoxDecoration(
                        color: Colors.transparent,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _isRecording
                                ? Container(
                                    height: 40.h,
                                    alignment: Alignment.center,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const RefreshProgressIndicator(
                                          strokeWidth: 2,
                                          backgroundColor: Colors.transparent,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                AppColors.secondary,
                                              ),
                                        ),
                                        SizedBox(width: 12.w),
                                        Text(
                                          '正在录音...',
                                          style: AppTextStyles.bodyMedium
                                              .copyWith(
                                                color: AppColors.secondary,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ],
                                    ),
                                  )
                                : ExtendedTextField(
                                    controller: widget.controller,
                                    maxLines: 4,
                                    minLines: 1,
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      fontSize: 15.sp,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: '发送消息',
                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade400,
                                        fontSize: 15.sp,
                                      ),
                                      border: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      isDense: true,
                                      filled: false,
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10.h,
                                      ),
                                    ),
                                    onSubmitted: (_) => widget.onSend(),
                                  ),
                          ),
                          GestureDetector(
                            onLongPressStart: (_) => _startRecording(),
                            onLongPressEnd: (_) => _stopRecording(),
                            child: IconButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('长按录音')),
                                );
                              },
                              icon: Icon(
                                Remix.voiceprint_fill,
                                size: 22.sp,
                                color: _isRecording
                                    ? AppColors.secondary
                                    : Colors.grey.shade400,
                              ),
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.all(4.w),
                            ),
                          ),
                          IconButton(
                            onPressed: widget.onEmoji,
                            icon: Icon(
                              Remix.emotion_line,
                              size: 22.sp,
                              color: Colors.grey.shade400,
                            ),
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.all(4.w),
                          ),
                          IconButton(
                            onPressed: widget.onMedia,
                            icon: Icon(
                              Remix.add_circle_line,
                              size: 22.sp,
                              color: Colors.grey.shade400,
                            ),
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.all(4.w),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_showSendButton)
                    Padding(
                      padding: EdgeInsets.only(right: 8.w, left: 4.w),
                      child: ElevatedButton(
                        onPressed: widget.onSend,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 8.h,
                          ),
                          minimumSize: Size.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                        ),
                        child: Text(
                          '发送',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  else
                    SizedBox(width: 8.w),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 8.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF374151) : Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(icon, style: TextStyle(fontSize: 16.sp)),
            SizedBox(width: 4.w),
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 12.sp,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoShareContent extends StatelessWidget {
  final ChatMessageEntity message;
  const _VideoShareContent({required this.message});

  @override
  Widget build(BuildContext context) {
    final coverUrl = message.videoCoverUrl ?? '';
    final videoId = message.videoId;

    return GestureDetector(
      onTap: () {
        if (videoId != null) {
          context.pushNamed(
            RoutePaths.videoDetail.name,
            extra: {'videoId': videoId},
          );
        }
      },
      child: Container(
        width: 220.w,
        height: 300.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (coverUrl.isNotEmpty)
              ImageUtils.networkImage(coverUrl, fit: BoxFit.cover)
            else
              Container(color: Colors.grey.shade300),
            Center(
              child: SizedBox(
                width: 48.w,
                height: 48.w,
                child: Icon(Remix.play_fill, size: 32.sp, color: Colors.white),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    UserAvatar(
                      avatarUrl: message.senderAvatar,
                      size: 26,
                      borderColor: Colors.white,
                      borderWidth: 1.5,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        message.senderNickname ?? '未知用户',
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
            ),
          ],
        ),
      ),
    );
  }
}
