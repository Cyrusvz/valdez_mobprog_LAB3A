import 'package:flutter/material.dart';

/// Shows a network image (starts with http) or an asset image.
/// If the path is empty, or the image fails to load, a fallback is shown.
/// Pass [fallback] to use your own widget, otherwise a grey box with an icon.
class CustomImage extends StatelessWidget {
  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData fallbackIcon;
  final Widget? fallback;

  const CustomImage({
    super.key,
    this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image,
    this.fallback,
  });

  Widget _fallback() {
    if (fallback != null) {
      return SizedBox(
        width: width,
        height: height,
        child: Center(child: fallback),
      );
    }

    return Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      child: Icon(fallbackIcon, color: Colors.grey[600]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String value = (path ?? '').trim();

    if (value.isEmpty) {
      return _fallback();
    }

    if (value.startsWith('http')) {
      return Image.network(
        value,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }

    return Image.asset(
      value,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }
}

/// Round profile picture that uses [CustomImage], so it also has a fallback.
class CustomAvatar extends StatelessWidget {
  final String? path;
  final double radius;

  const CustomAvatar({super.key, this.path, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: CustomImage(
          path: path,
          width: radius * 2,
          height: radius * 2,
          fallbackIcon: Icons.person,
        ),
      ),
    );
  }
}
