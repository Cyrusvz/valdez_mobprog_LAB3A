import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;

  final String? userImageUrl;
  final String? postImageUrl;

  // contain = whole image visible (good for logos),
  // cover = fills the box and crops (good for photos)
  final BoxFit postImageFit;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.userImageUrl,
    this.postImageUrl,
    this.postImageFit = BoxFit.contain,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(12)),
        side: const BorderSide(color: appBorder),
      ),
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setSp(12),
        vertical: ScreenUtil().setSp(6),
      ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(22),
                  backgroundColor: FB_LIGHT_PRIMARY,
                  child: ClipOval(
                    child: _buildImage(
                      widget.userImageUrl,
                      width: ScreenUtil().setSp(44),
                      height: ScreenUtil().setSp(44),
                      fallback: _avatarPlaceholder(),
                    ),
                  ),
                ),

                SizedBox(width: ScreenUtil().setWidth(10)),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: appTextPrimary,
                      fontWeight: FontWeight.bold,
                    ),

                    Row(
                      children: [
                        CustomText(
                          text: widget.date,
                          fontSize: ScreenUtil().setSp(12),
                          color: appTextSecondary,
                        ),

                        SizedBox(width: ScreenUtil().setWidth(3)),

                        Icon(
                          Icons.public,
                          color: appTextSecondary,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),

                const Spacer(),

                const Icon(Icons.more_horiz, color: appTextSecondary),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(12),
              color: appTextPrimary,
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            // ENHANCEMENT 1: DYNAMIC POST IMAGE
            if (widget.hasImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
                child: Container(
                  color: appSurfaceMuted,
                  child: _buildImage(
                    widget.postImageUrl,
                    width: double.infinity,
                    height: ScreenUtil().setHeight(200),
                    fit: widget.postImageFit,
                    fallback: _imagePlaceholder(),
                  ),
                ),
              ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            // ENHANCEMENT 3: LIKE AND COMMENT BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isLiked = !isLiked;
                        });
                      },
                      icon: Icon(
                        isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        color: isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                      ),
                    ),

                    CustomText(
                      text: (widget.numOfLikes + (isLiked ? 1 : 0)).toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                    ),
                  ],
                ),

                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        showModalBottomSheet<void>(
                          context: context,
                          backgroundColor: appSurface,
                          builder: (context) {
                            return SafeArea(
                              child: Padding(
                                padding: EdgeInsets.all(ScreenUtil().setSp(20)),
                                child: const Text(
                                  'Comments',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: appTextPrimary,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      icon: const Icon(
                        Icons.comment_outlined,
                        color: FB_DARK_PRIMARY,
                      ),
                    ),

                    CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ],
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ],
            ),

            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(15),
                  backgroundColor: FB_LIGHT_PRIMARY,
                  child: const Icon(Icons.person, color: FB_PRIMARY),
                ),

                SizedBox(width: ScreenUtil().setWidth(10)),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setSp(10),
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(35),
                    decoration: BoxDecoration(
                      color: appSurfaceMuted,
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(10),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: appTextSecondary,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: FB_SECONDARY,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(
    String? path, {
    required double width,
    required double height,
    required Widget fallback,
    BoxFit fit = BoxFit.cover,
  }) {
    if (path == null || path.isEmpty) {
      return fallback;
    }

    final isNetwork = path.startsWith('http://') || path.startsWith('https://');
    if (isNetwork) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }

  Widget _avatarPlaceholder() {
    return Icon(Icons.person, size: ScreenUtil().setSp(25), color: FB_PRIMARY);
  }

  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: ScreenUtil().setHeight(200),
      color: appSurfaceMuted,
      child: Icon(
        Icons.image,
        size: ScreenUtil().setSp(50),
        color: appTextSecondary,
      ),
    );
  }
}
