import '../constants.dart';
import '../widgets/custom_text.dart';
import 'custom_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;

  // asset path or network URL; empty or null shows the person icon
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final double avatarRadius = ScreenUtil().setSp(24);

    return Container(
      color: appSurface,
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: avatarRadius,
            backgroundColor: FB_LIGHT_PRIMARY,
            child: ClipOval(
              child: CustomImage(
                path: imageUrl,
                width: avatarRadius * 2,
                height: avatarRadius * 2,
                fallback: Icon(
                  Icons.person,
                  size: ScreenUtil().setSp(28),
                  color: FB_PRIMARY,
                ),
              ),
            ),
          ),
          SizedBox(width: ScreenUtil().setSp(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: appTextPrimary,
                  fontWeight: FontWeight.w600,
                ),
                CustomText(
                  text: 'post: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: FB_SECONDARY,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: appTextSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: appTextSecondary),
        ],
      ),
    );
  }
}
