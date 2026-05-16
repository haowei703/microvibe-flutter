import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:microvibe/app/theme/colors/app_colors.dart';
import 'package:microvibe/app/theme/text_styles/app_text_styles.dart';
import 'package:microvibe/shared/widgets/loaders/loading_indicator.dart';

class VideoCard extends StatelessWidget {
  final String coverUrl;
  final String title;
  final String userName;
  final int likeCount;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  const VideoCard({
    super.key,
    required this.coverUrl,
    required this.title,
    required this.userName,
    required this.likeCount,
    this.onTap,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 160.w,
        height: height ?? 240.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: Theme.of(context).cardColor,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Stack(
            children: [
              // Cover Image
              Positioned.fill(
                child: CachedNetworkImage(
                  imageUrl: coverUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const LoadingIndicator(),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.lightSurface,
                    child: const Icon(Icons.error_outline),
                  ),
                ),
              ),

              // Gradient Overlay
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.darkOverlay,
                  ),
                ),
              ),

              // Content
              Positioned(
                left: 12.w,
                right: 12.w,
                bottom: 12.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline,
                          size: 14.sp,
                          color: AppColors.white.withValues(alpha: 0.8),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            userName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Icon(
                          Icons.favorite,
                          size: 14.sp,
                          color: AppColors.lightSecondary,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          _formatCount(likeCount),
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}
