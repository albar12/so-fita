import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '/path.dart';

class CustomTimePicker extends StatelessWidget {
  const CustomTimePicker({
    super.key,
    required this.label,
    required this.initialValue,
    required this.onTimeSelected,
    required this.readOnly,
  });

  final String label;
  final int? initialValue;
  final ValueChanged<int> onTimeSelected;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    if (initialValue != null) {
      DateTime date = DateTime.fromMillisecondsSinceEpoch(initialValue!);
      DateFormat formatter = DateFormat('HH:mm');
      controller.text = formatter.format(date);
    }
    return InkWell(
      onTap: () {
        _selectTime(context);
      },
      child: TextFormField(
        style: FontFamilyConstant.primaryFont.copyWith(
          color: ColorConstant.navyBlue,
          fontSize: ScaleSize.getAdjustedFontSize(context, 12),
        ),
        readOnly: true,
        controller: controller,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(
          hintText: label,
          suffixIcon: IconButton(
            onPressed: () {
              _selectTime(context);
            },
            icon: Icon(Icons.access_time),
          ),
          hintStyle: FontFamilyConstant.primaryFont.copyWith(
            color: ColorConstant.black,
            fontWeight: FontWeight.w400,
            fontSize: ScaleSize.getAdjustedFontSize(context, 12),
          ),
          focusedErrorBorder: UnderlineInputBorder(borderSide: BorderSide(width: 0.5)),
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(width: 0.5)),
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(width: 0.5)),
          errorBorder: UnderlineInputBorder(borderSide: BorderSide(width: 0.5)),
        ),
      ),
    );
  }

  void _selectTime(BuildContext context) async {
    if (!readOnly) {
      TimeOfDay time =
          initialValue != null
              ? TimeOfDay.fromDateTime(DateTime.fromMillisecondsSinceEpoch(initialValue!))
              : TimeOfDay.now();
      final picked = await showTimePicker(context: context, initialTime: time);

      if (picked != null) {
        final nowDate = DateTime.now();
        final selectedDateTime = DateTime(
          nowDate.year,
          nowDate.month,
          nowDate.day,
          picked.hour,
          picked.minute,
        );
        onTimeSelected(selectedDateTime.millisecondsSinceEpoch);
      }
    }
  }
}
