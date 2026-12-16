import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class _PostData {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? userImageUrl;
  final String? postImageUrl;

  const _PostData({
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.hasImage = false,
    this.userImageUrl,
    this.postImageUrl,
  });
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const String _nuAsset = 'assets/National-University_NU-1920x1920.jpg';
  static const String _extraAsset = 'assets/image-35.png';

  static const List<_PostData> _posts = [
    _PostData(
      userName: 'Cyrus V',
      postContent: 'Kamusta',
      numOfLikes: 100,
      date: 'October 11',
      hasImage: true,
      userImageUrl: _nuAsset,
      postImageUrl: _nuAsset,
    ),
    _PostData(
      userName: 'Cy Va',
      postContent: 'Kicking off the holiday season with ICpEP-NCR!',
      numOfLikes: 200,
      date: 'December 2',
      hasImage: true,
      userImageUrl: _nuAsset,
      postImageUrl: _nuAsset,
    ),
    _PostData(
      userName: 'James',
      postContent: 'Late night Flutter coding session for mobile programming!',
      numOfLikes: 45,
      date: 'December 3',
      hasImage: false,
      userImageUrl: _nuAsset,
    ),
    _PostData(
      userName: 'Jomer',
      postContent: 'Fresh campus morning vibes before the 8 AM lab.',
      numOfLikes: 87,
      date: 'December 4',
      hasImage: true,
      userImageUrl: _extraAsset,
      postImageUrl: _extraAsset,
    ),
    _PostData(
      userName: 'Alex',
      postContent: 'Solid presentation today, team! Proud of everyone.',
      numOfLikes: 132,
      date: 'December 5',
      hasImage: false,
      userImageUrl: _nuAsset,
    ),
    _PostData(
      userName: 'Cj',
      postContent: 'Coffee first, debugging second. Who else is cramming?',
      numOfLikes: 64,
      date: 'December 6',
      hasImage: false,
      userImageUrl: _extraAsset,
    ),
    _PostData(
      userName: 'Maria Santos',
      postContent: 'Throwback to the engineering hackathon weekend!',
      numOfLikes: 178,
      date: 'December 7',
      hasImage: true,
      userImageUrl: _nuAsset,
      postImageUrl: _nuAsset,
    ),
    _PostData(
      userName: 'Kenji Reyes',
      postContent: 'Finally fixed that ListView layout issue after 2 hours.',
      numOfLikes: 93,
      date: 'December 8',
      hasImage: false,
      userImageUrl: _extraAsset,
    ),
    _PostData(
      userName: 'Bea Mendoza',
      postContent: 'Weekend study group at the library. Good luck on finals!',
      numOfLikes: 151,
      date: 'December 9',
      hasImage: true,
      userImageUrl: _extraAsset,
      postImageUrl: _extraAsset,
    ),
    _PostData(
      userName: 'Rafael Cruz',
      postContent: 'Grateful for another productive semester with the squad.',
      numOfLikes: 215,
      date: 'December 10',
      hasImage: true,
      userImageUrl: _nuAsset,
      postImageUrl: _nuAsset,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          date: post.date,
          hasImage: post.hasImage,
          userImageUrl: post.userImageUrl,
          postImageUrl: post.postImageUrl,
        );
      },
    );
  }
}
