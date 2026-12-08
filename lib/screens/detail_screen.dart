import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/fallback_image.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imageAsset,
    this.imageUrl = '',
    this.profileImageAsset,
    this.profileImageUrl = '',
    this.hasImage = false,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageAsset;
  final String imageUrl;
  final String? profileImageAsset;
  final String profileImageUrl;
  final bool hasImage;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _liked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasPostImage =
        widget.hasImage ||
        (widget.imageAsset?.trim().isNotEmpty ?? false) ||
        widget.imageUrl.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hasPostImage)
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: FallbackImage(
                    assetPath: widget.imageAsset,
                    imageUrl: widget.imageUrl,
                    placeholderIcon: Icons.image_outlined,
                    backgroundColor: fbLightPrimary,
                  ),
                ),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: FallbackImage(
                        assetPath: widget.profileImageAsset,
                        imageUrl: widget.profileImageUrl,
                        width: 40.r,
                        height: 40.r,
                        placeholderIcon: Icons.person,
                        backgroundColor: fbLightPrimary,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: 15.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(height: 3.h),
                          Row(
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: 12.sp,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 4.w),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: 15.sp,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.more_horiz, color: Colors.grey, size: 22.sp),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 16.h),
              const Divider(height: 1),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                child: Row(
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        color: fbDarkPrimary,
                        size: 20.sp,
                      ),
                      label: CustomText(
                        text: _likes == 0 ? 'Like' : _likes.toString(),
                        fontSize: 12.sp,
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: 20.sp,
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: 12.sp,
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: 20.sp,
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: 12.sp,
                        color: fbDarkPrimary,
                      ),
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
}
