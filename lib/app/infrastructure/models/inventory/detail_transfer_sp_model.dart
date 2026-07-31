class DetailTransferSpModel {
  final TransferSpDetailModel transferSpDetailModel;
  final List<ProdukTransferSp> produks;
  final List<ProdukTransferSpDrop> produkDropdown;

  DetailTransferSpModel({
    required this.transferSpDetailModel,
    required this.produks,
    required this.produkDropdown,
  });

  factory DetailTransferSpModel.fromJson(Map<String, dynamic> json) {
    return DetailTransferSpModel(
      transferSpDetailModel: TransferSpDetailModel.fromJson(json['transfer_sp']),
      produks: List<ProdukTransferSp>.from(
        json['produks'].map((e) => ProdukTransferSp.fromJson(e)),
      ),
      produkDropdown: List<ProdukTransferSpDrop>.from(
        json['produk_dropdown'].map((e) => ProdukTransferSpDrop.fromJson(e)),
      ),
    );
  }
}

class TransferSpDetailModel {
  final String transferId;
  final String noDokument;
  final String tglTransfer;
  final String jamTransfer;
  final String? keterangan;
  final String totalProduk;
  final String vendorId;
  final String spId;
  final String bankId;
  final String diserahkan;
  final String tujuanSpId;
  final String diterima;
  final String status;
  final String pengirim;
  final String penerima;
  final String servicePoint;
  final String spServicePoint;
  final String alamat;
  final String alamatTujuan;
  final String vendor;
  final String namaBank;

  TransferSpDetailModel({
    required this.transferId,
    required this.noDokument,
    required this.tglTransfer,
    required this.jamTransfer,
    this.keterangan,
    required this.totalProduk,
    required this.vendorId,
    required this.spId,
    required this.bankId,
    required this.diserahkan,
    required this.tujuanSpId,
    required this.diterima,
    required this.status,
    required this.pengirim,
    required this.penerima,
    required this.servicePoint,
    required this.spServicePoint,
    required this.alamat,
    required this.alamatTujuan,
    required this.vendor,
    required this.namaBank,
  });

  factory TransferSpDetailModel.fromJson(Map<String, dynamic> json) {
    return TransferSpDetailModel(
      transferId: json['transfer_id'],
      noDokument: json['no_dokument'],
      tglTransfer: json['tgl_transfer'],
      jamTransfer: json['jam_transfer'],
      keterangan: json['keterangan'],
      totalProduk: json['total_produk'],
      vendorId: json['vendor_id'],
      spId: json['sp_id'],
      bankId: json['bank_id'],
      diserahkan: json['diserahkan'],
      tujuanSpId: json['tujuan_sp_id'],
      diterima: json['diterima'],
      status: json['status'],
      pengirim: json['pengirim'],
      penerima: json['penerima'],
      servicePoint: json['service_point'],
      spServicePoint: json['sp_service_point'],
      alamat: json['alamat'],
      alamatTujuan: json['alamat_tujuan'],
      vendor: json['vendor'],
      namaBank: json['nama_bank'],
    );
  }
}

class ProdukTransferSp {
  final String transferId;
  final String produk;
  final String qty;
  final String jenisSn;
  final String? qtyInput;
  final String kategori;
  final String detailTransferId;
  final String? cekPeripheral;

  ProdukTransferSp({
    required this.transferId,
    required this.produk,
    required this.qty,
    required this.jenisSn,
    this.qtyInput,
    required this.kategori,
    required this.detailTransferId,
    this.cekPeripheral,
  });

  factory ProdukTransferSp.fromJson(Map<String, dynamic> json) {
    return ProdukTransferSp(
      transferId: json['transfer_id'],
      produk: json['produk'],
      qty: json['qty'],
      jenisSn: json['jenis_sn'],
      qtyInput: json['qty_input'],
      kategori: json['kategori'],
      detailTransferId: json['detail_transfer_id'],
      cekPeripheral: json['cekPeripheral'],
    );
  }
}

class ProdukTransferSpDrop {
  final int id;
  final String name;
  final String jenisSn;
  final int detailTransferId;

  ProdukTransferSpDrop({
    required this.id,
    required this.name,
    required this.jenisSn,
    required this.detailTransferId,
  });

  factory ProdukTransferSpDrop.fromJson(Map<String, dynamic> json) {
    return ProdukTransferSpDrop(
      id: json['id'],
      name: json['name'],
      jenisSn: json['jenis_sn'],
      detailTransferId: json['detail_transfer_id'],
    );
  }
}
