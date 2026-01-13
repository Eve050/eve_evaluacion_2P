import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class VerFotoPage extends StatelessWidget {
  final String imageUrl;
  final String titulo;

  const VerFotoPage({super.key, required this.imageUrl, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Center(
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          placeholder: (context, url) => const CircularProgressIndicator(),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
    );
  }
}
