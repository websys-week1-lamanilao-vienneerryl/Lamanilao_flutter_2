import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatefulWidget {
  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageAsset,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageAsset;

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  late int _likes;
  bool _liked = false;
  bool _showComments = false;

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
    return Card(
      margin: EdgeInsets.all(10.sp),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(10.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 18, child: Icon(Icons.person)),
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
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 3.w),
                          Icon(Icons.public, color: Colors.grey, size: 15.sp),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'More options',
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: widget.postContent,
              fontSize: 13.sp,
              color: Colors.black,
            ),
            if (widget.hasImage) ...[
              SizedBox(height: 8.h),
              AspectRatio(
                aspectRatio: 16 / 9,
                child: widget.imageAsset == null
                    ? Container(
                        color: fbLightPrimary,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.image_outlined,
                          size: 48.sp,
                          color: fbDarkPrimary,
                        ),
                      )
                    : Image.asset(widget.imageAsset!, fit: BoxFit.cover),
              ),
            ],
            SizedBox(height: 6.h),
            Row(
              children: [
                TextButton.icon(
                  onPressed: _toggleLike,
                  icon: Icon(
                    _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    color: fbPrimary,
                  ),
                  label: CustomText(
                    text: _likes.toString(),
                    fontSize: 12.sp,
                    color: fbDarkPrimary,
                  ),
                ),
                TextButton.icon(
                  onPressed: () =>
                      setState(() => _showComments = !_showComments),
                  icon: const Icon(Icons.comment_outlined),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: 12.sp,
                    color: fbDarkPrimary,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Post ready to share')),
                    );
                  },
                  icon: const Icon(Icons.redo),
                  label: CustomText(
                    text: 'Share',
                    fontSize: 12.sp,
                    color: fbDarkPrimary,
                  ),
                ),
              ],
            ),
            if (_showComments)
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Write a comment...',
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
