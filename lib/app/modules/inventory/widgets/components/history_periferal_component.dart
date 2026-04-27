import 'package:flutter/material.dart';
import '/path.dart';

class HistoryPeriferalComponent extends StatelessWidget {
  const HistoryPeriferalComponent({
    super.key,
    required this.size,
    required this.namaBarang,
    required this.namaVendor,
    required this.qty,
    required this.status,
    required this.onTap,
  });
  final Size size;
  final String namaBarang;
  final String namaVendor;
  final int qty;
  final String status;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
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
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset("assets/images/img_inventory_list.png", width: size.width * 0.1),
              SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Nama Barang",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                namaBarang,
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Vendor",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                namaVendor,
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Jumlah",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                qty.toString(),
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Status",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: status == 'Baru'
                                      ? ColorConstant.oceanGreen
                                      : status == 'Proses Retur'
                                      ? ColorConstant.yellowSea
                                      : ColorConstant.tealBlue,
                                  borderRadius: BorderRadius.circular(15.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2.0,
                                    horizontal: 16.0,
                                  ),
                                  child: Text(
                                    status,
                                    textAlign: TextAlign.start,
                                    style: FontFamilyConstant.primaryFont.copyWith(
                                      fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                      color: ColorConstant.shadesWhite,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
