/// ভাউচার (flat / percent) থেকে টাকার ডিসকাউন্ট হিসাব করে।
/// আগে এটা appointment_screen.dart ও lab_test_screen.dart-এর
/// `_calculateDiscount` মেথডে ছিল।
int calculateDiscount(int fee, Map<String, dynamic>? voucher) {
  if (voucher == null) return 0;

  final discountType = (voucher['discountType'] ?? 'flat').toString();
  final discountValue = ((voucher['discountValue'] ?? 0) as num).toInt();
  final maxDiscount =
      ((voucher['maxDiscountAmount'] ?? discountValue) as num).toInt();

  int discount;
  if (discountType == 'percent') {
    discount = ((fee * discountValue) / 100).round();
  } else {
    discount = discountValue;
  }

  if (discount > maxDiscount) discount = maxDiscount;
  if (discount > fee) discount = fee;
  return discount;
}
