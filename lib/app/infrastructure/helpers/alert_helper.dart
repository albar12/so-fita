import 'package:flutter/material.dart';
import '/path.dart';

class AlertHelper {
  /// Menampilkan dialog jika GPS mati atau izin lokasi tidak aktif
  static void errorDialog(BuildContext context, String title, String desc) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                decoration: BoxDecoration(
                  color: ColorConstant.navyBlue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                        color: ColorConstant.shadesWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      desc,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        color: ColorConstant.shadesWhite,
                        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD32F2F), // merah
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "OK",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          color: ColorConstant.shadesWhite,
                          fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: -40,
                child: CircleAvatar(
                  backgroundColor: ColorConstant.scarlet, // merah
                  radius: 35,
                  child: Icon(Icons.close, color: ColorConstant.shadesWhite, size: 40),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void confirmDialog(
    BuildContext context,
    String title,
    String desc, {
    required VoidCallback onTap,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                decoration: BoxDecoration(
                  color: ColorConstant.navyBlue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                        color: ColorConstant.shadesWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      desc,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        color: ColorConstant.shadesWhite,
                        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstant.scarlet, // merah
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              "Cancel",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color: ColorConstant.shadesWhite,
                                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstant.shadesWhite, // merah
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                            ),
                            onPressed: onTap,
                            child: Text(
                              "OK",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color: ColorConstant.navyBlue,
                                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                top: -40,
                child: CircleAvatar(
                  backgroundColor: ColorConstant.scarlet, // merah
                  radius: 35,
                  child: Icon(Icons.question_mark, color: ColorConstant.shadesWhite, size: 40),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void informationDialog(
    BuildContext context,
    String title,
    String desc, {
    required VoidCallback onTap,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                decoration: BoxDecoration(
                  color: ColorConstant.navyBlue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                        color: ColorConstant.shadesWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      desc,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        color: ColorConstant.shadesWhite,
                        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstant.scarlet, // merah
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              "Cancel",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color: ColorConstant.shadesWhite,
                                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstant.shadesWhite, // merah
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                            ),
                            onPressed: onTap,
                            child: Text(
                              "OK",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color: ColorConstant.navyBlue,
                                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                top: -40,
                child: CircleAvatar(
                  backgroundColor: ColorConstant.scarlet, // merah
                  radius: 35,
                  child: Icon(Icons.info, color: ColorConstant.shadesWhite, size: 40),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void successDialog(
    BuildContext context,
    String title,
    String desc, {
    required VoidCallback onTap,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                decoration: BoxDecoration(
                  color: ColorConstant.navyBlue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                        color: ColorConstant.shadesWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      desc,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        color: ColorConstant.shadesWhite,
                        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstant.scarlet, // merah
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              "Cancel",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color: ColorConstant.shadesWhite,
                                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorConstant.shadesWhite, // merah
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                            ),
                            onPressed: onTap,
                            child: Text(
                              "OK",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color: ColorConstant.navyBlue,
                                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                top: -40,
                child: CircleAvatar(
                  backgroundColor: ColorConstant.scarlet, // merah
                  radius: 35,
                  child: Icon(Icons.check, color: ColorConstant.shadesWhite, size: 40),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
