int calculateDiscount(int fee, Map<String, dynamic>? voucher) {
  if (voucher == null) return 0;

  final discountType = (voucher['discountType'] ?? 'flat').toString();
  final discountValue = ((voucher['discountValue'] ?? 0) as num).toInt();
  final maxRaw = voucher['maxDiscountAmount'];

  int discount;
  if (discountType == 'percent') {
    discount = ((fee * discountValue) / 100).round();
  } else {
    discount = discountValue;
  }

  if (maxRaw != null) {
    final maxDiscount = (maxRaw as num).toInt();
    if (discount > maxDiscount) discount = maxDiscount;
  }
  if (discount > fee) discount = fee;
  return discount;
}
