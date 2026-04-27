import 'package:flutter/material.dart';

// Import path.dart atau model sesuai kebutuhan
import '/path.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown({super.key, required this.title, required this.data});
  final String title;
  final List<dynamic> data;

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  TextEditingController controller = TextEditingController();
  List<dynamic> filteredData = [];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstant.darkPurple,
        iconTheme: IconThemeData(color: ColorConstant.shadesWhite),
        title: Text(
          widget.title,
          style: FontFamilyConstant.primaryFont.copyWith(color: ColorConstant.shadesWhite),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(65),
          child: Container(
            decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: Container(
                width: size.width,
                height: size.height / 20,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [ColorConstant.taupeGray, ColorConstant.lavenderPurple],
                  ),
                  borderRadius: BorderRadius.circular(20),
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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.search, color: ColorConstant.shadesWhite),
                      SizedBox(width: 10),
                      Expanded(
                        flex: 1,
                        child: TextFormField(
                          style: FontFamilyConstant.primaryFont.copyWith(
                            color: ColorConstant.shadesWhite,
                            fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                          ),
                          textInputAction: TextInputAction.done,
                          controller: controller,
                          decoration: InputDecoration(
                            hintText: "Search",
                            hintStyle: FontFamilyConstant.primaryFont.copyWith(
                              color: ColorConstant.shadesWhite,
                              fontWeight: FontWeight.w400,
                              fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                            ),
                            border: InputBorder.none,
                          ),
                          onChanged: filterList,
                          onFieldSubmitted: filterList,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            children: List.generate(filteredData.length, (index) {
              return item(filteredData[index], size);
            }),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    filteredData = widget.data;
  }

  // Fungsi untuk filter data berdasarkan input search
  void filterList(String query) {
    setState(() {
      filteredData =
          widget.data.where((e) {
            if (e is Map<String, dynamic>) {
              return (e['name']?.toString().toLowerCase() ?? '').contains(query.toLowerCase());
            } else {
              return e.name.toLowerCase().contains(query.toLowerCase());
            }
          }).toList();
    });
  }

  // Fungsi untuk render item berdasarkan data yang diterima
  Widget item(dynamic data, Size size) {
    String? name;

    // Cek tipe data yang diberikan dan sesuaikan
    if (data is Map<String, dynamic>) {
      name = data['name']?.toString();
    } else {
      name = data.name;
    }

    if (name == null) return SizedBox(); // fallback jika name null

    return Column(
      children: [
        InkWell(
          onTap: () {
            if (mounted) Navigator.pop(context, data);
          },
          child: Container(
            decoration: BoxDecoration(
              color: ColorConstant.shadesWhite,
              borderRadius: BorderRadius.circular(20),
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
                children: [
                  CircleAvatar(
                    backgroundColor: ColorConstant.tealBlue,
                    child: Text(
                      name[0].toUpperCase(),
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 16),
                        color: ColorConstant.shadesWhite,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    width: size.width / 1.5,
                    child: Text(
                      name,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 16),
                        color: ColorConstant.navyBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
