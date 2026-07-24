import 'dart:async';

import 'package:flutter/material.dart';

import '/path.dart';

class ScanCardStokComponent extends StatefulWidget {
  const ScanCardStokComponent({
    super.key,
    required this.title,
    required this.hintText,
    this.paramController,
    this.cardScanned,
    required this.result,
    required this.validator,
    this.onSaved,
    this.color,
  });

  final String title;
  final String hintText;
  final TextEditingController? paramController;
  final String? cardScanned;
  final ValueChanged<String> result;
  final ValueChanged<String>? onSaved;
  final String? Function(String?)? validator;
  final Color? color;

  @override
  State<ScanCardStokComponent> createState() => _ScanCardStokComponentState();
}

class _ScanCardStokComponentState extends State<ScanCardStokComponent> {
  late TextEditingController _controller;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller = widget.paramController ?? TextEditingController();

    if (widget.cardScanned != null) {
      _controller.text = widget.cardScanned!;
    }

    _controller.addListener(_onDebounceChange);
  }

  void _onDebounceChange() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 100), () {
      widget.result(_controller.text);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    if (widget.paramController == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(_onDebounceChange);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String?>(
      initialValue: widget.cardScanned,
      validator: (value) {
        return widget.validator?.call(value?.isNotEmpty == true ? "valid" : null);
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
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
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
                const SizedBox(height: 10),
                TextFormField(
                  style: FontFamilyConstant.primaryFont.copyWith(
                    color: ColorConstant.navyBlue,
                    fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                  ),
                  controller: _controller,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: FontFamilyConstant.primaryFont.copyWith(
                      fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                      color: ColorConstant.navyBlue,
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
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: InkWell(
                        onTap: () {
                          _showScanOptions(context, _controller, field);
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
                          child: Icon(Icons.qr_code, color: ColorConstant.navyBlue),
                        ),
                      ),
                    ),
                    errorText: null, // disable built-in errorText
                  ),
                  onChanged: (value) {
                    field.didChange(value); // important for validator!
                    widget.result(value);
                  },
                  onFieldSubmitted: (value) {
                    print("ini jalan engga");
                    print(widget.onSaved != null);

                    if (widget.onSaved != null) {
                      widget.onSaved!(value);
                    }
                  },
                ),
                if (field.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      field.errorText ?? '',
                      style: FontFamilyConstant.primaryFont.copyWith(
                        color: ColorConstant.redOrange,
                        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showScanOptions(
    BuildContext context,
    TextEditingController controller,
    FormFieldState<String?> field,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.qr_code),
                title: Text(
                  'Scan QR Code',
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                  ),
                ),
                onTap: () async {
                  final resultScan = await Navigator.pushAndRemoveUntil(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          QrScanner(isBarcode: false),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        const begin = Offset(0.0, 1.0);
                        const end = Offset.zero;
                        const curve = Curves.ease;
                        final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                        return SlideTransition(position: animation.drive(tween), child: child);
                      },
                      transitionDuration: const Duration(milliseconds: 300),
                    ),
                    (route) => true,
                  );
                  if (resultScan != null) {
                    widget.result(resultScan);
                    controller.text = resultScan;
                    field.didChange(resultScan);
                    Navigator.pop(context);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.barcode_reader),
                title: Text(
                  'Scan Barcode',
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                  ),
                ),
                onTap: () async {
                  final resultScan = await Navigator.pushAndRemoveUntil(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          QrScanner(isBarcode: true),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        const begin = Offset(0.0, 1.0);
                        const end = Offset.zero;
                        const curve = Curves.ease;
                        final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                        return SlideTransition(position: animation.drive(tween), child: child);
                      },
                      transitionDuration: const Duration(milliseconds: 300),
                    ),
                    (route) => true,
                  );
                  if (resultScan != null) {
                    widget.result(resultScan);
                    controller.text = resultScan;
                    field.didChange(resultScan);
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
