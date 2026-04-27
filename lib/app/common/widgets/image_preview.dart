import 'dart:io';

import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

import '/path.dart';

class ImagePreview extends StatelessWidget {
  const ImagePreview({super.key, this.imageFile, this.imageSource});
  final File? imageFile;
  final String? imageSource;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstant.darkPurple,
        iconTheme: IconThemeData(color: ColorConstant.shadesWhite),
        title: Text(
          "Preview Gambar",
          style: FontFamilyConstant.primaryFont.copyWith(color: ColorConstant.shadesWhite),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: PhotoView(
          imageProvider:
              imageSource != null ? NetworkImage(imageSource ?? '') : FileImage(imageFile!),
        ),
      ),
    );
  }
}
