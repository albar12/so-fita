import 'package:flutter/material.dart';
import '/path.dart';

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.readOnly,
    this.color,
    this.checkColor,
  });
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool readOnly;
  final Color? color;
  final Color? checkColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!readOnly) {
          onChanged(!value);
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: value ? (color ?? ColorConstant.shadesWhite) : Colors.transparent,
          border: Border.all(color: color ?? ColorConstant.shadesWhite, width: 2),
          borderRadius: BorderRadius.circular(4),
        ),
        child:
            value ? Icon(Icons.check, size: 16, color: checkColor ?? ColorConstant.navyBlue) : null,
      ),
    );
  }
}
