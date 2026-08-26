import 'dart:io';

import 'package:flutter/material.dart';


class ImagePage extends StatefulWidget {
  const ImagePage({super.key, required this.image, this.isFile = true});

  final String image;
  final bool isFile;

  @override
  State<ImagePage> createState() => _ImagePageState();
}

class _ImagePageState extends State<ImagePage> {
  TransformationController viewController = TransformationController();
  var initialControllerValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: InteractiveViewer(
          transformationController: viewController,
          minScale: 0.3,
          maxScale: 8,
          onInteractionStart: (details) {
            initialControllerValue = viewController.value;
          },
          onInteractionEnd: (details) {
            viewController.value = initialControllerValue;
          },
          child: widget.isFile
              ? Image.file(File(widget.image))
              : Image.network(widget.image),
        ),
      ),
    );
  }
}
