import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class CompressImage {
  static Future<String?> compressImage(String filePath) async {
    int sizeInBytess = File(filePath).lengthSync();

    double sizeInKb = sizeInBytess / 1024;

    if (sizeInKb > 399) {
      final dir = await getApplicationDocumentsDirectory();
      final targetPath = path.join(
        dir.path,
        'compressed_${DateTime.now().millisecondsSinceEpoch}.jpeg',
      );

      int quality = 90;
      File? compressedFile;
      while (quality >= 50) {
        final result = await FlutterImageCompress.compressAndGetFile(
          filePath,
          targetPath,
          quality: quality,
          minWidth: 1080, // resize, bisa turunkan jadi 720 jika masih terlalu besar
          minHeight: 1080,
          format: CompressFormat.jpeg,
        );
        if (result != null) {
          final fileSize = await result.length();
          debugPrint(">> Compressed size: ${fileSize / 1024} KB (quality: $quality)");
          if (fileSize <= 300 * 1024) {
            compressedFile = File(result.path);
            break;
          } else {
            compressedFile = File(filePath);
          }
        } else {
          compressedFile = File(filePath);
        }

        quality -= 10; // turunkan kualitas step-by-step
      }

      return compressedFile?.path;
    }

    return filePath;
  }
}
