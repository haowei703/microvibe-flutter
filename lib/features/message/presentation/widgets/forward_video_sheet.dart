import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/core/di/injection.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/message/data/datasources/message_remote_datasource.dart';
import 'package:microvibe/features/message/domain/entities/conversation_entity.dart';
import 'package:microvibe/features/message/domain/usecases/get_conversations.dart';
import 'package:microvibe/features/message/presentation/widgets/user_search_dialog.dart';
import 'package:microvibe/features/video/domain/entities/video_entity.dart';
import 'package:microvibe/shared/widgets/cards/user_avatar.dart';
import 'package:remixicon/remixicon.dart';

class ForwardVideoSheet extends StatefulWidget {
  final VideoEntity video;

  const ForwardVideoSheet({super.key, required this.video});

  static Future<void> show(BuildContext context, VideoEntity video) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => ForwardVideoSheet(video: video),
    );
  }

  @override
  State<ForwardVideoSheet> createState() => _ForwardVideoSheetState();
}

class _ForwardVideoSheetState extends State<ForwardVideoSheet> {
  List<ConversationEntity> _conversations = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadConversations();
  }

  Future<void> _loadConversations() async {
    final result = await getIt<GetConversationsUseCase>().call().run();
    result.fold(
      (_) => setState(() => _loading = false),
      (list) => setState(() {
        _conversations = list;
        _loading = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            const Text(
              '分享给',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 16.h),
            if (_loading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (_conversations.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Text(
                    '暂无对话，点击"更多"搜索用户',
                    style: TextStyle(color: Colors.black45),
                  ),
                ),
              )
            else
              SizedBox(
                height: 80.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _conversations.length + 1,
                  separatorBuilder: (_, _) => SizedBox(width: 16.w),
                  itemBuilder: (context, index) {
                    if (index == _conversations.length) {
                      return _MoreButton(onTap: () => _showUserSearch(context));
                    }
                    return _UserItem(
                      conversation: _conversations[index],
                      onTap: () => _forwardTo(context, _conversations[index]),
                    );
                  },
                ),
              ),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }

  Future<void> _forwardTo(
    BuildContext context,
    ConversationEntity conversation,
  ) async {
    final ds = getIt<MessageRemoteDataSource>();
    final result = await ds
        .sendMessage(
          conversationId: conversation.id,
          content: '[分享视频]${widget.video.title}',
          type: 5,
          videoId: widget.video.id,
        )
        .run();

    result.fold(
      (_) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('发送失败')));
        }
      },
      (_) {
        if (context.mounted) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('已发送')));
        }
      },
    );
  }

  Future<void> _showUserSearch(BuildContext context) async {
    final user = await showDialog<UserEntity>(
      context: context,
      builder: (_) => const UserSearchDialog(),
    );
    if (user == null) return;

    final ds = getIt<MessageRemoteDataSource>();
    final convResult = await ds.createOrGetConversation(user.id).run();
    await convResult.fold(
      (failure) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message)));
        }
      },
      (conv) async {
        await _forwardTo(
          context,
          ConversationEntity(
            id: conv.id,
            userId: conv.userId,
            title: conv.nickname,
            subtitle: '',
            avatar: conv.avatar,
            unreadCount: 0,
            timeStr: '',
          ),
        );
      },
    );
  }
}

class _UserItem extends StatelessWidget {
  final ConversationEntity conversation;
  final VoidCallback onTap;

  const _UserItem({required this.conversation, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 56.w,
        child: Column(
          children: [
            UserAvatar(avatarUrl: conversation.avatar, size: 48),
            SizedBox(height: 6.h),
            Text(
              conversation.title,
              style: TextStyle(fontSize: 11.sp, color: Colors.black87),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _MoreButton extends StatelessWidget {
  final VoidCallback onTap;

  const _MoreButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 56.w,
        child: Column(
          children: [
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade300),
                color: Colors.grey.shade100,
              ),
              child: const Icon(
                Remix.add_fill,
                size: 24,
                color: Colors.black54,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              '更多',
              style: TextStyle(fontSize: 11.sp, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
