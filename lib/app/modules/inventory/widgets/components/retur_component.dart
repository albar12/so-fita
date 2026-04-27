import 'package:flutter/material.dart';
import '/path.dart';

class ReturComponent extends StatelessWidget {
  const ReturComponent({
    super.key,
    required this.size,
    required this.namaBarang,
    required this.namaVendor,
    this.serialNumber,
    required this.merchantName,
    this.idTarikan,
    this.approveCount,
    this.isApprove,
    this.approveCountRetur,
    this.isApproveRetur,
    required this.onTap,
  });
  final Size size;
  final String namaBarang;
  final String namaVendor;
  final String? serialNumber;
  final String merchantName;
  final int? idTarikan;
  final int? approveCount;
  final bool? isApprove;
  final int? approveCountRetur;
  final bool? isApproveRetur;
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
                    SizedBox(height: 10),
                    Text(
                      "Serial Number",
                      textAlign: TextAlign.start,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                        color: ColorConstant.navyBlue,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      serialNumber ?? '-',
                      textAlign: TextAlign.start,
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                        color: ColorConstant.navyBlue,
                      ),
                    ),
                  ],
                ),
              ),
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
                    SizedBox(height: 10),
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
                        color: isApprove == false
                            ? ColorConstant.redOrange
                            : isApprove == true
                            ? ColorConstant.oceanGreen
                            : idTarikan != null && approveCount == 0
                            ? ColorConstant.yellowSea
                            : approveCount! > 0
                            ? ColorConstant.tealBlue
                            : ColorConstant.cyanBlue,
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 16.0),
                        child: Text(
                          isApprove == false
                              ? "Ditolak"
                              : isApprove == true
                              ? "Approved"
                              : idTarikan != null && approveCount == 0
                              ? "Menuggu Approval"
                              : approveCount! > 0
                              ? "Proses Approval"
                              : "Baru",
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
        ),
      ),
    );
  }
}
