import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '/path.dart';

class InventoryTransferSpContent extends StatelessWidget {
  const InventoryTransferSpContent({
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
                        cubit.searchTransferSp(initMetaSo, search: value);
                      });
                    } else {
                      cubit.searchTransferSp(initMetaSo);
                    }
                  },
                  onFieldSubmitted: (value) {
                    Meta initMetaSo = Meta.empty();

                    if (value.isNotEmpty) {
                      cubit.searchTransferSp(initMetaSo, search: value);
                    } else {
                      cubit.searchTransferSp(initMetaSo);
                    }
                  },
                ),
              ),
              const SizedBox(height: 10),
              (state.data.transferSp == null || state.data.transferSp?.isEmpty == true)
                  ? Center(child: CustomEmptyData(size: size))
                  : Column(
                      children: [
                        Column(
                          children: List.generate(state.data.transferSp?.length ?? 0, (index) {
                            var transferSp = state.data.transferSp![index];
                            return TransferSpComponent(
                              size: size,
                              noDokument: transferSp.noDokument,
                              status: transferSp.status,
                              vendor: transferSp.vendor,
                              servicePoint: transferSp.servicePoint,
                              tglTransfer: transferSp.tglTransfer,
                              jamTransfer: transferSp.jamTransfer,
                              onTap: () {
                                cubit.detailTransferSp(transferSp.id);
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
