import 'package:flutter/material.dart';
import '../models/image_model.dart';

class ImageList extends StatelessWidget {
  final List<ImageModel> images;

  const ImageList(this.images, {super.key});

  @override
  Widget build(context) {
    return ListView.builder(
      itemCount: images.length,
      itemBuilder: (context, int index) {
        return imageCard(images[index]);
      },
    );
  }

  Widget imageCard(ImageModel image) {
    return Card(
      margin: const EdgeInsets.all(12.0),
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.network(
          image.url,
          loadingBuilder:
              (
                BuildContext context,
                Widget child,
                ImageChunkEvent? loadingProgress,
              ) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
          errorBuilder:
              (BuildContext context, Object exception, StackTrace? stackTrace) {
                return const Icon(Icons.error);
              },
        ),
      ),
    );
  }
}
