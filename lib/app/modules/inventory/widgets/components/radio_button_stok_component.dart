import 'package:flutter/material.dart';
import '/path.dart';

class RadioButtonStokComponent<T> extends StatelessWidget {
  const RadioButtonStokComponent({
    super.key,
    required this.title,
    required this.value,
    required this.data,
    required this.result,
    required this.validator,
  });
  final String title;
  final T? value;
  final List<dynamic>? data;
  final ValueChanged<T> result;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      initialValue: value,
      validator: (value) {
        return validator?.call(value != null ? "valid" : null);
      },
      builder: (field) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 8.0),
          decoration: BoxDecoration(
            color: ColorConstant.shadesWhite,
            border: Border.all(
              color: field.hasError ? ColorConstant.redOrange : ColorConstant.royallightBlue,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(data?.length ?? 0, (index) {
                    return Row(
                      children: [
                        CustomRadioButton<T>(
                          value: value,
                          groupValue: data![index].id,
                          onChanged: (value) {
                            result(value);
                            field.didChange(value);
                          },
                          readOnly: false,
                        ),
                        SizedBox(width: 10),
                        InkWell(
                          onTap: () {
                            result(data![index].id);
                            field.didChange(data![index].id);
                          },
                          child: Text(
                            data![index].name,
                            style: FontFamilyConstant.primaryFont.copyWith(
                              fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                if (field.hasError) ...[
                  SizedBox(height: 10),
                  Text(
                    field.errorText ?? '',
                    style: FontFamilyConstant.primaryFont.copyWith(
                      color: ColorConstant.redOrange,
                      fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
