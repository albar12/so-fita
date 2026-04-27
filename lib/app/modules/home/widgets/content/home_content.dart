import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '/path.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({
    super.key,
    required this.state,
    required this.cubit,
    required this.refreshController,
    required this.onRefresh,
    required this.lastSync,
    required this.placeHolder,
  });

  final HomeState state;
  final HomeCubit cubit;
  final RefreshController refreshController;
  final VoidCallback? onRefresh;
  final String lastSync;
  final HomeModel placeHolder;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SmartRefresher(
      onRefresh: onRefresh,
      controller: refreshController,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: 500,
              decoration: BoxDecoration(
                color: ColorConstant.darkPurple,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15.0),
                  bottomRight: Radius.circular(15.0),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome Back!",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                fontSize: ScaleSize.getAdjustedFontSize(context, 18),
                                fontWeight: FontWeight.bold,
                                color: ColorConstant.shadesWhite,
                              ),
                            ),
                            SizedBox(height: 10),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                text: 'Hi, ',
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                  color: ColorConstant.shadesWhite,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: state.data.authModel?.nama ?? '',
                                    style: FontFamilyConstant.primaryFont.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: ColorConstant.tealBlue,
                                      fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 10),
                        Column(
                          children: [
                            InkWell(
                              onTap: () async {},
                              child: Row(
                                children: [
                                  Text(
                                    "Tap to refresh",
                                    style: FontFamilyConstant.primaryFont.copyWith(
                                      fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                      color: ColorConstant.shadesWhite,
                                    ),
                                  ),
                                  Icon(Icons.sync, color: ColorConstant.shadesWhite),
                                ],
                              ),
                            ),
                            Text(
                              "Last Sync : $lastSync",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                                color: ColorConstant.shadesWhite,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
              margin: EdgeInsets.symmetric(horizontal: 16.0),
              width: size.width,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    JobStatusComponent(
                      size: size,
                      title: "RECEIVED",
                      total:
                          state.data.homeModel?.received.toString() ??
                          placeHolder.received.toString(),
                      icon: Icon(Icons.download, color: ColorConstant.shadesWhite, size: 15),
                    ),
                    SizedBox(width: 10),
                    JobStatusComponent(
                      size: size,
                      title: "DONE",
                      total: state.data.homeModel?.done.toString() ?? placeHolder.done.toString(),
                      icon: Icon(Icons.done, color: ColorConstant.shadesWhite, size: 15),
                    ),
                    SizedBox(width: 10),
                    JobStatusComponent(
                      size: size,
                      title: "OUT STANDING",
                      total:
                          state.data.homeModel?.outStanding.toString() ??
                          placeHolder.outStanding.toString(),
                      icon: Icon(Icons.hourglass_empty, color: ColorConstant.shadesWhite, size: 15),
                    ),
                    SizedBox(width: 10),
                    JobStatusComponent(
                      size: size,
                      title: "TUNDA",
                      total: state.data.homeModel?.tunda.toString() ?? placeHolder.tunda.toString(),
                      icon: Icon(Icons.assignment, color: ColorConstant.shadesWhite, size: 15),
                    ),
                    SizedBox(width: 10),
                    JobStatusComponent(
                      size: size,
                      title: "OUT SLA",
                      total:
                          state.data.homeModel?.outSla.toString() ?? placeHolder.outSla.toString(),
                      icon: Icon(Icons.logout, color: ColorConstant.shadesWhite, size: 15),
                    ),
                    SizedBox(width: 10),
                    JobStatusComponent(
                      size: size,
                      title: "IN SLA",
                      total: state.data.homeModel?.inSla.toString() ?? placeHolder.inSla.toString(),
                      icon: Icon(Icons.login, color: ColorConstant.shadesWhite, size: 15),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(),
              width: size.width,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                child: Column(
                  children: [
                    Column(
                      children: List.generate(
                        (state.data.homeModel?.chartModel ?? placeHolder.chartModel).length,
                        (index) {
                          final ChartModel chart =
                              state.data.homeModel?.chartModel[index] ??
                              placeHolder.chartModel[index];

                          return Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: ColorConstant.shadesWhite,
                                  borderRadius: BorderRadius.circular(15),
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
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // ✅ title chart
                                      Text(
                                        chart.title,
                                        style: FontFamilyConstant.primaryFont.copyWith(
                                          fontSize: ScaleSize.getAdjustedFontSize(context, 16),
                                          fontWeight: FontWeight.w700,
                                          color: ColorConstant.navyBlue,
                                        ),
                                      ),

                                      SizedBox(height: 10),

                                      // ✅ chart
                                      SfCartesianChart(
                                        plotAreaBorderWidth: 0,
                                        primaryXAxis: CategoryAxis(
                                          // Menghilangkan garis grid vertikal
                                          majorGridLines: const MajorGridLines(width: 0),
                                          // Menghilangkan garis horizontal di bawah (axis line)
                                          axisLine: const AxisLine(width: 0),
                                          // Menghilangkan garis kecil (titik potong) di dekat teks label
                                          majorTickLines: const MajorTickLines(size: 0),
                                          labelStyle: FontFamilyConstant.primaryFont.copyWith(
                                            color: ColorConstant
                                                .navyBlue, // Ganti dengan warna yang diinginkan
                                            fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        primaryYAxis: NumericAxis(
                                          // Menghilangkan garis grid horizontal
                                          // majorGridLines: const MajorGridLines(width: 0),
                                          // Menghilangkan garis vertikal di samping (axis line)
                                          // axisLine: const AxisLine(width: 0),
                                          // Menghilangkan angka-angka di sumbu Y jika tidak diperlukan
                                          // (opsional, hapus baris di bawah jika angka Y tetap ingin muncul)
                                          maximum: 100.0,
                                          labelStyle: FontFamilyConstant.primaryFont.copyWith(
                                            color: ColorConstant
                                                .navyBlue, // Ganti dengan warna yang diinginkan
                                            fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                            fontWeight: FontWeight.w500,
                                          ),
                                          isVisible: true,
                                        ),
                                        series: <CartesianSeries>[
                                          ColumnSeries<ChartItemsModel, String>(
                                            dataSource: chart.items,

                                            xValueMapper: (data, _) => data.status,
                                            yValueMapper: (data, _) => data.percentage.toDouble(),

                                            color: ColorConstant.tealBlue,
                                            borderRadius: BorderRadius.circular(8),
                                            spacing: 0.2,
                                            width: 0.6,

                                            dataLabelSettings: DataLabelSettings(isVisible: false),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                            ],
                          );
                        },
                      ),
                    ),
                    SizedBox(height: size.height * 0.1),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 // return Column(
                          //   children: [
                          //     JobChartComponent(
                          //       size: size,
                          //       title:
                          //           state.data.homeModel?.chartModel[index].title ??
                          //           placeHolder.chartModel[index].title,
                          //       data:
                          //           state.data.homeModel?.chartModel[index].items ??
                          //           placeHolder.chartModel[index].items,
                          //     ),
                          //     SizedBox(height: 20),
                          //   ],
                          // );