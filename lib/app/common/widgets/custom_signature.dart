import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:signature/signature.dart';

import '/path.dart';

class CustomSignature extends StatelessWidget {
  const CustomSignature({
    super.key,
    required this.title,
    this.value,
    required this.result,
    required this.controller,
    required this.onRemove,
    required this.readOnly,
    this.view,
  });

  final String title;
  final Uint8List? value;
  final ValueChanged<Uint8List> result;
  final SignatureController controller;
  final VoidCallback onRemove;
  final bool readOnly;
  final bool? view;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: ColorConstant.shadesWhite,
      appBar: AppBar(
        backgroundColor: ColorConstant.navyBlue,
        iconTheme: IconThemeData(color: ColorConstant.shadesWhite),
        title: Text(
          title,
          style: FontFamilyConstant.primaryFont.copyWith(color: ColorConstant.shadesWhite),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 4.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: size.height * 0.75,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorConstant.navyBlue, width: 2.0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child:
                        value != null && value!.isNotEmpty
                            ? Image.memory(value!)
                            : Signature(
                              controller: controller,
                              backgroundColor: ColorConstant.shadesWhite,
                              width: size.width * 0.96,
                              height: size.height * 0.7,
                            ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Visibility(
                    visible: view == true ? false : true,
                    child: Expanded(
                      flex: 1,
                      child: CustomButton(
                        backgroundColor: ColorConstant.redOrange,
                        colorText: ColorConstant.shadesWhite,
                        title: "Reset",
                        onTap: () {
                          controller.clear();
                          onRemove();
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: CustomButton(
                      backgroundColor: ColorConstant.navyBlue,
                      colorText: ColorConstant.shadesWhite,
                      title: view == true ? "Tutup" : "Simpan",
                      onTap: () async {
                        final signatureBytes = await controller.toPngBytes();
                        Navigator.pop(context, signatureBytes);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
