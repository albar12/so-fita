import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '/path.dart';

class CustomDatePicker extends StatelessWidget {
  const CustomDatePicker({
    super.key,
    required this.label,
    this.initialValue,
    required this.onDateSelected,
    required this.readOnly,
  });
  final String label;
  final int? initialValue;
  final ValueChanged<int> onDateSelected;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    if (initialValue != null) {
      DateTime date = DateTime.fromMillisecondsSinceEpoch(initialValue!);
      DateFormat formatter = DateFormat('dd/MM/yyyy');
      controller.text = formatter.format(date);
    }

    return InkWell(
      onTap: () {
        _selectDate(context);
      },
      child: TextFormField(
        style: FontFamilyConstant.primaryFont.copyWith(
          color: ColorConstant.navyBlue,
          fontSize: ScaleSize.getAdjustedFontSize(context, 12),
        ),
        readOnly: true,
        textInputAction: TextInputAction.done,
        controller: controller,
        decoration: InputDecoration(
          hintText: label,
          filled: true,
          fillColor: Theme.of(context).scaffoldBackgroundColor,
          suffixIcon: Padding(
            padding: const EdgeInsets.all(4.0),
            child: InkWell(
              onTap: () {
                _selectDate(context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: ColorConstant.shadesWhite,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: ColorConstant.black.withOpacity(0.08),
                      offset: const Offset(0, 0),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Icon(Icons.calendar_month, color: ColorConstant.navyBlue),
              ),
            ),
          ),
          hintStyle: FontFamilyConstant.primaryFont.copyWith(
            color: ColorConstant.navyBlue,
            fontWeight: FontWeight.w400,
            fontSize: ScaleSize.getAdjustedFontSize(context, 12),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0.0),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0.0),
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0.0),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0.0),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  void _selectDate(BuildContext context) async {
    if (!readOnly) {
      DateTime date =
          initialValue != null
              ? DateTime.fromMillisecondsSinceEpoch(initialValue!)
              : DateTime.now();
      final picked = await showDatePicker(
        context: context,
        initialDate: date,
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
      );
      if (picked != null) {
        onDateSelected(picked.millisecondsSinceEpoch);
      }
    }
  }
}
