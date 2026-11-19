import 'package:flutter/material.dart';

List<String> images = [
  'assets/bird.jpg',
  'assets/bird2.jpg',
  'assets/insect.jpg',
  'assets/girl.jpg',
  'assets/man.jpg',
];

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ImageGallery(),
  ),
);

class ImageGallery extends StatefulWidget {
  const ImageGallery({super.key});

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<ImageGallery> {
  int currentImage = 0;

  void showPreviousImage() {
    setState(() {
      currentImage = (currentImage - 1 + images.length) % images.length;
    });
  }

  void showNextImage() {
    setState(() {
      currentImage = (currentImage + 1) % images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: showPreviousImage,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: showNextImage,
            ),
          ),
        ],
      ),
      body: Center(child: Image.asset(images[currentImage])),
    );
  }
}
