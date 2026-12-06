import 'package:flutter_test/flutter_test.dart';
import 'discount_calculator.dart';

void main() {
  group('calculateDiscount', () {
    test('no voucher gives 0 discount', () {
      expect(calculateDiscount(500, null), 0);
    });

    test('flat discount is subtracted as is', () {
      final voucher = {'discountType': 'flat', 'discountValue': 50};
      expect(calculateDiscount(500, voucher), 50);
    });

    test('missing discountType defaults to flat', () {
      final voucher = {'discountValue': 30};
      expect(calculateDiscount(500, voucher), 30);
    });

    test('percent discount is calculated from fee', () {
      final voucher = {'discountType': 'percent', 'discountValue': 10};
      expect(calculateDiscount(500, voucher), 50);
    });

    test('percent discount is rounded', () {
      // 15% of 333 = 49.95 -> 50
      final voucher = {'discountType': 'percent', 'discountValue': 15};
      expect(calculateDiscount(333, voucher), 50);
    });

    test('percent discount is capped by maxDiscountAmount', () {
      // 50% of 1000 = 500, but max is 200
      final voucher = {
        'discountType': 'percent',
        'discountValue': 50,
        'maxDiscountAmount': 200,
      };
      expect(calculateDiscount(1000, voucher), 200);
    });

    test('flat discount is capped by maxDiscountAmount', () {
      final voucher = {
        'discountType': 'flat',
        'discountValue': 300,
        'maxDiscountAmount': 100,
      };
      expect(calculateDiscount(1000, voucher), 100);
    });

    test('discount never exceeds the fee', () {
      final voucher = {'discountType': 'flat', 'discountValue': 800};
      expect(calculateDiscount(500, voucher), 500);
    });

    test('zero fee gives zero discount', () {
      final voucher = {'discountType': 'percent', 'discountValue': 20};
      expect(calculateDiscount(0, voucher), 0);
    });

    test('missing discountValue gives zero discount', () {
      final voucher = {'discountType': 'flat'};
      expect(calculateDiscount(500, voucher), 0);
    });

    test('accepts double values from Firestore', () {
      final voucher = {'discountType': 'flat', 'discountValue': 75.0};
      expect(calculateDiscount(500, voucher), 75);
    });
  });
}
