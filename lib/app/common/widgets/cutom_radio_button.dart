import 'package:flutter/material.dart';
import '/path.dart';

class CustomRadioButton<T> extends StatelessWidget {
  const CustomRadioButton({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.readOnly,
  });

  final T? value;
  final T groupValue;
  final ValueChanged<T> onChanged;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () {
        if (!readOnly && !isSelected) {
          onChanged(groupValue);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: ColorConstant.black, width: 2),
        ),
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? ColorConstant.black : Colors.transparent,
            ),
          ),
        ),
      ),
    );
  }
}
