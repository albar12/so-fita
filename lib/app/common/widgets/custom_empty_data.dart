import 'package:flutter/material.dart';
import '/path.dart';

class CustomEmptyData extends StatelessWidget {
  const CustomEmptyData({super.key, required this.size});

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          SizedBox(height: size.height / 10),
          SizedBox(
            width: size.width / 1.5,
            child: Image.asset("assets/images/img_empty_data_ilustration.png"),
          ),
          SizedBox(height: 10),
          Text(
            "Data belum ada",
            textAlign: TextAlign.center,
            style: FontFamilyConstant.primaryFont.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: ScaleSize.getAdjustedFontSize(context, 20),
            ),
          ),
        ],
      ),
    );
  }
}
