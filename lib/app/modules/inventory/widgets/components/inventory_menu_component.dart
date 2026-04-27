import 'package:flutter/material.dart';
import '/path.dart';

class InventoryMenuComponent extends StatelessWidget {
  const InventoryMenuComponent({
    super.key,
    required this.size,
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
  });
  final Size size;
  final String title;
  final String description;
  final Widget icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: ColorConstant.shadesWhite,
          borderRadius: BorderRadius.circular(15.0),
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
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: icon),
              SizedBox(width: 10),
              Container(width: 1, height: 100, color: ColorConstant.navyBlue),
              SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                        color: ColorConstant.navyBlue,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                        color: ColorConstant.navyBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
