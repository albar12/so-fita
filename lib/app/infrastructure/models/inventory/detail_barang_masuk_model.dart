class DetailBarangMasukModel {
  final BarangMasukDetailModel barangMasukDetailModel;
  final List<ProdukBarangMasuk> produks;
  final List<ProdukBarangMasukDrop> produkDropdown;

  DetailBarangMasukModel({
    required this.barangMasukDetailModel,
    required this.produks,
    required this.produkDropdown,
  });

  factory DetailBarangMasukModel.fromJson(Map<String, dynamic> json) {
    return DetailBarangMasukModel(
      barangMasukDetailModel: BarangMasukDetailModel.fromJson(json['barang_masuk']),
      produks: List<ProdukBarangMasuk>.from(
        json['produks'].map((e) => ProdukBarangMasuk.fromJson(e)),
      ),
      produkDropdown: List<ProdukBarangMasukDrop>.from(
        json['produk_dropdown'].map((e) => ProdukBarangMasukDrop.fromJson(e)),
      ),
    );
  }
}

class BarangMasukDetailModel {
  final String noDokument;
  final String noDokumentVendor;
  final String vendorId;
  final String vendor;
  final String tglTerima;
  final String jamTerima;
  final String status;
  final String bankId;
  final String namaBank;
  final String diserahkan;
  final String userName;
  final String diterima;
  final String barangMasukId;
  final String keterangan;
  final String spId;
  final String servicePoint;
  final String totalProduk;

  BarangMasukDetailModel({
    required this.noDokument,
    required this.noDokumentVendor,
    required this.vendorId,
    required this.vendor,
    required this.tglTerima,
    required this.jamTerima,
    required this.status,
    required this.bankId,
    required this.namaBank,
    required this.diserahkan,
    required this.userName,
    required this.diterima,
    required this.barangMasukId,
    required this.keterangan,
    required this.spId,
    required this.servicePoint,
    required this.totalProduk,
  });

  factory BarangMasukDetailModel.fromJson(Map<String, dynamic> json) {
    return BarangMasukDetailModel(
      noDokument: json['no_dokument'],
      noDokumentVendor: json['no_dokument_vendor'],
      vendorId: json['vendor_id'],
      vendor: json['vendor'],
      tglTerima: json['tgl_terima'],
      jamTerima: json['jam_terima'],
      status: json['status'],
      bankId: json['bank_id'],
      namaBank: json['nama_bank'],
      diserahkan: json['diserahkan'],
      userName: json['username'],
      diterima: json['diterima'],
      barangMasukId: json['barang_masuk_id'],
      keterangan: json['keterangan'],
      spId: json['sp_id'],
      servicePoint: json['service_point'],
      totalProduk: json['total_produk'],
    );
  }
}

class ProdukBarangMasuk {
  final String barangMasukId;
  final String produk;
  final String qty;
  final String jenisSn;
  final String? qtyInput;
  final String detKet;
  final String kategori;
  final String detailBarangMasukId;
  final String? cekPeripheral;

  ProdukBarangMasuk({
    required this.barangMasukId,
    required this.produk,
    required this.qty,
    required this.jenisSn,
    this.qtyInput,
    required this.detKet,
    required this.kategori,
    required this.detailBarangMasukId,
    this.cekPeripheral,
  });

  factory ProdukBarangMasuk.fromJson(Map<String, dynamic> json) {
    return ProdukBarangMasuk(
      barangMasukId: json['barang_masuk_id'],
      produk: json['produk'],
      qty: json['qty'],
      jenisSn: json['jenis_sn'],
      qtyInput: json['qty_input'],
      detKet: json['det_ket'],
      kategori: json['kategori'],
      detailBarangMasukId: json['detail_barang_masuk_id'],
      cekPeripheral: json['cekPeripheral'],
    );
  }
}

class ProdukBarangMasukDrop {
  final int id;
  final String name;
  final String jenisSn;
  final int detailBarangMasukId;

  ProdukBarangMasukDrop({
    required this.id,
    required this.name,
    required this.jenisSn,
    required this.detailBarangMasukId,
  });

  factory ProdukBarangMasukDrop.fromJson(Map<String, dynamic> json) {
    return ProdukBarangMasukDrop(
      id: json['id'],
      name: json['name'],
      jenisSn: json['jenis_sn'],
      detailBarangMasukId: json['detial_barang_masuk_id'],
    );
  }
}
