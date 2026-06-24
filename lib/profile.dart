import 'package:blog_club/data.dart';
import 'package:blog_club/gen/assets.gen.dart';
import 'package:blog_club/home.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final posts = AppDatabase.posts;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              title: Text('Profile'),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.more_horiz_rounded),
                ),
                SizedBox(width: 16),
              ],
            ),
            SliverList(
              delegate: SliverChildListDelegate.fixed([
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(24, 16, 24, 24),
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: themeData.colorScheme.surface,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 15,
                                color: themeData.primaryColor.withAlpha(50),
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Assets.img.stories.story1.image(
                                      width: 85,
                                      height: 85,
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '@joviedan',
                                          style: themeData.textTheme.bodyMedium,
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          'Jovi Daniel',
                                          style: themeData.textTheme.bodyLarge!
                                              .copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          'UX Designer',
                                          style: themeData.textTheme.bodyMedium!
                                              .copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: themeData.primaryColor,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                'About me',
                                style: themeData.textTheme.bodyLarge!.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Madison Blackstone is a director of user experience design, with experience managing global teams.',
                                style: themeData.textTheme.bodyMedium!.copyWith(
                                  height: 1.5,
                                ),
                              ),
                              SizedBox(height: 40),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 48,
                          right: 48,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: themeData.primaryColor,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 20,
                                  color: themeData.colorScheme.onSurface
                                      .withAlpha(100),
                                  offset: Offset(7, 7),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.blueAccent.shade700,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '52',
                                          style: themeData.textTheme.bodyLarge!
                                              .copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: themeData
                                                    .colorScheme
                                                    .surface,
                                              ),
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          'Post',
                                          style: themeData.textTheme.bodyMedium!
                                              .copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: themeData
                                                    .colorScheme
                                                    .surface,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '250',
                                          style: themeData.textTheme.bodyLarge!
                                              .copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: themeData
                                                    .colorScheme
                                                    .surface,
                                              ),
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          'Following',
                                          style: themeData.textTheme.bodyMedium!
                                              .copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: themeData
                                                    .colorScheme
                                                    .surface,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '4.5K',
                                          style: themeData.textTheme.bodyLarge!
                                              .copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: themeData
                                                    .colorScheme
                                                    .surface,
                                              ),
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          'Followers',
                                          style: themeData.textTheme.bodyMedium!
                                              .copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: themeData
                                                    .colorScheme
                                                    .surface,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 32),
                Container(
                  decoration: BoxDecoration(
                    color: themeData.colorScheme.surface,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 16,
                        offset: Offset(0, -7),
                        color: themeData.colorScheme.onSurface.withAlpha(16),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'My Posts',
                                style: themeData.textTheme.titleLarge,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {},
                                  icon: Assets.img.icons.grid.svg(),
                                ),
                                IconButton(
                                  onPressed: () {},
                                  icon: Assets.img.icons.table.svg(),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        for (var i = 0; i < posts.length; i++)
                          Post(post: posts[i]),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
