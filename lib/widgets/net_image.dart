import 'package:flutter/material.dart';

/// Image.network with a spinner while loading and an icon if the image
/// cannot be downloaded, so a broken image never shows a red error box.
class NetImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const NetImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = SizedBox(
      width: width,
      height: height,
      child: const Center(child: Icon(Icons.restaurant, color: Colors.grey)),
    );
    if (url.isEmpty) return placeholder;

    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child; // finished loading
        return SizedBox(
          width: width,
          height: height,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}
