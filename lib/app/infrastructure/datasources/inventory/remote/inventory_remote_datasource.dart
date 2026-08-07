import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '/path.dart';

class InventoryRemoteDatasource extends BaseDioService {
  InventoryRemoteDatasource({super.timezoneParam});
  Future<Either<BaseResponseFailure, StokDataModel>> getDataStokSn(
    StokDataSnDto request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var params = {
      "serial_number": request.serialNumber,
      "produk_id": request.produkId,
      "jenis_sn": request.snType,
      "qty": request.qty,
    };
    return await baseFunction<BaseResponseFailure, StokDataModel>(
      fromJson: (data) {
        return StokDataModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['data'],
      responseMethod: dio.get(
        EndpointApi.stokData,
        queryParameters: params,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.stokData,
    );
  }

  Future<Either<BaseResponseFailure, StokDataModel>> getDataStokNonSn(
    StokDataNonSnDto request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var params = {
      "produk_id": request.produkId,
      "jenis_sn": request.snType,
      "qty": request.qty,
      "kelengkapan": request.equipment,
    };
    return await baseFunction<BaseResponseFailure, StokDataModel>(
      fromJson: (data) {
        return StokDataModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['data'],
      responseMethod: dio.get(
        EndpointApi.stokData,
        queryParameters: params,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.stokData,
    );
  }

  Future<Either<BaseResponseFailure, TarikanRequestModel>> sendTarikan(
    ReturRequestDto request,
    List<MachineStokImagesModel> machineStokImages,
    List<SerialNumberStokImagesModel> serialNumberStokImages,
    String token,
  ) async {
    var headers = {"Content-Type": "multipart/form-data", "Authorization": "Bearer $token"};
    FormData formData = FormData();
    formData.fields.add(MapEntry('data', jsonEncode(request.toJson())));
    List<MultipartFile> dataMachineStokImages = [];
    for (var item in machineStokImages) {
      dataMachineStokImages.add(
        await MultipartFile.fromFile(item.file, filename: item.file.split('/').last),
      );
    }

    for (var file in dataMachineStokImages) {
      formData.files.add(MapEntry('machine_images', file));
    }

    List<MultipartFile> dataSerialNumberStokImages = [];
    for (var item in serialNumberStokImages) {
      dataSerialNumberStokImages.add(
        await MultipartFile.fromFile(item.file, filename: item.file.split('/').last),
      );
    }

    for (var file in dataSerialNumberStokImages) {
      formData.files.add(MapEntry('serial_number_images', file));
    }

    MultipartFile signatureImage = MultipartFile.fromBytes(
      request.signature,
      filename: "signature.png",
    );

    formData.files.add(MapEntry('signature', signatureImage));

    return await baseFunction<BaseResponseFailure, TarikanRequestModel>(
      fromJson: (data) {
        return TarikanRequestModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['data'],
      responseMethod: dio.post(
        EndpointApi.sendTarikan,
        data: formData,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.sendTarikan,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> updateTarikan(
    ReturRequestDto request,
    List<MachineStokImagesModel> machineStokImages,
    List<SerialNumberStokImagesModel> serialNumberStokImages,
  ) async {
    FormData formData = FormData();
    formData.fields.add(MapEntry('data', jsonEncode(request.toJson())));
    List<MultipartFile> dataMachineStokImages = [];
    for (var item in machineStokImages) {
      dataMachineStokImages.add(
        await MultipartFile.fromFile(item.file, filename: item.file.split('/').last),
      );
    }

    for (var file in dataMachineStokImages) {
      formData.files.add(MapEntry('machine_images', file));
    }

    List<MultipartFile> dataSerialNumberStokImages = [];
    for (var item in serialNumberStokImages) {
      dataSerialNumberStokImages.add(
        await MultipartFile.fromFile(item.file, filename: item.file.split('/').last),
      );
    }

    for (var file in dataSerialNumberStokImages) {
      formData.files.add(MapEntry('serial_number_images', file));
    }

    MultipartFile signatureImage = MultipartFile.fromBytes(
      request.signature,
      filename: "signature.png",
    );

    formData.files.add(MapEntry('signature', signatureImage));

    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['meta'],
      responseMethod: dio.post(
        EndpointApi.sendTarikan,
        data: formData,
        options: Options(headers: {"Content-Type": "multipart/form-data"}),
      ),
      uri: EndpointApi.sendTarikan,
    );
  }

  Future<Either<BaseResponseFailure, ReturRequestModel>> sendRetur(
    ReturItemDto request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, ReturRequestModel>(
      fromJson: (data) {
        return ReturRequestModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.post(
        EndpointApi.sendRetur,
        data: request.toJson(),
        options: Options(headers: headers),
      ),
      keyData: ['data'],
      uri: EndpointApi.sendRetur,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> transferBarang(
    TransferRequestDto request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.post(
        EndpointApi.transferBarang,
        data: request.toJson(),
        options: Options(headers: headers),
      ),
      keyData: ['meta'],
      uri: EndpointApi.transferBarang,
    );
  }

  Future<Either<BaseResponseFailure, CheckApproveReturWithMeta>> checkApproveRetur(
    List<int> request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var data = {"id_returs": request};
    return await baseFunction<BaseResponseFailure, CheckApproveReturWithMeta>(
      fromJson: (data) {
        return CheckApproveReturWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.post(
        EndpointApi.checkApproveRetur,
        data: data,
        options: Options(headers: headers),
      ),
      keyData: [],
      uri: EndpointApi.checkApproveRetur,
    );
  }

  Future<Either<BaseResponseFailure, CheckApproveReturWithMeta>> checkApproveReturTarikan(
    List<String> request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var data = {"serial_numbers": request};
    return await baseFunction<BaseResponseFailure, CheckApproveReturWithMeta>(
      fromJson: (data) {
        return CheckApproveReturWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.post(
        EndpointApi.checkApproveReturTarikan,
        data: data,
        options: Options(headers: headers),
      ),
      keyData: [],
      uri: EndpointApi.checkApproveReturTarikan,
    );
  }

  Future<Either<BaseResponseFailure, CheckApproveTarikanWithMeta>> checkApproveTarikan(
    List<int> request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var data = {"id_tarikan": request};
    return await baseFunction<BaseResponseFailure, CheckApproveTarikanWithMeta>(
      fromJson: (data) {
        return CheckApproveTarikanWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.post(
        EndpointApi.checkApproveTarikan,
        data: data,
        options: Options(headers: headers),
      ),
      keyData: [],
      uri: EndpointApi.checkApproveTarikan,
    );
  }

  Future<Either<BaseResponseFailure, CheckApproveTransferWithMeta>> checkApproveTransfer(
    List<int> request,
    String token,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var data = {"id_transfer": request};
    return await baseFunction<BaseResponseFailure, CheckApproveTransferWithMeta>(
      fromJson: (data) {
        return CheckApproveTransferWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.post(
        EndpointApi.checkApproveTransfer,
        data: data,
        options: Options(headers: headers),
      ),
      keyData: [],
      uri: EndpointApi.checkApproveTransfer,
    );
  }

  Future<Either<BaseResponseFailure, StokDataWithMeta>> historyStok(
    String token,
    int spId,
    int bankId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};

    var queryParameters = {"sp_id": spId, "bank_id": bankId};

    return await baseFunction<BaseResponseFailure, StokDataWithMeta>(
      fromJson: (data) {
        return StokDataWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.get(
        EndpointApi.historyStok,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      ),
      keyData: [],
      uri: EndpointApi.historyStok,
    );
  }

  Future<Either<BaseResponseFailure, ReturWithMeta>> historyTarikan(String token, int spId) async {
    var headers = {"Authorization": "Bearer $token"};

    var queryParameters = {"sp_id": spId};

    return await baseFunction<BaseResponseFailure, ReturWithMeta>(
      fromJson: (data) {
        return ReturWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.get(
        EndpointApi.historyTarikan,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      ),
      keyData: [],
      uri: EndpointApi.historyTarikan,
    );
  }

  Future<Either<BaseResponseFailure, ReturWithMeta>> historyTarikanApprove(
    String token,
    int spId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};

    var queryParameters = {"sp_id": spId};

    return await baseFunction<BaseResponseFailure, ReturWithMeta>(
      fromJson: (data) {
        return ReturWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      responseMethod: dio.get(
        EndpointApi.historyTarikanApprove,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      ),
      keyData: [],
      uri: EndpointApi.historyTarikanApprove,
    );
  }

  Future<Either<BaseResponseFailure, DataTerimaBarangModel>> dataTerimaBarang(String token) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, DataTerimaBarangModel>(
      fromJson: (data) {
        return DataTerimaBarangModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['data'],
      responseMethod: dio.get(EndpointApi.dataTerimaBarang, options: Options(headers: headers)),
      uri: EndpointApi.dataTerimaBarang,
    );
  }

  Future<Either<BaseResponseFailure, BatchModelWithMeta>> batchsSO(
    String token,
    Meta metaSo,
    String? search,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"page": metaSo.page, "per_page": metaSo.perPage, "search": search};
    return await baseFunction<BaseResponseFailure, BatchModelWithMeta>(
      fromJson: (data) {
        return BatchModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.batchsSO,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.batchsSO,
    );
  }

  Future<Either<BaseResponseFailure, BatchUserModel>> detailBatchSO(
    String token,
    int batchId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"batch_id": batchId};
    return await baseFunction<BaseResponseFailure, BatchUserModel>(
      fromJson: (data) {
        return BatchUserModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["data"],
      responseMethod: dio.get(
        EndpointApi.detailBatchSO,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.detailBatchSO,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> submitSO(StokOpnameModel request, String token) async {
    FormData formData = FormData();

    formData.fields.add(MapEntry('data', jsonEncode(request.toJson())));

    List<MultipartFile> images = [];
    for (var item in request.imagePath ?? []) {
      images.add(await MultipartFile.fromFile(item.file, filename: item.file.split('/').last));
    }

    for (var file in images) {
      formData.files.add(MapEntry('image[]', file));
    }

    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['meta'],
      responseMethod: dio.post(
        EndpointApi.submitSo,
        data: formData,
        options: Options(
          headers: {"Content-Type": "multipart/form-data", "Authorization": "Bearer $token"},
        ),
      ),
      uri: EndpointApi.submitSo,
    );
  }

  Future<Either<BaseResponseFailure, BarangMasukModelWithMeta>> barangMasuk(
    String token,
    Meta metaSo,
    String? search,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"page": metaSo.page, "per_page": metaSo.perPage, "search": search};
    return await baseFunction<BaseResponseFailure, BarangMasukModelWithMeta>(
      fromJson: (data) {
        return BarangMasukModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.barangMasuk,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.barangMasuk,
    );
  }

  Future<Either<BaseResponseFailure, DetailBarangMasukModel>> detailBarangMasuk(
    String token,
    int barangMasukId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"barang_masuk_id": barangMasukId};
    return await baseFunction<BaseResponseFailure, DetailBarangMasukModel>(
      fromJson: (data) {
        return DetailBarangMasukModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['data'],
      responseMethod: dio.get(
        EndpointApi.detailBarangMasuk,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.detailBarangMasuk,
    );
  }

  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProduk(
    String token,
    KelengkapanProdukDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = dto.toJson();
    return await baseFunction<BaseResponseFailure, KelengkapanProdukModelWithMeta>(
      fromJson: (data) {
        return KelengkapanProdukModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.kelengkapanProduk,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.kelengkapanProduk,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> inputSnBarangmasuk(
    String token,
    SubmitBarangMasukModel data,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.inputSnBarangmasuk,
        data: data.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.inputSnBarangmasuk,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewSnBarangMasukModelWithMeta>> loadViewSnBarangMasuk(
    String token,
    int barangMasukId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"barang_masuk_id": barangMasukId};
    return await baseFunction<BaseResponseFailure, LoadViewSnBarangMasukModelWithMeta>(
      fromJson: (data) {
        return LoadViewSnBarangMasukModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewSnBarangMasuk,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewSnBarangMasuk,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewBarangMasukModelWithMeta>> loadViewBarangMasuk(
    String token,
    int barangMasukId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"barang_masuk_id": barangMasukId};
    return await baseFunction<BaseResponseFailure, LoadViewBarangMasukModelWithMeta>(
      fromJson: (data) {
        return LoadViewBarangMasukModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewBarangMasuk,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewBarangMasuk,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> batalSnBarangMasuk(
    String token,
    BatalSnBarangMasukDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.batalSnBarangMasuk,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.batalSnBarangMasuk,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> editQtyBarangMasuk(
    String token,
    EditQtyBarangMasukDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.editQtyBarangMasuk,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.editQtyBarangMasuk,
    );
  }

  Future<Either<BaseResponseFailure, TransferSpModelWithMeta>> transferSp(
    String token,
    Meta metaSo,
    String? search,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"page": metaSo.page, "per_page": metaSo.perPage, "search": search};
    return await baseFunction<BaseResponseFailure, TransferSpModelWithMeta>(
      fromJson: (data) {
        return TransferSpModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.transferSp,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.transferSp,
    );
  }

  Future<Either<BaseResponseFailure, DetailTransferSpModel>> detailTransferSp(
    String token,
    int transferId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"transfer_id": transferId};
    return await baseFunction<BaseResponseFailure, DetailTransferSpModel>(
      fromJson: (data) {
        return DetailTransferSpModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['data'],
      responseMethod: dio.get(
        EndpointApi.detailTransferSp,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.detailTransferSp,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>> loadViewSnTransferSp(
    String token,
    int transferId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"transfer_id": transferId};
    return await baseFunction<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>(
      fromJson: (data) {
        return LoadViewSnTransferSpModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewSnTransferSp,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewSnTransferSp,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewTransferSpModelWithMeta>> loadViewTransferSp(
    String token,
    int transferId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"transfer_id": transferId};
    return await baseFunction<BaseResponseFailure, LoadViewTransferSpModelWithMeta>(
      fromJson: (data) {
        return LoadViewTransferSpModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewTransferSp,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewTransferSp,
    );
  }

  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukTransfer(
    String token,
    KelengkapanProdukTransferDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = dto.toJson();
    return await baseFunction<BaseResponseFailure, KelengkapanProdukModelWithMeta>(
      fromJson: (data) {
        return KelengkapanProdukModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.kelengkapanProdukTransfer,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.kelengkapanProdukTransfer,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> inputSnTransferSP(
    String token,
    SubmitTransferSpModel data,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.inputSnTransfersp,
        data: data.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.inputSnTransfersp,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> batalSnTransferSp(
    String token,
    BatalSnTransferIdDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.batalSnTransferSp,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.batalSnTransferSp,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> editQtyTransferSp(
    String token,
    EditQtyTransferSpDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.editQtyTransferSp,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.editQtyTransferSp,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>> loadViewSnPenerimaan(
    String token,
    int transferId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"transfer_id": transferId};
    return await baseFunction<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>(
      fromJson: (data) {
        return LoadViewSnTransferSpModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewSnPenerimaan,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewSnPenerimaan,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewTransferSpModelWithMeta>> loadViewPenerimaan(
    String token,
    int transferId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"transfer_id": transferId};
    return await baseFunction<BaseResponseFailure, LoadViewTransferSpModelWithMeta>(
      fromJson: (data) {
        return LoadViewTransferSpModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewPenerimaan,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewPenerimaan,
    );
  }

  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukPenerimaan(
    String token,
    KelengkapanProdukTransferDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = dto.toJson();
    return await baseFunction<BaseResponseFailure, KelengkapanProdukModelWithMeta>(
      fromJson: (data) {
        return KelengkapanProdukModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.kelengkapanProdukPenerimaan,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.kelengkapanProdukPenerimaan,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> inputSnPenerimaan(
    String token,
    SubmitTransferSpModel data,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.inputSnPenerimaan,
        data: data.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.inputSnPenerimaan,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> batalSnPenerimaan(
    String token,
    BatalSnTransferIdDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.batalSnPenerimaan,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.batalSnPenerimaan,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> editQtyTerima(
    String token,
    EditQtyTransferSpDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.editQtyTerima,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.editQtyTerima,
    );
  }

  Future<Either<BaseResponseFailure, BarangKeluarModelWithMeta>> barangKeluar(
    String token,
    Meta metaSo,
    String? search,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"page": metaSo.page, "per_page": metaSo.perPage, "search": search};
    return await baseFunction<BaseResponseFailure, BarangKeluarModelWithMeta>(
      fromJson: (data) {
        return BarangKeluarModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.barangKeluar,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.barangKeluar,
    );
  }

  Future<Either<BaseResponseFailure, DetailBarangKeluarModel>> detailBarangKeluar(
    String token,
    int barangKeluarId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"barang_keluar_id": barangKeluarId};
    return await baseFunction<BaseResponseFailure, DetailBarangKeluarModel>(
      fromJson: (data) {
        return DetailBarangKeluarModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ['data'],
      responseMethod: dio.get(
        EndpointApi.detailBarangKeluar,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.detailBarangKeluar,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewSnBarangKeluarModelWithMeta>> loadViewSnBarangKeluar(
    String token,
    int barangKeluarId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"barang_keluar_id": barangKeluarId};
    return await baseFunction<BaseResponseFailure, LoadViewSnBarangKeluarModelWithMeta>(
      fromJson: (data) {
        return LoadViewSnBarangKeluarModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewSnBarangKeluar,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewSnBarangKeluar,
    );
  }

  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukBarangKeluar(
    String token,
    KelengkapanProdukBarangKeluarDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = dto.toJson();
    return await baseFunction<BaseResponseFailure, KelengkapanProdukModelWithMeta>(
      fromJson: (data) {
        return KelengkapanProdukModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.kelengkapanProdukBarangKeluar,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.kelengkapanProdukBarangKeluar,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> inputSnBarangKeluar(
    String token,
    SubmitBarangKeluarModel data,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.inputSnBarangKeluar,
        data: data.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.inputSnBarangKeluar,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> batalSnBarangKeluar(
    String token,
    BatalSnBarangKeluarDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.batalSnBarangKeluar,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.batalSnBarangKeluar,
    );
  }

  Future<Either<BaseResponseFailure, LoadViewBarangKeluarModelWithMeta>> loadViewBarangKeluar(
    String token,
    int barangKeluarId,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    var queryParams = {"barang_keluar_id": barangKeluarId};
    return await baseFunction<BaseResponseFailure, LoadViewBarangKeluarModelWithMeta>(
      fromJson: (data) {
        return LoadViewBarangKeluarModelWithMeta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: [],
      responseMethod: dio.get(
        EndpointApi.loadViewBarangKeluar,
        queryParameters: queryParams,
        options: Options(headers: headers),
      ),
      uri: EndpointApi.loadViewBarangKeluar,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> editQtyBarangKeluar(
    String token,
    EditQtyBarangKeluarDto dto,
  ) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      keyData: ["meta"],
      responseMethod: dio.post(
        EndpointApi.editQtyBarangKeluar,
        data: dto.toJson(),
        options: Options(headers: headers),
      ),
      uri: EndpointApi.editQtyBarangKeluar,
    );
  }
}
