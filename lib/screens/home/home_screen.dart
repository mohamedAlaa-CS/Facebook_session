import 'package:face_book_c14/core/app_assets.dart';
import 'package:face_book_c14/core/app_colors.dart';
import 'package:face_book_c14/screens/home/widgets/create_post_section.dart';
import 'package:face_book_c14/screens/home/widgets/post_item_widget.dart';
import 'package:face_book_c14/screens/home/widgets/story_section.dart';
import 'package:flutter/material.dart';

import 'widgets/story_item_widget.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return DefaultTabController(
      length: 6,
      child: Scaffold(
          backgroundColor: AppColor.white,
          appBar: AppBar(
            surfaceTintColor: Colors.transparent,
            backgroundColor: AppColor.white,
            centerTitle: false,
            title: Text(
              'Facebook',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: Colors.blue,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: ImageIcon(AssetImage(AppAssets.addIcon)),
              ),
              IconButton(
                onPressed: () {},
                icon: ImageIcon(AssetImage(AppAssets.searchIcon)),
              ),
              IconButton(
                onPressed: () {},
                icon: ImageIcon(AssetImage(AppAssets.messengerIcon)),
              ),
            ],
            bottom: TabBar(
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorColor: AppColor.blue,
              labelColor: AppColor.blue,
              unselectedLabelColor: AppColor.grey,
              tabs: [
                Tab(icon: ImageIcon(AssetImage(AppAssets.homeIcon))),
                Tab(
                  icon: ImageIcon(AssetImage(AppAssets.videoIcon)),
                ),
                Tab(
                  icon: ImageIcon(AssetImage(AppAssets.storeIcon)),
                ),
                Tab(
                  icon: ImageIcon(AssetImage(AppAssets.accountIcon)),
                ),
                Tab(
                  icon: ImageIcon(AssetImage(AppAssets.notificationIcon)),
                ),
                Tab(
                  icon: CircleAvatar(
                    backgroundImage: AssetImage(AppAssets.modelOneImage),
                  ),
                ),
              ],
            ),
          ),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    CreatePostSection(),
                    Divider(
                      height: 18,
                      color: AppColor.grey,
                      thickness: 1.5,
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: size.height * 0.21,
                  child: StorySection(),
                ),
              ),
              SliverToBoxAdapter(
                child: Divider(
                  height: 24,
                  color: AppColor.grey,
                  thickness: 1.5,
                ),
              ),
              SliverList(
                  delegate: SliverChildBuilderDelegate(
                      (context, index) => PostItemWidget(),
                      childCount: 10))
            ],
          )),
    );
  }
}
