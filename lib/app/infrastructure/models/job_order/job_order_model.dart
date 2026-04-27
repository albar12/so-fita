import 'dart:typed_data';

import '/path.dart';

class JobOrderModel {
  final int jobDetailId;
  final int id;
  late int version;
  late int? bankId;
  late int? userId;
  late int? slaTime;
  late int? dueDate;
  late int? thermalAmount;
  late String? noJo;
  late int? servicePoint;
  late int? vendor;
  late int? jobType;
  late String? category; //baru
  late String? joDate; //baru
  late int? status;
  late String? mid;
  late String? tid;
  late String? agenCode;
  late String? merchantName;
  late String? address;
  late String? city;
  late String? province; //baru
  late String? postalCode;
  late String? picAgen;
  late String? telpAgen;
  late String? coordinates;
  late String? picAgs;
  late String? telpAgs;
  late String? noSpk;
  late int? joVisitDate;
  late String? joInformation;
  late String? snEdc;
  late String? snSimcardJo;
  late String? snSamcardJo;
  late bool? isFromPending;
  late ProductModel? edcTypeModel; //dipake
  late String? serialNumber; //dipake
  late EdcCommunicationTypeModel? edcCommunicationTypeModel; //dipake
  late EdcProviderModel? edcProviderModel; //dipake
  late AppVersionModel? appVersion; //dipake
  late String? snSimCard; //dipake
  late String? snSamCard; //dipake
  late String? snIccid; //dipake
  late List<PerangkatEdcJoModel>? perangkatEdc; //dipake
  late List<EdcCheckStandardJoModel>? edcCheckStandard; //dipake
  late List<StandardPhysicalCheckJoModel>? standardPhysicalCheckJo; //dipake
  late List<TransactionTestFiturJoModel>? transactionTestFitur; //dipake
  late List<TransactionTestCasesJoModel>? transactionTestCases; //dipake
  late String? merchantComment; //dipake
  late String? merchantRequest; //dipake
  late List<MerchantImagesModel>? merchantImages; //dipake
  late List<CashierImagesModel>? cashierImages; //dipake
  late List<SalesDraftImagesModel>? salesDraftImages; //dipake
  late List<MachineImagesModel>? machineImages; //dipake
  late List<BastImagesModel>? bastImages; //dipake
  late StatusJobModel? statusJob; //dipake
  late StatusJobCategoryModel? statusJobCategory; //dipake
  late int? visitDate;
  late int? startDate;
  late int? pauseDate;
  late int? resumeDate;
  late int? visitDateEnd;
  late String? picFound; //dipake
  late Uint8List? signature; //dipake
  late bool? isSynced;
  late bool? isSubmited;
  late List<PeriferalModel>? periferals;
  late List<ComponentModel>? components;
  late List<MachineEquipmentJoModel>? machineEquipments; //dipake
  late List<TrainingMaterialsJoModel>? trainingMaterials; //dipake
  late List<EdcFeaturesJoModel>? edcFeatures; //dipake
  late List<SnCardImagesModel>? snEdcImages; //dipake
  late List<PicMerchantImagesModel>? picMerchantImages; //dipake
  late List<AdaptorEdcImagesModel>? adaptorEdcImages; //dipake
  late List<SnSimcardImagesModel>? snSimcardImages; //dipake
  late List<ThermalImagesModel>? thermalImages; //dipake
  late int? transactionDate; //dipake
  late String? note; //dipake
  late String? thermalMerchantStock; //dipake
  late String? latitude;
  late String? longtitude;
  late String? snWithdrawal; //dipake
  late ProductModel? productWithdrawal; //dipake
  late ItemStatusModel? itemStatus; //dipake
  late List<MachineEquipmentJoModel>? equipmentsWithdrawal; //dipake
  late String? nameMerchant; //dipake
  late String? telPic; //dipake
  late List<SerialNumberImagesModel>? serialNumberImages; //dipake
  late List<MachineWithdrawalImagesModel>? machineWithdrawalImages; //dipake
  late Uint8List? signaturePic; //dipake
  late List<VideoCaptureModel>? videoCapture;

