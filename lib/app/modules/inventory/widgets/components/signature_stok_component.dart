import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import '/path.dart';
import 'package:signature/signature.dart';

class SignatureStokComponent extends StatelessWidget {
  const SignatureStokComponent({
    super.key,
    required this.size,
    required this.title,
    this.value,
    required this.result,
    required this.controller,
    required this.validator,
    required this.onRemove,
  });
  final Size size;
  final String title;
  final Uint8List? value;
  final ValueChanged<Uint8List> result;
  final SignatureController controller;
  final String? Function(String?)? validator;
  final VoidCallback onRemove;
  @override
  Widget build(BuildContext context) {
    return FormField(
      initialValue: value,
      validator: (value) {
        return validator?.call(value != null ? "valid" : null);
      },
      builder: (field) {
        controller.onDrawEnd = () async {
          final signatureBytes = await controller.toPngBytes();
          if (signatureBytes != null) {
            result(signatureBytes);
            field.didChange(signatureBytes); // ✅ INI PENTING!
          }
        };
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Container(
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
                  const SizedBox(height: 16),
                  _buildImagePreview(context, field),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: CustomButton(
                          backgroundColor: ColorConstant.redOrange,
                          colorText: ColorConstant.shadesWhite,
                          title: "Reset",
                          useGradient: false,
                          withShadow: false,
                          withIcon: true,
                          icon: Icon(Icons.edit, color: ColorConstant.shadesWhite),
                          onTap: onRemove,
                          radius: 10,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        flex: 1,
                        child: CustomButton(
                          backgroundColor: ColorConstant.tealBlue,
                          colorText: ColorConstant.shadesWhite,
                          title: value != null ? "Lihat" : "Input",
                          useGradient: false,
                          withShadow: false,
                          withIcon: true,
                          icon: Icon(Icons.draw_rounded, color: ColorConstant.shadesWhite),
                          onTap: () async {
                            final resultTtd = await Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) => CustomSignature(
                                      title: title,
                                      controller: controller,
                                      result: result,
                                      onRemove: onRemove,
                                      readOnly: false,
                                      value: value,
                                      view: value != null ? true : false,
                                    ),
                                transitionsBuilder: (
                                  context,
                                  animation,
                                  secondaryAnimation,
                                  child,
                                ) {
                                  const begin = Offset(0.0, 1.0); // Start from bottom
                                  const end = Offset.zero; // End at the center
                                  const curve = Curves.ease;

                                  var tween = Tween(
                                    begin: begin,
                                    end: end,
                                  ).chain(CurveTween(curve: curve));
                                  var offsetAnimation = animation.drive(tween);

                                  return SlideTransition(position: offsetAnimation, child: child);
                                },
                                transitionDuration: Duration(milliseconds: 300),
                              ),
                            );
                            result(resultTtd);
                            field.didChange(resultTtd);
                          },
                          radius: 10,
                        ),
                      ),
                    ],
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
          ),
        );
      },
    );
  }

  Widget _buildImagePreview(BuildContext context, FormFieldState field) {
    dynamic image = value;
    if (value == null) {
      //sudah di submit
      return Center(
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            color: ColorConstant.navyBlue,
            dashPattern: [10, 5],
            radius: Radius.circular(6.0),
          ),
          child: Icon(Icons.camera_enhance_outlined, size: 65, color: ColorConstant.navyBlue),
        ),
      );
    } else {
      return Center(
        child: Container(
          width: size.width,
          height: size.height * 0.4,
          decoration: BoxDecoration(
            color: ColorConstant.shadesWhite,
            border: Border.all(color: ColorConstant.navyBlue, width: 1.0),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.memory(image, fit: BoxFit.contain),
          ),
        ),
      );
    }
  }
}
