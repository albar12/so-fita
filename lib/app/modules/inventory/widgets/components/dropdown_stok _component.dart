import 'package:flutter/material.dart';
import '/path.dart';

class DropdownStokComponent<T> extends StatelessWidget {
  const DropdownStokComponent({
    super.key,
    required this.size,
    required this.title,
    required this.hintText,
    required this.onItemSelected,
    this.selectedItem,
    this.data,
    required this.validator,
    this.color,
  });
  final Size size;
  final String title;
  final String hintText;
  final ValueChanged<T> onItemSelected; // Callback with dynamic type T
  final String? selectedItem;
  final List<dynamic>? data;
  final String? Function(String?)? validator;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      initialValue: selectedItem,
      validator: (value) {
        return validator?.call(value?.isNotEmpty == true ? "valid" : null);
      },
      builder: (field) {
        return InkWell(
          onTap: () async {
            // Example data, this could be dynamic based on your use case
            var dataMap = [
              {"name": "data 1", "value": "1"},
              {"name": "zata 2", "value": "2"},
              {"name": "xata 3", "value": "3"},
            ];

            final result = await Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder:
                    (context, animation, secondaryAnimation) =>
                        CustomDropdown(title: title, data: data ?? dataMap),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  const begin = Offset(0.0, 1.0); // Start from bottom
                  const end = Offset.zero; // End at the center
                  const curve = Curves.ease;

                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  var offsetAnimation = animation.drive(tween);

                  return SlideTransition(position: offsetAnimation, child: child);
                },
                transitionDuration: Duration(milliseconds: 300),
              ),
            );

            // Ensure the result is not null and use it
            if (result != null) {
              onItemSelected(result as T);
              field.didChange(result.toString());
            }
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8.0),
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
                    title,
                    style: FontFamilyConstant.primaryFont.copyWith(
                      fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                      fontWeight: FontWeight.w500,
                      color: ColorConstant.navyBlue,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: size.width,
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: ColorConstant.black.withOpacity(0.3)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                flex: 1,
                                child: Text(
                                  selectedItem ?? hintText,
                                  style: FontFamilyConstant.primaryFont.copyWith(
                                    fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                    color: ColorConstant.navyBlue,
                                  ),
                                ),
                              ),
                              Icon(Icons.expand_more, color: ColorConstant.navyBlue),
                            ],
                          ),
                        ],
                      ),
                    ),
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
          ),
        );
      },
    );
  }
}
