import 'dart:ui';
import 'package:flutter/material.dart';
import '../../const_data/api_const_data.dart';
import 'package:cached_network_image/cached_network_image.dart';

class Cover extends StatelessWidget {
  final String imageUrl;
  const Cover({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return imageUrl.isEmpty ? const _Empty() : _Image(imageUrl: imageUrl);
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.26,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF1A1A2E),
            Color(0xFF16213E),
            Color(0xFF0F3460),
            Color(0xFF533483),
          ],
          stops: [0.0, 0.35, 0.65, 1.0],
        ),
      ),
    );
  }
}

class _Image extends StatelessWidget {
  final String imageUrl;
  const _Image({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: CachedNetworkImage(
        imageUrl: profileImageBaseUrl + imageUrl,
        height: MediaQuery.of(context).size.height * 0.26,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
