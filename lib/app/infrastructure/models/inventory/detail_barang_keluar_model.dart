class DetailBarangKeluarModel {
  final BarangKeluarDetailModel barangKeluarDetailModel;
  final List<ProdukBarangKeluar> produks;
  final List<ProdukBarangKeluarDrop> produkDropdown;

  DetailBarangKeluarModel({
    required this.barangKeluarDetailModel,
    required this.produks,
    required this.produkDropdown,
  });

  factory DetailBarangKeluarModel.fromJson(Map<String, dynamic> json) {
    return DetailBarangKeluarModel(
      barangKeluarDetailModel: BarangKeluarDetailModel.fromJson(json['barang_keluar']),
      produks: List<ProdukBarangKeluar>.from(
        json['produks'].map((e) => ProdukBarangKeluar.fromJson(e)),
      ),
      produkDropdown: List<ProdukBarangKeluarDrop>.from(
        json['produk_dropdown'].map((e) => ProdukBarangKeluarDrop.fromJson(e)),
      ),
    );
  }
}

class BarangKeluarDetailModel {
  final String noDokument;
  final String vendorId;
  final String vendor;
  final String tglKeluar;
  final String jamKeluar;
  final String status;
  final String teknisiId;
  final String userName;
  final String barangKeluarId;
  final String keterangan;
  final String spId;
  final String servicePoint;
  final String bankId;
  final String namaBank;

  BarangKeluarDetailModel({
    required this.noDokument,
    required this.vendorId,
    required this.vendor,
    required this.tglKeluar,
    required this.jamKeluar,
    required this.status,
    required this.teknisiId,
    required this.userName,
    required this.barangKeluarId,
    required this.keterangan,
    required this.spId,
    required this.servicePoint,
    required this.bankId,
    required this.namaBank,
  });

  factory BarangKeluarDetailModel.fromJson(Map<String, dynamic> json) {
    return BarangKeluarDetailModel(
      noDokument: json['no_dokument'],
      vendorId: json['vendor_id'],
      vendor: json['vendor'],
      tglKeluar: json['tgl_keluar'],
      jamKeluar: json['jam_keluar'],
      status: json['status'],
      teknisiId: json['teknisi_id'],
      userName: json['username'],
      barangKeluarId: json['barang_keluar_id'],
      keterangan: json['keterangan'],
      spId: json['sp_id'],
      servicePoint: json['service_point'],
      bankId: json['bank_id'],
      namaBank: json['nama_bank'],
    );
  }
}

class ProdukBarangKeluar {
  final String barangKeluarId;
  final String produk;
  final String produkId;
  final String qty;
  final String jenisSn;
  final String? qtyInput;
  final String? qtyTerima;
  final String detKet;
  final String kategori;
  final String detailBarangKeluarId;
  final String? cekPeripheral;

  ProdukBarangKeluar({
    required this.barangKeluarId,
    required this.produk,
    required this.produkId,
    required this.qty,
    required this.jenisSn,
    this.qtyInput,
    this.qtyTerima,
    required this.detKet,
    required this.kategori,
    required this.detailBarangKeluarId,
    this.cekPeripheral,
  });

  factory ProdukBarangKeluar.fromJson(Map<String, dynamic> json) {
    return ProdukBarangKeluar(
      barangKeluarId: json['barang_keluar_id'],
      produk: json['produk'],
      produkId: json['produk_id'],
      qty: json['qty'],
      jenisSn: json['jenis_sn'],
      detKet: json['det_ket'],
      kategori: json['kategori'],
      detailBarangKeluarId: json['detail_barang_keluar_id'],
      qtyInput: json['qty_input'],
      qtyTerima: json['qty_terima'],
      cekPeripheral: json['cekPeripheral'],
    );
  }
}

class ProdukBarangKeluarDrop {
  final int id;
  final String name;
  final String jenisSn;
  final int detailBarangKeluarId;

  ProdukBarangKeluarDrop({
    required this.id,
    required this.name,
    required this.jenisSn,
    required this.detailBarangKeluarId,
  });

  factory ProdukBarangKeluarDrop.fromJson(Map<String, dynamic> json) {
    return ProdukBarangKeluarDrop(
      id: json['id'],
      name: json['name'],
      jenisSn: json['jenis_sn'],
      detailBarangKeluarId: json['detail_barang_keluar_id'],
    );
  }
}
