import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_image.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName, postContent, date;
  final String profileImageUrl;
  final String imageUrl;
  final int numOfLikes;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.profileImageUrl = '',
    this.imageUrl = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _liked = false;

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

  Widget _action({
    required IconData icon,
    required String label,
    Color color = Colors.grey,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Row(
          children: [
            Icon(icon, size: ScreenUtil().setSp(20), color: color),
            SizedBox(width: ScreenUtil().setWidth(5)),
            CustomText(
              text: label,
              fontSize: ScreenUtil().setSp(12),
              color: color,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(10),
        vertical: ScreenUtil().setHeight(5),
      ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              children: [
                CustomAvatar(path: widget.profileImageUrl, radius: 20),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(4)),
                          Icon(
                            Icons.public,
                            size: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            // CONTENT
            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(14),
              color: Colors.black,
            ),

            // OPTIONAL IMAGE (asset or network, with fallback)
            if (widget.imageUrl.trim().isNotEmpty) ...[
              SizedBox(height: ScreenUtil().setHeight(10)),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CustomImage(
                  path: widget.imageUrl,
                  width: double.infinity,
                  height: ScreenUtil().setHeight(200),
                ),
              ),
            ],

            SizedBox(height: ScreenUtil().setHeight(10)),

            // LIKE / COMMENT / SHARE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _action(
                  icon: _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  label: '$_likes',
                  color: _liked ? Colors.blue : Colors.grey,
                  onTap: _toggleLike,
                ),
                _action(icon: Icons.comment_outlined, label: 'Comment'),
                _action(icon: Icons.share_outlined, label: 'Share'),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(8)),

            // WRITE A COMMENT
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(Icons.person, size: 16, color: Colors.grey),
                ),
                SizedBox(width: ScreenUtil().setWidth(8)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(12),
                      vertical: ScreenUtil().setHeight(8),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(8)),

            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
