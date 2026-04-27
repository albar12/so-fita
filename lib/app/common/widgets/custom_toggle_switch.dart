import 'package:flutter/material.dart';
import '/path.dart';

class CustomToggleSwitch extends StatefulWidget {
  const CustomToggleSwitch({
    super.key,
    required this.initialValue,
    required this.onChanged,
    required this.readOnly,
  });

  final bool initialValue;
  final ValueChanged<bool> onChanged;
  final bool readOnly;

  @override
  State<CustomToggleSwitch> createState() => _CustomToggleSwitchState();
}

class _CustomToggleSwitchState extends State<CustomToggleSwitch> {
  late bool isOn;

  @override
  void initState() {
    super.initState();
    isOn = widget.initialValue;
  }

  void toggleSwitch() {
    if (!widget.readOnly) {
      setState(() {
        isOn = !isOn;
      });
      widget.onChanged(isOn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggleSwitch,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 50,
        height: 28,
        padding: EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isOn ? ColorConstant.royallightBlue : ColorConstant.lightGray,
        ),
        child: AnimatedAlign(
          duration: Duration(milliseconds: 200),
          alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: ColorConstant.shadesWhite,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: ColorConstant.black, blurRadius: 3, offset: Offset(0, 1)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
