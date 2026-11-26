import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.isRead = false,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final bool isRead;
  final VoidCallback? onTap;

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
              CircleAvatar(
                backgroundColor: fbPrimary,
                radius: 24.r,
                child: Icon(Icons.person, color: Colors.white, size: 25.sp),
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
                          fontFamily: 'Frutiger',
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
                      text: 'Post: $post',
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
