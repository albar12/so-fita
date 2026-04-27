import 'package:flutter/material.dart';

import '/path.dart';

class JobStatusComponent extends StatelessWidget {
  const JobStatusComponent({
    super.key,
    required this.title,
    required this.total,
    required this.size,
    required this.icon,
  });

  final String title;
  final String total;
  final Size size;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width * 0.3,
      height: size.height * 0.09,
      decoration: BoxDecoration(
        color: ColorConstant.shadesWhite,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        border: Border(left: BorderSide(color: ColorConstant.navyBlue, width: 4.0)),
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
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
        child: item(context),
      ),
    );
  }

  Widget item(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(color: ColorConstant.tealBlue, shape: BoxShape.circle),
              child: Padding(padding: const EdgeInsets.all(8.0), child: icon),
            ),
            SizedBox(width: 10),
            Text(
              total,
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                color: ColorConstant.navyBlue,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                color: ColorConstant.navyBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
