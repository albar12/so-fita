class BatalSnTransferIdDto {
  final int snTransferId;
  final int detailTransferId;

  BatalSnTransferIdDto({required this.snTransferId, required this.detailTransferId});

  Map<String, dynamic> toJson() {
    return {"sn_transfer_id": snTransferId, "detail_transfer_id": detailTransferId};
  }
}
