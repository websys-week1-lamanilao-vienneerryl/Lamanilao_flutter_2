import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'fallback_image.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.numOfLikes = 200,
    this.isRead = false,
    this.onTap,
    this.avatarAsset,
    this.avatarUrl,
  });

  final String name;
  final String post;
  final String description;
  final int numOfLikes;
  final bool isRead;
  final VoidCallback? onTap;
  final String? avatarAsset;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isRead ? Colors.white : fbLightPrimary.withValues(alpha: 0.12),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            children: [
              ClipOval(
                child: FallbackImage(
                  assetPath: avatarAsset,
                  imageUrl: avatarUrl,
                  width: 48.r,
                  height: 48.r,
                  placeholderIcon: Icons.person,
                  backgroundColor: fbPrimary,
                  iconColor: Colors.white,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14.sp,
                        ),
                        children: [
                          TextSpan(
                            text: name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(text: ' $description'),
                        ],
                      ),
                    ),
                    SizedBox(height: 4.h),
                    CustomText(
                      text: 'Post: $post · $numOfLikes likes',
                      fontSize: 12.sp,
                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
              if (!isRead) ...[
                SizedBox(width: 8.w),
                Icon(Icons.circle, color: fbPrimary, size: 10.sp),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
