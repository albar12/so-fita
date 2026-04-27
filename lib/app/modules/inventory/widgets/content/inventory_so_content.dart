import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '/path.dart';

class InventorySoContent extends StatelessWidget {
  const InventorySoContent({
    super.key,
    required this.state,
    required this.cubit,
    required this.refreshController,
    required this.onRefresh,
    required this.onLoading,
  });

  final InventoryState state;
  final InventoryCubit cubit;
  final RefreshController refreshController;
  final VoidCallback? onRefresh;
  final VoidCallback? onLoading;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
      child: SmartRefresher(
        controller: refreshController,
        onRefresh: onRefresh,
        onLoading: onLoading,
        enablePullUp: state.data.enablePullUp,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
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
                child: TextFormField(
                  style: FontFamilyConstant.primaryFont.copyWith(
                    color: ColorConstant.shadesWhite,
                    fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                  ),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: ColorConstant.shadesWhite),
                    border: InputBorder.none,
                    hintText: "Search",
                    hintStyle: FontFamilyConstant.primaryFont.copyWith(
                      color: ColorConstant.shadesWhite,
                      fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                    ),
                  ),
                  onChanged: (value) {
                    Meta initMetaSo = Meta.empty();

                    if (value.isNotEmpty) {
                      Future.delayed(const Duration(milliseconds: 500), () {
                        cubit.searchBatchsSO(initMetaSo, search: value);
                      });
                    } else {
                      cubit.searchBatchsSO(initMetaSo);
                    }
                  },
                  onFieldSubmitted: (value) {
                    Meta initMetaSo = Meta.empty();

                    if (value.isNotEmpty) {
                      cubit.searchBatchsSO(initMetaSo, search: value);
                    } else {
                      cubit.searchBatchsSO(initMetaSo);
                    }
                  },
                ),
              ),
              const SizedBox(height: 10),
              (state.data.batchs == null || state.data.batchs?.isEmpty == true)
                  ? Center(child: CustomEmptyData(size: size))
                  : Column(
                    children: [
                      Column(
                        children: List.generate(state.data.batchs?.length ?? 0, (index) {
                          var batch = state.data.batchs![index];
                          var vendor =
                              state.data.dataVendor?.where((e) => e.id == batch.vendorId).first;
                          var servicePoint =
                              state.data.dataServicePoint?.where((e) => e.id == batch.spId).first;

                          DateTime dateStart = DateTime.fromMillisecondsSinceEpoch(
                            batch.startDate * 1000,
                          );
                          String startDate = DateFormat('dd MMM yyyy').format(dateStart);

                          DateTime dateEnd = DateTime.fromMillisecondsSinceEpoch(
                            batch.endDate * 1000,
                          );
                          String endDate = DateFormat('dd MMM yyyy').format(dateEnd);
                          return BatchComponent(
                            size: size,
                            noBatch: batch.noBatch,
                            batch: batch.batch,
                            vendor: vendor?.name ?? '-',
                            servicePoint: servicePoint?.name ?? '-',
                            startDate: startDate,
                            endDate: endDate,
                            onTap: () {
                              context.loaderOverlay.show();
                              cubit.detailBatchSO(batch.id);
                            },
                          );
                        }),
                      ),
                      if (state is InventoryLoadBatch) ...[
                        SizedBox(height: 10),
                        CustomLoadingAnimation(colorLoading: ColorConstant.navyBlue),
                      ],
                    ],
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
