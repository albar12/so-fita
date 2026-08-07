import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '/path.dart';

class InventoryBarangKeluarContent extends StatelessWidget {
  const InventoryBarangKeluarContent({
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
                        cubit.searchBarangKeluar(initMetaSo, search: value);
                      });
                    } else {
                      cubit.searchBarangKeluar(initMetaSo);
                    }
                  },
                  onFieldSubmitted: (value) {
                    Meta initMetaSo = Meta.empty();

                    if (value.isNotEmpty) {
                      cubit.searchBarangKeluar(initMetaSo, search: value);
                    } else {
                      cubit.searchBarangKeluar(initMetaSo);
                    }
                  },
                ),
              ),
              const SizedBox(height: 10),
              (state.data.barangKeluars == null || state.data.barangKeluars?.isEmpty == true)
                  ? Center(child: CustomEmptyData(size: size))
                  : Column(
                      children: [
                        Column(
                          children: List.generate(state.data.barangKeluars?.length ?? 0, (index) {
                            var barangKeluar = state.data.barangKeluars![index];
                            return BarangKeluarComponent(
                              size: size,
                              noDokument: barangKeluar.noDokument,
                              status: barangKeluar.status,
                              vendor: barangKeluar.vendor,
                              servicePoint: barangKeluar.servicePoint,
                              tglKeluar: barangKeluar.tglKeluar,
                              jamKeluar: barangKeluar.jamKeluar,
                              onTap: () {
                                cubit.detailBarangKeluar(barangKeluar.id);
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
