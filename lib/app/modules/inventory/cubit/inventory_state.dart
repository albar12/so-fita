part of 'inventory_cubit.dart';

class InventoryStateData extends Equatable {
  final Option<BaseResponseFailure> failure;
  final bool submitRetur;
  final bool updateRetur;
  final bool refreshRetur;
  final bool resetRetur;
  final bool sendRetur;
  final bool submitStok;
  final bool updatePeriferal;
  final bool getSnImages;
  final bool getMachineImages;
  final bool getEquipmentsValue;
  final bool transferSuccess;
  final bool isLogout;
  final bool getStokSuccess;
  final bool successSyncron;
  final bool successGetBatchs;
  final bool successGetDetailBatch;
  final bool enablePullUp;
  final bool successSubmitSo;
  final bool successDetailBarangMasuk;
  final bool successDetailtransferSp;
  final bool successDetailBarangKeluar;
  final bool kelengkapanShow;
  final bool inputSnSuccess;
  final bool viewSnShow;
  final bool viewShow;
  final bool batalSnSuccess;
  final bool editQtySuccess;
  final String? snStatus;
  final String? alasan;
  final String? serialNumber;
  final String? snScanned;
  final StokDataModel? stokDataModel;
  final PeriferalStokModel? periferalStokModel;
  final ReturTypeModel? returTypeModel;
  final ProductModel? productModel;
  final ItemStatusModel? itemStatusModel;
  final MachineEquipmentModel? machineEquipmentModel;
  final ReturModel? retur;
  final TeknisiModel? teknisi;
  final AuthModel? authModel;
  final OtoritasModel? otoritas;
  final BankModel? bank;
  final Meta? metaSo;
  final DataTerimaBarangModel? dataTerimaBarang;
  final BatchUserModel? batchUserModel;
  final ProductModel? productSO;
  final StokOpnameModel? stokOpnameModel;
  final DetailBarangMasukModel? detailBarangMasukModel;
  final SubmitBarangMasukModel? submitBarangMasukModel;
  final DetailTransferSpModel? detailTransferSpModel;
  final SubmitTransferSpModel? submitTransferSpModel;
  final DetailBarangKeluarModel? detailBarangKeluarModel;
  final SubmitBarangKeluarModel? submitBarangKeluarModel;
  final List<PeriferalStokModel>? dataPeriferalStok;
  final List<ReturTypeModel>? dataReturType;
  final List<ProductModel>? product;
  final List<ItemStatusModel>? itemStatus;
  final List<MachineEquipmentModel>? machineEquipment;
  final List<CategoryStokModel>? categoryStok;
  final List<ReturModel>? returs;
  final List<ReturModel>? retursApprove;
  final List<StokDataModel>? stokDataModels;
  final List<SerialNumberStokImagesModel>? serialNumberStokImages;
  final List<MachineStokImagesModel>? equipmentImages;
  final List<TeknisiModel>? dataTeknisi;
  final List<MachineEquipmentModel>? equipments;
  final List<ServicePointModel>? dataServicePoint;
  final List<OtoritasModel>? dataOtoritas;
  final List<VendorModel>? dataVendor;
  final List<BankModel>? dataBank;
  final List<BatchModel>? batchs;
  final List<BarangMasukModel>? barangMasuks;
  final List<KelengkapanProdukModel>? kelengkapanProduk;
  final List<LoadViewSnBarangMasukModel>? loadViewSnBarangMasuk;
  final List<LoadViewBarangMasukModel>? loadViewBarangMasuk;
  final List<TransferSpModel>? transferSp;
  final List<LoadViewSnTransferSpModel>? loadViewSnTransferSp;
  final List<LoadViewTransferSpModel>? loadViewTransferSp;
  final List<BarangKeluarModel>? barangKeluars;
  final List<LoadViewSnBarangKeluarModel>? loadViewSnBarangKeluar;
  final List<LoadViewBarangKeluarModel>? loadViewBarangKeluar;
  final String? latitude;
  final String? longitude;

