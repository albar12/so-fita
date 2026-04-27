import 'package:flutter/material.dart';
import '/path.dart';

class BatchComponent extends StatelessWidget {
  const BatchComponent({
    super.key,
    required this.size,
    required this.noBatch,
    required this.batch,
    required this.vendor,
    required this.servicePoint,
    required this.startDate,
    required this.endDate,
    required this.onTap,
  });
  final Size size;
  final String noBatch;
  final String batch;
  final String vendor;
  final String servicePoint;
  final String startDate;
  final String endDate;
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
                                "No Batch",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                noBatch,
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
                                "Nama Batch",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                batch,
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
                                "Tgl Mulai",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                startDate,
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
                                "Tgl Selesai",
                                textAlign: TextAlign.start,
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.navyBlue,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                endDate,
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
