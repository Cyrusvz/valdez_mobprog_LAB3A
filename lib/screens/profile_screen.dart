import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_image.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/newsfeed_card.dart';

import '../constants.dart';

const String myName = 'Cyrus Valdez'; // Enhancement 1
const String myFollowers = '150,345'; // Enhancement 2
const String myFollowing = '1'; // Enhancement 2

const String myCoverImage = 'assets/backg).jpg';
const String myAvatarImage = 'assets/image.png';
const List<String> myPhotos = [
  'https://picsum.photos/id/237/400/400',
  'https://picsum.photos/id/1025/400/400',
  'https://picsum.photos/id/1074/400/400',
  'https://picsum.photos/id/1062/400/400',
  'https://picsum.photos/id/1018/400/400',
  'https://picsum.photos/id/1015/400/400',
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // COVER PHOTO + PROFILE PICTURE
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const CustomImage(
                      path: myCoverImage,
                      width: double.infinity,
                      height: 200,
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CustomAvatar(path: myAvatarImage, radius: 50),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(55)),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // NAME
                    CustomText(
                      text: myName.trim().isEmpty ? 'No name' : myName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),

                    // FOLLOWERS / FOLLOWING
                    Row(
                      children: [
                        CustomText(
                          text: myFollowers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: myFollowing,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),

                    // BUTTONS
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                          fontColor: Colors.black,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: const [
        NewsFeedCard(
          userName: myName,
          postContent: 'Hello everyone!',
          numOfLikes: 100,
          date: 'October 11',
          userImageUrl: myAvatarImage,
        ),
        NewsFeedCard(
          userName: myName,
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          userImageUrl: myAvatarImage,
          postImageUrl: 'assets/image-35.png',
          postImageFit: BoxFit.cover,
        ),
        NewsFeedCard(
          userName: myName,
          postContent: 'Testing local asset image in the post card.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          userImageUrl: 'assets/image-35.png',
          postImageUrl: 'assets/image-35.png',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Cyrus Valdez',
          post: 'Student',
          description: 'hardworking and passionate',
          icon: Icon(Icons.work_outline, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Studied',
          post: 'National University',
          description: 'BSIT',
          icon: Icon(Icons.school_outlined, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Quezon City',
          description: 'Philippines',
          icon: Icon(Icons.home_outlined, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Relationship',
          post: 'Single',
          description: '',
          icon: Icon(Icons.favorite_border, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: myPhotos
          .map((photo) => CustomImage(path: photo, fit: BoxFit.cover))
          .toList(),
    );
  }
}