  const InventoryStateData({
    this.failure = const None(),
    this.submitRetur = false,
    this.updateRetur = false,
    this.refreshRetur = false,
    this.resetRetur = false,
    this.sendRetur = false,
    this.submitStok = false,
    this.updatePeriferal = false,
    this.getSnImages = false,
    this.getMachineImages = false,
    this.getEquipmentsValue = false,
    this.transferSuccess = false,
    this.isLogout = false,
    this.getStokSuccess = false,
    this.successSyncron = false,
    this.successGetBatchs = false,
    this.successGetDetailBatch = false,
    this.enablePullUp = true,
    this.successSubmitSo = false,
    this.successDetailBarangMasuk = false,
    this.successDetailtransferSp = false,
    this.successDetailBarangKeluar = false,
    this.kelengkapanShow = false,
    this.inputSnSuccess = false,
    this.viewSnShow = false,
    this.viewShow = false,
    this.batalSnSuccess = false,
    this.editQtySuccess = false,
    this.snStatus,
    this.alasan,
    this.serialNumber,
    this.snScanned,
    this.stokDataModel,
    this.periferalStokModel,
    this.returTypeModel,
    this.productModel,
    this.itemStatusModel,
    this.machineEquipmentModel,
    this.retur,
    this.teknisi,
    this.authModel,
    this.otoritas,
    this.bank,
    this.metaSo,
    this.dataTerimaBarang,
    this.batchUserModel,
    this.productSO,
    this.stokOpnameModel,
    this.detailBarangMasukModel,
    this.submitBarangMasukModel,
    this.detailTransferSpModel,
    this.submitTransferSpModel,
    this.detailBarangKeluarModel,
    this.submitBarangKeluarModel,
    this.dataPeriferalStok,
    this.dataReturType,
    this.product,
    this.itemStatus,
    this.machineEquipment,
    this.categoryStok,
    this.returs,
    this.retursApprove,
    this.stokDataModels,
    this.serialNumberStokImages,
    this.equipmentImages,
    this.dataTeknisi,
    this.equipments,
    this.dataServicePoint,
    this.dataOtoritas,
    this.dataVendor,
    this.dataBank,
    this.batchs,
    this.barangMasuks,
    this.kelengkapanProduk,
    this.loadViewSnBarangMasuk,
    this.loadViewBarangMasuk,
    this.transferSp,
    this.loadViewSnTransferSp,
    this.loadViewTransferSp,
    this.barangKeluars,
    this.loadViewSnBarangKeluar,
    this.loadViewBarangKeluar,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
    failure,
    submitRetur,
    updateRetur,
    resetRetur,
    sendRetur,
    submitStok,
    updatePeriferal,
    getSnImages,
    getMachineImages,
    getEquipmentsValue,
    transferSuccess,
    isLogout,
    getStokSuccess,
    successSyncron,
    successGetBatchs,
    successGetDetailBatch,
    enablePullUp,
    successSubmitSo,
    successDetailBarangMasuk,
    successDetailtransferSp,
    successDetailBarangKeluar,
    kelengkapanShow,
    inputSnSuccess,
    viewSnShow,
    viewShow,
    batalSnSuccess,
    editQtySuccess,
    snStatus,
    alasan,
    serialNumber,
    snScanned,
    stokDataModel,
    periferalStokModel,
    returTypeModel,
    productModel,
    itemStatusModel,
    machineEquipmentModel,
    retur,
    teknisi,
    authModel,
    otoritas,
    bank,
    metaSo,
    dataTerimaBarang,
    batchUserModel,
    productSO,
    stokOpnameModel,
    detailBarangMasukModel,
    submitBarangMasukModel,
    detailTransferSpModel,
    submitTransferSpModel,
    detailBarangKeluarModel,
    submitBarangKeluarModel,
    dataPeriferalStok,
    dataReturType,
    product,
    itemStatus,
    machineEquipment,
    categoryStok,
    returs,
    retursApprove,
    stokDataModels,
    serialNumberStokImages,
    equipmentImages,
    dataTeknisi,
    equipments,
    dataServicePoint,
    dataOtoritas,
    dataVendor,
    dataBank,
    batchs,
    barangMasuks,
    kelengkapanProduk,
    loadViewSnBarangMasuk,
    loadViewBarangMasuk,
    transferSp,
    loadViewSnTransferSp,
    loadViewTransferSp,
    barangKeluars,
    loadViewSnBarangKeluar,
    loadViewBarangKeluar,
    latitude,
    longitude,
  ];

  InventoryStateData copyWith({
    Option<BaseResponseFailure>? failure,
    bool? submitRetur,
    bool? updateRetur,
    bool? refreshRetur,
    bool? resetRetur,
    bool? sendRetur,
    bool? submitStok,
    bool? updatePeriferal,
    bool? getSnImages,
    bool? getMachineImages,
    bool? getEquipmentsValue,
    bool? transferSuccess,
    bool? isLogout,
    bool? getStokSuccess,
    bool? successSyncron,
    bool? successGetBatchs,
    bool? successGetDetailBatch,
    bool? enablePullUp,
    bool? successSubmitSo,
    bool? successDetailBarangMasuk,
    bool? successDetailtransferSp,
    bool? successDetailBarangKeluar,
    bool? kelengkapanShow,
    bool? inputSnSuccess,
    bool? viewSnShow,
    bool? viewShow,
    bool? batalSnSuccess,
    bool? editQtySuccess,
    String? snStatus,
    String? alasan,
    String? serialNumber,
    String? snScanned,
    StokDataModel? stokDataModel,
    PeriferalStokModel? periferalStokModel,
    ReturTypeModel? returTypeModel,
    ProductModel? productModel,
    ItemStatusModel? itemStatusModel,
    MachineEquipmentModel? machineEquipmentModel,
    ReturModel? retur,
    TeknisiModel? teknisi,
    AuthModel? authModel,
    OtoritasModel? otoritas,
    BankModel? bank,
    Meta? metaSo,
    DataTerimaBarangModel? dataTerimaBarang,
    BatchUserModel? batchUserModel,
    ProductModel? productSO,
    StokOpnameModel? stokOpnameModel,
    DetailBarangMasukModel? detailBarangMasukModel,
    SubmitBarangMasukModel? submitBarangMasukModel,
    DetailTransferSpModel? detailTransferSpModel,
    SubmitTransferSpModel? submitTransferSpModel,
    DetailBarangKeluarModel? detailBarangKeluarModel,
    SubmitBarangKeluarModel? submitBarangKeluarModel,
    List<PeriferalStokModel>? dataPeriferalStok,
    List<ReturTypeModel>? dataReturType,
    List<ProductModel>? product,
    List<ItemStatusModel>? itemStatus,
    List<MachineEquipmentModel>? machineEquipment,
    List<CategoryStokModel>? categoryStok,
    List<ReturModel>? returs,
    List<ReturModel>? retursApprove,
    List<StokDataModel>? stokDataModels,
    List<SerialNumberStokImagesModel>? serialNumberStokImages,
    List<MachineStokImagesModel>? equipmentImages,
    List<TeknisiModel>? dataTeknisi,
    List<MachineEquipmentModel>? equipments,
    List<ServicePointModel>? dataServicePoint,
    List<OtoritasModel>? dataOtoritas,
    List<VendorModel>? dataVendor,
    List<BankModel>? dataBank,
    List<BatchModel>? batchs,
    List<BarangMasukModel>? barangMasuks,
    List<KelengkapanProdukModel>? kelengkapanProduk,
    List<LoadViewSnBarangMasukModel>? loadViewSnBarangMasuk,
    List<LoadViewBarangMasukModel>? loadViewBarangMasuk,
    List<TransferSpModel>? transferSp,
    List<LoadViewSnTransferSpModel>? loadViewSnTransferSp,
    List<LoadViewTransferSpModel>? loadViewTransferSp,
    List<BarangKeluarModel>? barangKeluars,
    List<LoadViewSnBarangKeluarModel>? loadViewSnBarangKeluar,
    List<LoadViewBarangKeluarModel>? loadViewBarangKeluar,
    String? latitude,
    String? longitude,
  }) {
    return InventoryStateData(
      failure: failure ?? this.failure,
      submitRetur: submitRetur ?? this.submitRetur,
      updateRetur: updateRetur ?? this.updateRetur,
      refreshRetur: refreshRetur ?? this.refreshRetur,
      resetRetur: resetRetur ?? this.resetRetur,
      sendRetur: sendRetur ?? this.sendRetur,
      submitStok: submitStok ?? this.submitStok,
      updatePeriferal: updatePeriferal ?? this.updatePeriferal,
      getSnImages: getSnImages ?? this.getSnImages,
      getEquipmentsValue: getEquipmentsValue ?? this.getEquipmentsValue,
      transferSuccess: transferSuccess ?? this.transferSuccess,
      isLogout: isLogout ?? this.isLogout,
      getStokSuccess: getStokSuccess ?? this.getStokSuccess,
      successSyncron: successSyncron ?? this.successSyncron,
      successGetBatchs: successGetBatchs ?? this.successGetBatchs,
      successGetDetailBatch: successGetDetailBatch ?? this.successGetDetailBatch,
      enablePullUp: enablePullUp ?? this.enablePullUp,
      successSubmitSo: successSubmitSo ?? this.successSubmitSo,
      successDetailBarangMasuk: successDetailBarangMasuk ?? this.successDetailBarangMasuk,
      successDetailtransferSp: successDetailtransferSp ?? this.successDetailtransferSp,
      successDetailBarangKeluar: successDetailBarangKeluar ?? this.successDetailBarangKeluar,
      kelengkapanShow: kelengkapanShow ?? this.kelengkapanShow,
      inputSnSuccess: inputSnSuccess ?? this.inputSnSuccess,
      viewSnShow: viewSnShow ?? this.viewSnShow,
      viewShow: viewShow ?? this.viewShow,
      batalSnSuccess: batalSnSuccess ?? this.batalSnSuccess,
      editQtySuccess: editQtySuccess ?? this.editQtySuccess,
      snStatus: snStatus ?? this.snStatus,
      getMachineImages: getMachineImages ?? this.getMachineImages,
      alasan: alasan ?? this.alasan,
      serialNumber: serialNumber ?? this.serialNumber,
      snScanned: snScanned ?? this.snScanned,
      stokDataModel: stokDataModel ?? this.stokDataModel,
      periferalStokModel: periferalStokModel ?? this.periferalStokModel,
      returTypeModel: returTypeModel ?? this.returTypeModel,
      productModel: productModel ?? this.productModel,
      itemStatusModel: itemStatusModel ?? this.itemStatusModel,
      machineEquipmentModel: machineEquipmentModel ?? this.machineEquipmentModel,
      retur: retur ?? this.retur,
      teknisi: teknisi ?? this.teknisi,
      authModel: authModel ?? this.authModel,
      otoritas: otoritas ?? this.otoritas,
      bank: bank ?? this.bank,
      metaSo: metaSo ?? this.metaSo,
      dataTerimaBarang: dataTerimaBarang ?? this.dataTerimaBarang,
      batchUserModel: batchUserModel ?? this.batchUserModel,
      productSO: productSO ?? this.productSO,
      stokOpnameModel: stokOpnameModel ?? this.stokOpnameModel,
      detailBarangMasukModel: detailBarangMasukModel ?? this.detailBarangMasukModel,
      submitBarangMasukModel: submitBarangMasukModel ?? this.submitBarangMasukModel,
      detailTransferSpModel: detailTransferSpModel ?? this.detailTransferSpModel,
      submitTransferSpModel: submitTransferSpModel ?? this.submitTransferSpModel,
      detailBarangKeluarModel: detailBarangKeluarModel ?? this.detailBarangKeluarModel,
      submitBarangKeluarModel: submitBarangKeluarModel ?? this.submitBarangKeluarModel,
      dataPeriferalStok: dataPeriferalStok ?? this.dataPeriferalStok,
      dataReturType: dataReturType ?? this.dataReturType,
      product: product ?? this.product,
      itemStatus: itemStatus ?? this.itemStatus,
      machineEquipment: machineEquipment ?? this.machineEquipment,
      categoryStok: categoryStok ?? this.categoryStok,
      returs: returs ?? this.returs,
      retursApprove: retursApprove ?? this.retursApprove,
      stokDataModels: stokDataModels ?? this.stokDataModels,
      serialNumberStokImages: serialNumberStokImages ?? this.serialNumberStokImages,
      equipmentImages: equipmentImages ?? this.equipmentImages,
      dataTeknisi: dataTeknisi ?? this.dataTeknisi,
      equipments: equipments ?? this.equipments,
      dataServicePoint: dataServicePoint ?? this.dataServicePoint,
      dataOtoritas: dataOtoritas ?? this.dataOtoritas,
      dataVendor: dataVendor ?? this.dataVendor,
      dataBank: dataBank ?? this.dataBank,
      batchs: batchs ?? this.batchs,
      barangMasuks: barangMasuks ?? this.barangMasuks,
      kelengkapanProduk: kelengkapanProduk ?? this.kelengkapanProduk,
      loadViewSnBarangMasuk: loadViewSnBarangMasuk ?? this.loadViewSnBarangMasuk,
      loadViewBarangMasuk: loadViewBarangMasuk ?? this.loadViewBarangMasuk,
      transferSp: transferSp ?? this.transferSp,
      loadViewSnTransferSp: loadViewSnTransferSp ?? this.loadViewSnTransferSp,
      loadViewTransferSp: loadViewTransferSp ?? this.loadViewTransferSp,
      barangKeluars: barangKeluars ?? this.barangKeluars,
      loadViewSnBarangKeluar: loadViewSnBarangKeluar ?? this.loadViewSnBarangKeluar,
      loadViewBarangKeluar: loadViewBarangKeluar ?? this.loadViewBarangKeluar,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  @override
  String toString() => 'InventoryStateData(failure: $failure)';
}

sealed class InventoryState extends Equatable {
  final InventoryStateData data;
  const InventoryState(this.data);

  @override
  List<Object> get props => [data];
}

final class InventoryInitial extends InventoryState {
  const InventoryInitial() : super(const InventoryStateData());
}

final class InventoryLoading extends InventoryState {
  const InventoryLoading(super.data);
}

final class InventoryLoaded extends InventoryState {
  const InventoryLoaded(super.data);
}

final class InventoryFailure extends InventoryState {
  const InventoryFailure(super.data);
}

final class InventoryProcessing extends InventoryState {
  const InventoryProcessing(super.data);
}

final class InventoryUpdateTarikan extends InventoryState {
  const InventoryUpdateTarikan(super.data);
}

final class InventoryUpdateFailure extends InventoryState {
  const InventoryUpdateFailure(super.data);
}

final class InventoryLoadBatch extends InventoryState {
  const InventoryLoadBatch(super.data);
}

final class InventoryBatchProcess extends InventoryState {
  const InventoryBatchProcess(super.data);
}

final class InventorySoUpdate extends InventoryState {
  const InventorySoUpdate(super.data);
}

final class InventoryDetailProcess extends InventoryState {
  const InventoryDetailProcess(super.data);
}