  JobOrderModel({
    required this.jobDetailId,
    required this.id,
    required this.version,
    this.bankId,
    this.userId,
    this.slaTime,
    this.dueDate,
    this.thermalAmount,
    this.noJo,
    this.servicePoint,
    this.vendor,
    this.jobType,
    this.category,
    this.joDate,
    this.status,
    this.mid,
    this.tid,
    this.agenCode,
    this.merchantName,
    this.address,
    this.city,
    this.province,
    this.postalCode,
    this.picAgen,
    this.telpAgen,
    this.coordinates,
    this.picAgs,
    this.telpAgs,
    this.noSpk,
    this.joVisitDate,
    this.joInformation,
    this.snEdc,
    this.snSimcardJo,
    this.snSamcardJo,
    this.isFromPending,
    this.edcTypeModel,
    this.serialNumber,
    this.edcCommunicationTypeModel,
    this.edcProviderModel,
    this.appVersion,
    this.snSimCard,
    this.snSamCard,
    this.snIccid,
    this.perangkatEdc,
    this.edcCheckStandard,
    this.standardPhysicalCheckJo,
    this.transactionTestFitur,
    this.transactionTestCases,
    this.merchantComment,
    this.merchantRequest,
    this.merchantImages,
    this.cashierImages,
    this.salesDraftImages,
    this.machineImages,
    this.bastImages,
    this.statusJob,
    this.statusJobCategory,
    this.visitDate,
    this.startDate,
    this.pauseDate,
    this.resumeDate,
    this.visitDateEnd,
    this.picFound,
    this.signature,
    this.isSynced,
    this.isSubmited,
    this.periferals,
    this.components,
    this.machineEquipments,
    this.trainingMaterials,
    this.edcFeatures,
    this.snEdcImages,
    this.picMerchantImages,
    this.adaptorEdcImages,
    this.snSimcardImages,
    this.thermalImages,
    this.transactionDate,
    this.note,
    this.thermalMerchantStock,
    this.latitude,
    this.longtitude,
    this.snWithdrawal,
    this.productWithdrawal,
    this.itemStatus,
    this.equipmentsWithdrawal,
    this.nameMerchant,
    this.telPic,
    this.serialNumberImages,
    this.machineWithdrawalImages,
    this.signaturePic,
    this.videoCapture,
  });

  factory JobOrderModel.fromJson(Map<String, dynamic> json) {
    return JobOrderModel(
      id: json['job_id'],
      version: json['version'],
      bankId: json['id_bank'],
      jobDetailId: json['job_detail_id'],
      userId: json['user_id'],
      slaTime: json['waktu_sla'],
      dueDate: json['due_date'],
      noJo: json['no_job'], //cuman ini yang string
      servicePoint: json['sp_id'],
      vendor: json['vendor_id'],
      jobType: json['jenis_jo_id'], //sini
      category: json['kategori'],
      joDate: json['tgl_kirimjo'],
      status: json['status_id'],
      mid: json['mid'],
      tid: json['tid'],
      agenCode: json['kode_agen'],
      merchantName: json['merchant'],
      address: json['alamat'],
      city: json['kota'],
      province: json['provinsi'],
      postalCode: json['kode_pos'],
      picAgen: json['pic_agen'],
      telpAgen: json['no_tlp_agen'],
      coordinates: json['koordinat_latitude'],
      picAgs: json['nama_pic_ags'],
      telpAgs: json['no_tlp_ags'],
      noSpk: json['no_spk'],
      joInformation: json['keterangan_kirimjo'],
      snEdc: json['sn_edc'],
      snSimcardJo: json['sn_simcard'],
      snSamcardJo: json['sn_sam'],
      isFromPending: json['from_pending'],
      thermalAmount: json['jumlah_thermal'],
    );
  }

