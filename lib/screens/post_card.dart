import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';

class PostCardScreen extends StatelessWidget {
  const PostCardScreen({super.key, this.posts});

  final List<FeedPost>? posts;

  static final List<FeedPost> _samplePosts = [
    FeedPost(
      id: 'goofie-love',
      userName: 'Goofie love',
      postContent: 'Goofie what to love you',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      numOfLikes: 200,
    ),
    FeedPost(
      id: 'goofie-cuteee',
      userName: 'Goofie Cuteee',
      postContent: 'KEEP YOUR EYES OPEN, GO FOR IT, AND NEVER GIVE UP.',
      createdAt: DateTime(2023, 12, 1),
      numOfLikes: 3000,
      imageAsset: 'assents/images/newsfeed_post.jpg',
    ),
    FeedPost(
      id: 'daily-reminder',
      userName: 'Goofie-Cuteee',
      postContent: 'A little progress each day adds up to big results.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      numOfLikes: 200,
      imageAsset: 'assents/images/daily_reminder.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final feedPosts = posts ?? _samplePosts;
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      itemCount: feedPosts.length,
      itemBuilder: (context, index) {
        final post = feedPosts[index];
        return PostCard(
          key: ValueKey(post.id),
          userName: post.userName,
          postContent: post.postContent,
          date: _formatPostDate(post.createdAt),
          numOfLikes: post.numOfLikes,
          hasImage: post.hasImagePlaceholder,
          imageAsset: post.imageAsset,
          imageUrl: post.imageUrl,
          avatarAsset: post.avatarAsset,
          avatarUrl: post.avatarUrl,
        );
      },
    );
  }

  String _formatPostDate(DateTime date) {
    final age = DateTime.now().difference(date);
    if (age.inMinutes < 1 && !age.isNegative) return 'Just now';
    if (age.inHours < 1 && !age.isNegative) return '${age.inMinutes}m ago';
    if (age.inDays < 1 && !age.isNegative) return '${age.inHours}h ago';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

class FeedPost {
  const FeedPost({
    required this.id,
    required this.userName,
    required this.postContent,
    required this.createdAt,
    required this.numOfLikes,
    this.imageAsset,
    this.imageUrl,
    this.avatarAsset,
    this.avatarUrl,
    this.hasImagePlaceholder = false,
  });

  final String id;
  final String userName;
  final String postContent;
  final DateTime createdAt;
  final int numOfLikes;
  final String? imageAsset;
  final String? imageUrl;
  final String? avatarAsset;
  final String? avatarUrl;
  final bool hasImagePlaceholder;
}
