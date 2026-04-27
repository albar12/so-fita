import 'package:flutter/material.dart';

import '/path.dart';

class JobChartComponent<T> extends StatelessWidget {
  const JobChartComponent({super.key, required this.title, required this.data, required this.size});

  final String title;
  final List<ChartItemsModel> data;
  final Size size;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        width: size.width,
        height: size.height / 2.8,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ColorConstant.navyBlue, ColorConstant.mediumGray],
          ),
          borderRadius: const BorderRadius.all(Radius.circular(12)),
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
                title,
                style: FontFamilyConstant.primaryFont.copyWith(
                  fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                  color: ColorConstant.shadesWhite,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: data.map((item) => _item(context, item)).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, ChartItemsModel data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double parentHeight = constraints.maxHeight.isFinite ? constraints.maxHeight : 100;
        double barHeight = (data.percentage / 100) * parentHeight;

        // Jika persentase 100%, batasi maksimal 90% dari parentHeight
        if (data.percentage >= 80) {
          barHeight = parentHeight * 0.6;
        }

        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "${data.percentage}%",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                color: ColorConstant.shadesWhite,
              ),
            ),
            Container(
              margin: const EdgeInsets.all(10),
              width: MediaQuery.of(context).size.width / 8.9,
              height: barHeight, // Gunakan tinggi yang sudah dibatasi
              decoration: BoxDecoration(
                color: ColorConstant.shadesWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border(top: BorderSide(color: ColorConstant.shadesWhite, width: 2.0)),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              data.status,
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                color: ColorConstant.shadesWhite,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}
