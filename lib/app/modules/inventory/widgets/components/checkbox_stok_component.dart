import 'package:flutter/material.dart';

import '/path.dart';

class CheckboxStokComponent extends StatelessWidget {
  const CheckboxStokComponent({
    super.key,
    required this.size,
    required this.title,
    required this.value,
    required this.result,
    this.readOnly,
  });

  final Size size;
  final String title;
  final bool value;
  final ValueChanged<bool> result;
  final bool? readOnly;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: ColorConstant.shadesWhite,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CustomCheckbox(
              value: value,
              onChanged: result,
              readOnly: readOnly ?? false,
              color: ColorConstant.navyBlue,
              checkColor: ColorConstant.shadesWhite,
            ),
            SizedBox(width: 30),
            Expanded(
              child: InkWell(
                onTap: () {
                  if (readOnly != true) {
                    result(!value);
                  }
                },
                child: Text(
                  title,
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                    fontWeight: FontWeight.w500,
                    color: ColorConstant.navyBlue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
