import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_image.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name, post, description;
  final String? imageUrl;
  final Widget? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  Widget _leading() {
    final double size = ScreenUtil().setWidth(50);

    if (icon != null) {
      return SizedBox(
        width: size,
        height: size,
        child: Center(child: icon),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CustomImage(
        path: imageUrl,
        width: size,
        height: size,
        fallbackIcon: Icons.info_outline,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(20),
        vertical: ScreenUtil().setHeight(10),
      ),
      child: Row(
        children: [
          _leading(),
          SizedBox(width: ScreenUtil().setWidth(15)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
