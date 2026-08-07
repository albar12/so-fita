class EditQtyTransferSpDto {
  final int qtyInput;
  final int detailTransferId;
  final int? transferId;
  final String? status;

  EditQtyTransferSpDto({
    required this.qtyInput,
    required this.detailTransferId,
    this.transferId,
    this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      "qty_input": qtyInput,
      "detail_transfer_id": detailTransferId,
      "transfer_id": transferId,
      "status": status,
    };
  }
}
