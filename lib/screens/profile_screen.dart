import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/fallback_image.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  static const defaultProfileName = 'Vienne Erryl Lamanilao';

  const ProfileScreen({
    super.key,
    this.profileName = defaultProfileName,
    this.followers = 500000000,
    this.following = 1,
    this.showAppBar = true,
  });

  final String profileName;
  final int followers;
  final int following;
  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: showAppBar ? AppBar(title: const Text('Profile')) : null,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 200.h,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Positioned.fill(
                      child: FallbackImage(
                        assetPath: 'assents/images/profile_cover.jpg',
                        placeholderIcon: Icons.photo_outlined,
                      ),
                    ),
                    Positioned(
                      bottom: -50.h,
                      left: 20.w,
                      child: Container(
                        padding: EdgeInsets.all(3.r),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: FallbackImage(
                            assetPath: 'assents/images/profile_picture.jpg',
                            width: 94.r,
                            height: 94.r,
                            placeholderIcon: Icons.person,
                            backgroundColor: fbLightPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 55.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontSize: 15.sp,
                      color: fbDarkPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 10.h),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 5.w,
                      children: [
                        CustomText(
                          text: _formatCount(followers),
                          fontSize: 15.sp,
                          color: fbDarkPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: 'Followers',
                          fontSize: 15.sp,
                          color: Colors.grey,
                        ),
                        Icon(Icons.circle, size: 5.sp, color: Colors.grey),
                        CustomText(
                          text: _formatCount(following),
                          fontSize: 15.sp,
                          color: fbDarkPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: 'Following',
                          fontSize: 15.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: 10.w),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              const TabBar(
                indicatorColor: fbDarkPrimary,
                labelColor: fbDarkPrimary,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
              SizedBox(
                height: 500.h,
                child: TabBarView(
                  children: [
                    _PostsTab(profileName: profileName),
                    _AboutTab(),
                    _PhotosTab(),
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

String _formatCount(int count) {
  if (count < 1000) return count.toString();
  final thousands = count / 1000;
  return '${thousands.toStringAsFixed(thousands == thousands.roundToDouble() ? 0 : 1)}K';
}

class _PostsTab extends StatelessWidget {
  const _PostsTab({required this.profileName});

  final String profileName;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(top: 8.h),
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Exploring the mysteries of the multiverse.',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Unveiling the secrets of time travel.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Mastering the art of interdimensional travel.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
        ),
      ],
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.r),
      children: const [
        ListTile(
          leading: Icon(Icons.work_outline),
          title: Text('Works'),
          subtitle: Text('Tokyo\nIT Developer at Tech Solutions Inc.'),
        ),
        ListTile(
          leading: Icon(Icons.school_outlined),
          title: Text('Education'),
          subtitle: Text(
            "National University\nStudied of Information Technology",
          ),
        ),
        ListTile(
          leading: Icon(Icons.science_outlined),
          title: Text('Hobbies'),
          subtitle: Text(
            'Inventing and Experimenting\nPassionate about scientific research',
          ),
        ),
      ],
    );
  }
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  @override
  Widget build(BuildContext context) {
    const photoAssets = [
      'assents/images/tokyo_shibuya.jpg',
      'assents/images/tokyo_tower.jpg',
      'assents/images/tokyo_street.jpg',
      'assents/images/tokyo_temple.jpg',
    ];

    return GridView.builder(
      primary: false,
      padding: EdgeInsets.all(20.r),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: 4,
      itemBuilder: (context, index) => FallbackImage(
        assetPath: photoAssets[index],
        placeholderIcon: Icons.photo_outlined,
      ),
    );
  }
}
