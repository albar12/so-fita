import 'dart:async';
import 'package:flutter/material.dart';

import '/path.dart';

class InputTextStokComponent extends StatefulWidget {
  const InputTextStokComponent({
    super.key,
    required this.title,
    required this.hintText,
    this.textInputType,
    this.minLines,
    this.maxLines,
    required this.result,
    this.inputResult,
    required this.controller,
    required this.validator,
    this.color,
    this.readOnly,
  });

  final String title;
  final String hintText;
  final TextInputType? textInputType;
  final int? minLines;
  final int? maxLines;
  final ValueChanged<String> result;
  final String? inputResult;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Color? color;
  final bool? readOnly;

  @override
  State<InputTextStokComponent> createState() => _InputTextStokComponentState();
}

class _InputTextStokComponentState extends State<InputTextStokComponent> {
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    if (widget.inputResult != null) {
      widget.controller.text = widget.inputResult!;
    }

    widget.controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 100), () {
      widget.result(widget.controller.text);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String?>(
      initialValue: widget.inputResult,
      validator: (value) {
        return widget.validator?.call(value != null && value.isNotEmpty ? "valid" : null);
      },
      builder: (field) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 8.0),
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
            padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                    fontWeight: FontWeight.w500,
                    color: ColorConstant.navyBlue,
                  ),
                ),
                TextFormField(
                  readOnly: widget.readOnly ?? false,
                  style: FontFamilyConstant.primaryFont.copyWith(
                    color: ColorConstant.navyBlue,
                    fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                  ),
                  textInputAction: TextInputAction.done,
                  keyboardType: widget.textInputType ?? TextInputType.text,
                  controller: widget.controller,
                  minLines: widget.minLines,
                  maxLines: widget.maxLines,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: FontFamilyConstant.primaryFont.copyWith(
                      color: ColorConstant.navyBlue,
                      fontWeight: FontWeight.w400,
                      fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                    ),
                    filled: true,
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 0.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 0.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 0.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 0.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  onFieldSubmitted: (value) {
                    widget.result(value); // tetap panggil langsung saat submit
                  },
                ),
                if (field.hasError) ...[
                  const SizedBox(height: 10),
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
