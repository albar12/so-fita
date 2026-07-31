import 'package:flutter/material.dart';
import '/path.dart';

class TransferSpComponent extends StatelessWidget {
  const TransferSpComponent({
    super.key,
    required this.size,
    required this.noDokument,
    required this.status,
    required this.vendor,
    required this.servicePoint,
    required this.tglTransfer,
    required this.jamTransfer,
    required this.onTap,
  });
  final Size size;
  final String noDokument;
  final String status;
  final String vendor;
  final String servicePoint;
  final String tglTransfer;
  final String jamTransfer;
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
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset("assets/images/img_batch.png", width: size.width * 0.1),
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
                                "No Dokument",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                noDokument,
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
                                  color: status == "Approve"
                                      ? ColorConstant.oceanGreen
                                      : ColorConstant.taupeGray,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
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
                                vendor,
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
                                "Service Point",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                servicePoint,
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
                                "Tgl Transfer",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                tglTransfer,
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
                                "Jam Transfer",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                jamTransfer,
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