  Map<String, dynamic> toJson() {
    List<Map<String, dynamic>>? component = components?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? periferal = periferals?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? perangkatEdcs = perangkatEdc?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? edcCheckStandards =
        edcCheckStandard?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? standardPhysicalCheck =
        standardPhysicalCheckJo?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? trainingMaterial =
        trainingMaterials?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? edcFeature = edcFeatures?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? transactionTestFiturs =
        transactionTestFitur?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? transactionTestCase =
        transactionTestCases?.map((e) => e.toJson()).toList();
    List<Map<String, dynamic>>? machineEquipment =
        machineEquipments?.map((e) => e.toJson()).toList();

    return {
      "id": id,
      "version": version,
      "job_detail_id": jobDetailId,
      "user_id": userId,
      "vendor_id": vendor,
      "sp_id": servicePoint,
      "status_dokumen": {
        "waktu_kunjungan": visitDate,
        "waktu_mulai": startDate,
        "waktu_pause": pauseDate,
        "waktu_resume": resumeDate,
        "waktu_selesai": visitDateEnd,
      },
      "rangkuman_pekerjaan": {
        "serial_number": serialNumber,
        "provider": edcProviderModel?.toJson(),
        "sn_simcard": snSimCard,
        "sn_samcard": snSamCard,
        "sn_iccid": snIccid,
        "jenis_edc": edcTypeModel?.toJson(),
        "jenis_komunikasi_edc": edcCommunicationTypeModel?.toJson(),
        "app_version": appVersion?.toJson(),
      },
      "penggantian_komponen": component ?? [],
      "input_periferal": periferal ?? [],
      "rincian_pekerjaan": {
        "status_pekerjaan": statusJob?.toJson(),
        "kategori_status_pekerjaan": statusJobCategory?.toJson(),
        "kelengkapan_edc": machineEquipment,
        "perangkat_edc": perangkatEdcs,
        "standar_cek_edc": edcCheckStandards,
        "standar_cek_fisik": standardPhysicalCheck,
        "materi_pelatihan": trainingMaterial,
        "fitur_edc": edcFeature,
      },
      "unggah_foto_struk": {
        "tanggal_transaksi": transactionDate,
        "kasus_pengujian": transactionTestCase,
        "test_transaksi": transactionTestFiturs,
      },
      "paraf_pic_data_merchant": {
        "pic_toko": picFound,
        "catatan": note,
        "stock_thermal_merchant": thermalMerchantStock,
        "merchant_komen": merchantComment,
        "merchant_request": merchantRequest,
      },
      "latitude": latitude,
      "longtitude": longtitude,
    };
  }
}

class JobOrderModelWithMeta {
  final Meta meta;
  final List<JobOrderModel> data;
  final List<dynamic> deleteId;

  JobOrderModelWithMeta({required this.meta, required this.data, required this.deleteId});

  factory JobOrderModelWithMeta.fromJson(Map<String, dynamic> json) {
    return JobOrderModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<JobOrderModel>.from(json['data'].map((x) => JobOrderModel.fromJson(x))),
      deleteId: json['delete'],
    );
  }
}

class EdcEquipmentJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  int value;

  EdcEquipmentJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = 0,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class EdcFeatureTestCaseJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  EdcFeatureTestCaseJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class TrainingMaterialsJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  TrainingMaterialsJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class EdcFeaturesJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  EdcFeaturesJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class OtherBankEdcJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  OtherBankEdcJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class TransactionTestCasesJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  TransactionTestCasesJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class TransactionTestFiturJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  final int bankId;
  int value;

  TransactionTestFiturJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    required this.bankId,
    this.value = 0,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class MachineEquipmentJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idProduk;
  final int idJobOrder;
  bool value;

  MachineEquipmentJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idProduk,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class PerangkatEdcJoModel {
  final String dataId;
  final int id;
  final String name;
  final int vendorId;
  final int idJobOrder;
  late String? value;

  PerangkatEdcJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.vendorId,
    required this.idJobOrder,
    this.value,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class EdcCheckStandardJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  EdcCheckStandardJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class StandardPhysicalCheckJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  StandardPhysicalCheckJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class MerchantEnvironmentCheckJoModel {
  final String dataId;
  final int id;
  final String name;
  final int idJobOrder;
  bool value;

  MerchantEnvironmentCheckJoModel({
    required this.dataId,
    required this.id,
    required this.name,
    required this.idJobOrder,
    this.value = false,
  });

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class MerchantImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  MerchantImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory MerchantImagesModel.fromJson(Map<String, dynamic> json) {
  //   return MerchantImagesModel(
  //     id: json['id'],
  //     file: json['file'],
  //     idJobOrder: json['id_job_order'],
  //   );
  // }
}

class MachineImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  MachineImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory MachineImagesModel.fromJson(Map<String, dynamic> json) {
  //   return MachineImagesModel(id: json['id'], file: json['file'], idJobOrder: json['id_job_order']);
  // }
}

class BastImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  BastImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory BastImagesModel.fromJson(Map<String, dynamic> json) {
  //   return BastImagesModel(id: json['id'], file: json['file'], idJobOrder: json['id_job_order']);
  // }
}

class SalesDraftImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  SalesDraftImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory SalesDraftImagesModel.fromJson(Map<String, dynamic> json) {
  //   return SalesDraftImagesModel(
  //     id: json['id'],
  //     file: json['file'],
  //     idJobOrder: json['id_job_order'],
  //   );
  // }
}

class CashierImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  CashierImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory CashierImagesModel.fromJson(Map<String, dynamic> json) {
  //   return CashierImagesModel(id: json['id'], file: json['file'], idJobOrder: json['id_job_order']);
  // }
}

class SerialNumberImagesModel {
  final String id;
  final String file;
  final int idJobOrder;

  SerialNumberImagesModel({required this.id, required this.file, required this.idJobOrder});

  factory SerialNumberImagesModel.fromJson(Map<String, dynamic> json) {
    return SerialNumberImagesModel(
      id: json['id'],
      file: json['file'],
      idJobOrder: json['id_job_order'],
    );
  }
}

class MachineWithdrawalImagesModel {
  final String id;
  final String file;
  final int idJobOrder;

  MachineWithdrawalImagesModel({required this.id, required this.file, required this.idJobOrder});

  factory MachineWithdrawalImagesModel.fromJson(Map<String, dynamic> json) {
    return MachineWithdrawalImagesModel(
      id: json['id'],
      file: json['file'],
      idJobOrder: json['id_job_order'],
    );
  }
}

class PeriferalModel {
  final int stockPeriferal;
  final int stockTeknisi;
  final int stockUsed;
  PeriferalModel({
    required this.stockPeriferal,
    required this.stockTeknisi,
    required this.stockUsed,
  });

  Map<String, dynamic> toJson() {
    return {"periferal": stockPeriferal, "stok_teknisi": stockTeknisi, "stok_digunakan": stockUsed};
  }
}

class ComponentModel {
  final int categoryId;
  final String categoryName;
  final int categoryComponent;
  final String componentName;
  final String? oldSn;
  final String? oldSnEquipments;
  final int? oldSnItemStatus;
  final String? newSn;
  final String qty;
  final String reason;
  ComponentModel({
    required this.categoryId,
    required this.categoryName,
    required this.categoryComponent,
    required this.componentName,
    this.oldSn,
    this.oldSnEquipments,
    this.oldSnItemStatus,
    this.newSn,
    required this.qty,
    required this.reason,
  });

  Map<String, dynamic> toJson() {
    return {
      "kategori_komponen": categoryComponent,
      "nama_komponen": componentName,
      "sn_lama": oldSn,
      "kelengkapan_mesin_sn_lama": oldSnEquipments,
      "item_status_sn_lama": oldSnEquipments,
      "sn_baru": newSn,
      "jumlah": qty,
      "alasan": reason,
    };
  }
}

class SnCardImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  SnCardImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory SnCardImagesModel.fromJson(Map<String, dynamic> json) {
  //   return SnCardImagesModel(id: json['id'], file: json['file'], idJobOrder: json['id_job_order']);
  // }
}

class PicMerchantImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  PicMerchantImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory PicMerchantImagesModel.fromJson(Map<String, dynamic> json) {
  //   return PicMerchantImagesModel(
  //     id: json['id'],
  //     file: json['file'],
  //     idJobOrder: json['id_job_order'],
  //   );
  // }
}

class AdaptorEdcImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  AdaptorEdcImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory AdaptorEdcImagesModel.fromJson(Map<String, dynamic> json) {
  //   return AdaptorEdcImagesModel(
  //     id: json['id'],
  //     file: json['file'],
  //     idJobOrder: json['id_job_order'],
  //   );
  // }
}

class SnSimcardImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  SnSimcardImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory SnSimcardImagesModel.fromJson(Map<String, dynamic> json) {
  //   return SnSimcardImagesModel(
  //     id: json['id'],
  //     file: json['file'],
  //     idJobOrder: json['id_job_order'],
  //   );
  // }
}

class ThermalImagesModel {
  final String id;
  final String file;
  final int idJobOrder;
  late bool inGalery;

  ThermalImagesModel({
    required this.id,
    required this.file,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory ThermalImagesModel.fromJson(Map<String, dynamic> json) {
  //   return ThermalImagesModel(id: json['id'], file: json['file'], idJobOrder: json['id_job_order']);
  // }
}

class VideoCaptureModel {
  final int id;
  final String name;
  final String file;
  final String thumbnail;
  final int duration;
  final int vendorId;
  final int idJobOrder;
  late bool inGalery;

  VideoCaptureModel({
    required this.id,
    required this.name,
    required this.file,
    required this.thumbnail,
    required this.duration,
    required this.vendorId,
    required this.idJobOrder,
    required this.inGalery,
  });

  // factory SnCardImagesModel.fromJson(Map<String, dynamic> json) {
  //   return SnCardImagesModel(id: json['id'], file: json['file'], idJobOrder: json['id_job_order']);
  // }
}
