import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';
import 'detail_screen.dart';
import 'profile_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<_NotificationItem> _notifications = [
    _NotificationItem(
      name: 'Goofie love',
      post: 'Goofie what to love you',
      description: 'reacted to your post.',
      avatarUrl: 'https://i.pravatar.cc/96?img=12',
    ),
    _NotificationItem(
      name: 'Goofie Cuteee',
      post: 'KEEP YOUR EYES OPEN, GO FOR IT, AND NEVER GIVE UP.',
      description: 'commented on your post.',
      numOfLikes: 3000,
      avatarAsset: 'assents/images/daily_reminder.jpg',
      postImageAsset: 'assents/images/newsfeed_post.jpg',
    ),
    _NotificationItem(
      name: 'Alex Morgan',
      post: 'Your recent photo',
      description: 'mentioned you in a comment.',
      isRead: true,
    ),
    _NotificationItem(
      name: 'Jamie Santos',
      post: 'A little progress each day adds up to big results.',
      description: 'commented: "This is so inspiring!"',
      postImageAsset: 'assents/images/daily_reminder.jpg',
    ),
    _NotificationItem(
      name: 'Taylor Cruz',
      post: 'KEEP YOUR EYES OPEN, GO FOR IT, AND NEVER GIVE UP.',
      description: 'reacted with a heart.',
      numOfLikes: 3000,
      postImageAsset: 'assents/images/newsfeed_post.jpg',
    ),
    _NotificationItem(
      name: 'Morgan Lee',
      post: 'Goofie what to love you',
      description: 'commented: "Love this!"',
    ),
    _NotificationItem(
      name: 'Riley Garcia',
      post: 'Your recent photo',
      description: 'reacted to your photo.',
    ),
    _NotificationItem(
      name: 'Casey Reyes',
      post: 'A little progress each day adds up to big results.',
      description: 'commented: "Needed this reminder today."',
      postImageAsset: 'assents/images/daily_reminder.jpg',
    ),
    _NotificationItem(
      name: 'Jordan Kim',
      post: 'KEEP YOUR EYES OPEN, GO FOR IT, AND NEVER GIVE UP.',
      description: 'shared your post.',
      numOfLikes: 3000,
    ),
    _NotificationItem(
      name: 'Avery Dela Cruz',
      post: 'Goofie what to love you',
      description: 'mentioned you in a comment.',
      isRead: true,
    ),
    _NotificationItem(
      name: 'Sam Rivera',
      post: 'Your recent photo',
      description: 'commented: "Great photo!"',
    ),
    _NotificationItem(
      name: 'Drew Lim',
      post: 'A little progress each day adds up to big results.',
      description: 'reacted with a like.',
      postImageAsset: 'assents/images/daily_reminder.jpg',
    ),
    _NotificationItem(
      name: 'Kai Mendoza',
      post: 'KEEP YOUR EYES OPEN, GO FOR IT, AND NEVER GIVE UP.',
      description: 'commented: "Keep going!"',
      postImageAsset: 'assents/images/newsfeed_post.jpg',
    ),
    _NotificationItem(
      name: 'Skylar Flores',
      post: 'Goofie what to love you',
      description: 'reacted with a smile.',
    ),
    _NotificationItem(
      name: 'Cameron Tan',
      post: 'Your recent photo',
      description: 'commented: "Looking good!"',
    ),
  ];

  void _markAsRead(int index) {
    if (_notifications[index].isRead) return;
    setState(() => _notifications[index].isRead = true);
  }

  void _openNotification(int index) {
    final notification = _notifications[index];
    _markAsRead(index);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => DetailScreen(
          userName: ProfileScreen.defaultProfileName,
          postContent: notification.post,
          date: 'Recently',
          numOfLikes: notification.numOfLikes,
          imageAsset: notification.postImageAsset,
          profileImageAsset: 'assents/images/profile_picture.jpg',
        ),
      ),
    );
  }

  void _markAllAsRead() {
    setState(() {
      for (final notification in _notifications) {
        notification.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasUnread = _notifications.any(
      (notification) => !notification.isRead,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: fbDarkPrimary,
                ),
              ),
              TextButton(
                onPressed: hasUnread ? _markAllAsRead : null,
                child: const Text('Mark all read'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: _notifications.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final notification = _notifications[index];
              return NotificationWidget(
                name: notification.name,
                post: notification.post,
                description: notification.description,
                numOfLikes: notification.numOfLikes,
                isRead: notification.isRead,
                avatarAsset: notification.avatarAsset,
                avatarUrl: notification.avatarUrl,
                onTap: () => _openNotification(index),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NotificationItem {
  _NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.numOfLikes = 200,
    this.isRead = false,
    this.avatarAsset,
    this.avatarUrl,
    this.postImageAsset,
  });

  final String name;
  final String post;
  final String description;
  final int numOfLikes;
  bool isRead;
  final String? avatarAsset;
  final String? avatarUrl;
  final String? postImageAsset;
}
