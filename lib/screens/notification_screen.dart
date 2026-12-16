import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/notification.dart' as notif;

class _NotificationData {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;

  const _NotificationData({
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // ENHANCEMENT 1: images can be an asset path, a network URL, or empty.
  // Empty (or a broken path) shows the fallback person icon.
  static const String _nuAsset = 'assets/National-University_NU-1920x1920.jpg';
  static const String _extraAsset = 'assets/image-35.png';

  static const List<_NotificationData> _notifications = [
    _NotificationData(
      name: 'Cyrus',
      post: 'My First Post',
      description: 'Liked your post.',
      imageUrl: _nuAsset,
    ),
    _NotificationData(
      name: 'james',
      post: 'Hello Everyone!',
      description: 'Commented on your post.',
      imageUrl: 'https://picsum.photos/id/1005/100/100',
    ),
    _NotificationData(
      name: 'jomer',
      post: 'My New Picture',
      description: 'Liked your photo.',
      imageUrl: _extraAsset,
    ),
    _NotificationData(
      name: 'Alex',
      post: 'Solid ka kuya',
      description: 'Mentioned you in a comment.',
      imageUrl: 'https://picsum.photos/id/1011/100/100',
    ),
    _NotificationData(
      name: 'Cj',
      post: 'grabe ka naman',
      description: 'Mentioned you in a comment.',
      imageUrl: '',
    ),
    _NotificationData(
      name: 'Maria Santos',
      post: 'ICpEP-NCR Holiday Kickoff',
      description: 'Reacted to your post.',
      imageUrl: _nuAsset,
    ),
    _NotificationData(
      name: 'Kenji Reyes',
      post: 'Late Night Flutter Coding',
      description: 'Commented: "Good luck sa project!"',
    ),
    _NotificationData(
      name: 'Bea Mendoza',
      post: 'Campus Morning Vibes',
      description: 'Liked your photo.',
    ),
    _NotificationData(
      name: 'Rafael Cruz',
      post: 'Weekend Study Group',
      description: 'Shared your post.',
    ),
    _NotificationData(
      name: 'Trisha Lim',
      post: 'Engineering Hackathon',
      description: 'Tagged you in a photo.',
    ),
    _NotificationData(
      name: 'Marco Villanueva',
      post: 'Kamusta',
      description: 'Liked your post.',
    ),
    _NotificationData(
      name: 'Nicole Bautista',
      post: 'Finals Preparation',
      description: 'Commented on your status.',
    ),
    _NotificationData(
      name: 'Paolo Garcia',
      post: 'Mobile Programming Lab',
      description: 'Mentioned you in a post.',
    ),
    _NotificationData(
      name: 'Angela Torres',
      post: 'Library Study Session',
      description: 'Reacted to your photo.',
    ),
    _NotificationData(
      name: 'Joshua Aquino',
      post: 'Team Presentation Day',
      description: 'Commented: "Congrats team!"',
    ),
    _NotificationData(
      name: 'Hannah Ramos',
      post: 'Coffee & Debugging',
      description: 'Liked your post.',
    ),
    _NotificationData(
      name: 'Daniel Navarro',
      post: 'ICpEP-NCR Event',
      description: 'Shared your photo.',
    ),
    _NotificationData(
      name: 'Sofia Castro',
      post: 'Semester Wrap-Up',
      description: 'Commented on your post.',
    ),
    _NotificationData(
      name: 'Liam Ocampo',
      post: 'Project Demo Preview',
      description: 'Mentioned you in a comment.',
    ),
    _NotificationData(
      name: 'Kyla Fernandez',
      post: 'NU Campus Highlights',
      description: 'Liked your post.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSurface,
      body: SizedBox(
        width: ScreenUtil().screenWidth,
        child: ListView.separated(
          itemCount: _notifications.length,
          separatorBuilder: (context, index) =>
              const Divider(color: appBorder, height: 1, thickness: 1),
          itemBuilder: (context, index) {
            final item = _notifications[index];
            return notif.Notification(
              name: item.name,
              post: item.post,
              description: item.description,
              imageUrl: item.imageUrl,
            );
          },
        ),
      ),
    );
  }
}
