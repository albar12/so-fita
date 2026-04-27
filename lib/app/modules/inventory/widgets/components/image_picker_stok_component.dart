import 'dart:io';
import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import '/path.dart';

class ImagePickerStokComponent<T> extends StatelessWidget {
  const ImagePickerStokComponent({
    super.key,
    required this.title,
    this.color,
    this.imagesResult,
    required this.result,
    required this.onRemove,
    required this.validator,
  });

  final String title;
  final Color? color;
  final List<T>? imagesResult;
  final ValueChanged<List<String>> result;
  final ValueChanged<T> onRemove;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final ImagePicker picker = ImagePicker();

    return FormField<List<T>>(
      initialValue: imagesResult,
      validator: (value) {
        return validator?.call(value?.isNotEmpty == true ? "valid" : null);
      },
      builder: (field) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 8.0),
          decoration: BoxDecoration(
            color: ColorConstant.shadesWhite,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: ColorConstant.black.withOpacity(0.08),
                offset: const Offset(0, 0),
                blurRadius: 24,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                    fontWeight: FontWeight.w500,
                    color: ColorConstant.navyBlue,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: ColorConstant.black.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        _buildImagePreview(context, field),
                        const SizedBox(height: 10),
                        CustomButton(
                          backgroundColor: ColorConstant.tealBlue,
                          colorText: ColorConstant.shadesWhite,
                          title: "Upload Foto",
                          useGradient: false,
                          withShadow: false,
                          withIcon: true,
                          icon: Icon(Icons.photo, color: ColorConstant.shadesWhite),
                          onTap: () async {
                            if (imagesResult == null || imagesResult!.length < 3) {
                              // _showPickerOptions(context, picker, field);
                              await _takeImages(context, picker, field);
                            } else {
                              snackbarError(
                                message: "Anda hanya dapat mengunggah maksimal 3 foto.",
                                context: context,
                              );
                            }
                          },
                          radius: 12,
                        ),
                      ],
                    ),
                  ),
                ),

                if (field.hasError) ...[
                  SizedBox(height: 10),
                  Text(
                    field.errorText ?? '',
                    style: FontFamilyConstant.primaryFont.copyWith(
                      color: ColorConstant.redOrange,
                      fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildImagePreview(BuildContext context, FormFieldState<List<T>> field) {
    if ((imagesResult == null || imagesResult!.isEmpty)) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(3, (index) {
          return DottedBorder(
            options: RoundedRectDottedBorderOptions(
              color: ColorConstant.navyBlue,
              dashPattern: [10, 5],
              radius: Radius.circular(6.0),
            ),
            child: Icon(Icons.camera_enhance_outlined, size: 65, color: ColorConstant.navyBlue),
          );
        }),
      );
    } else {
      return Center(
        child: Wrap(
          spacing: 10,
          children: List.generate(3, (index) {
            final hasImage = imagesResult != null && index < imagesResult!.length;

            if (hasImage) {
              final dynamic image = imagesResult![index];
              return Stack(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ImagePreview(imageFile: File(image.file)),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.file(File(image.file), width: 75, height: 75, fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () {
                        onRemove(image as T);
                        field.didChange(imagesResult);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorConstant.black,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.close, size: 20, color: ColorConstant.shadesWhite),
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  color: ColorConstant.navyBlue,
                  dashPattern: [10, 5],
                  radius: Radius.circular(6.0),
                ),
                child: Icon(Icons.camera_enhance_outlined, size: 65, color: ColorConstant.navyBlue),
              );
            }
          }),
        ),
      );
    }
  }

  void _showPickerOptions(BuildContext context, ImagePicker picker, FormFieldState<List<T>> field) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: Text(
                  'Ambil dari Kamera',
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                  ),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await _takeImages(context, picker, field);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text(
                  'Pilih dari Galeri',
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                  ),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await _pickImages(context, picker, field);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImages(
    BuildContext context,
    ImagePicker picker,
    FormFieldState<List<T>> field,
  ) async {
    final List<XFile> pickedFiles = await picker.pickMultiImage();
    final checkFileRange = pickedFiles.length + (imagesResult?.length ?? 0);

    if (checkFileRange <= 3) {
      List<String> compressedPaths = [];

      for (var file in pickedFiles) {
        final compressedPath = await compressImage(file.path);
        if (compressedPath != null) {
          compressedPaths.add(compressedPath);
        }
      }

      result(compressedPaths);
      field.didChange(imagesResult);
    } else {
      snackbarError(message: "Anda hanya dapat mengunggah maksimal 3 foto.", context: context);
    }
  }

  Future<void> _takeImages(
    BuildContext context,
    ImagePicker picker,
    FormFieldState<List<T>> field,
  ) async {
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null && ((imagesResult?.length ?? 0) + 1 <= 3)) {
      final compressedPath = await compressImage(pickedFile.path);
      if (compressedPath != null) {
        result([compressedPath]);
        field.didChange(imagesResult);
      }
    } else {
      snackbarError(message: "Anda hanya dapat mengunggah maksimal 3 foto.", context: context);
    }
  }

  Future<String?> compressImage(String filePath) async {
    int sizeInBytess = File(filePath).lengthSync();

    double sizeInKb = sizeInBytess / 1024;

    if (sizeInKb > 399) {
      final dir = await getApplicationDocumentsDirectory();
      final targetPath = path.join(
        dir.path,
        'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      int quality = 90;
      File? compressedFile;

      while (quality >= 10) {
        final result = await FlutterImageCompress.compressAndGetFile(
          filePath,
          targetPath,

          ///asda
          quality: quality,
          minWidth: 1080, // resize, bisa turunkan jadi 720 jika masih terlalu besar
          minHeight: 1080,
          format: CompressFormat.jpeg,
        );

        if (result != null) {
          final fileSize = await result.length();
          debugPrint(">> Compressed size: ${fileSize / 1024} KB (quality: $quality)");

          if (fileSize <= 200 * 1024) {
            compressedFile = File(result.path);
            break;
          }
        }

        quality -= 10; // turunkan kualitas step-by-step
      }

      return compressedFile?.path;
    }

    return filePath;
  }

  Future<File> convertUint8ListToFile(Uint8List data, String fileName) async {
    final tempDir = await getApplicationDocumentsDirectory();
    final file = File('${tempDir.path}/$fileName');
    return await file.writeAsBytes(data);
  }
}
