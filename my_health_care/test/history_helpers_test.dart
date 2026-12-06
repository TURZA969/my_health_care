import 'dart:ui' show Color;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_health_care/history_screen.dart';

void main() {
  group('formatDate', () {
    test('formats a Firestore Timestamp', () {
      final ts = Timestamp.fromDate(DateTime(2026, 3, 5, 14, 30));
      expect(formatDate(ts), '05 Mar 2026, 02:30 PM');
    });

    test('formats a valid date string', () {
      expect(formatDate('2026-03-05'), '05 Mar 2026');
    });

    test('returns the original text if string is not a date', () {
      expect(formatDate('Tomorrow'), 'Tomorrow');
    });

    test('returns "-" for null', () {
      expect(formatDate(null), '-');
    });

    test('returns "-" for unsupported type', () {
      expect(formatDate(12345), '-');
    });
  });

  group('receiptNumberOrNull', () {
    test('returns the receipt number when present', () {
      expect(receiptNumberOrNull({'receiptNumber': 'MHC-260305-1234567'}),
          'MHC-260305-1234567');
    });

    test('returns "null" when field is missing', () {
      expect(receiptNumberOrNull({}), 'null');
    });

    test('returns "null" when field is null', () {
      expect(receiptNumberOrNull({'receiptNumber': null}), 'null');
    });

    test('returns "null" when field is empty string', () {
      expect(receiptNumberOrNull({'receiptNumber': ''}), 'null');
    });
  });

  group('isPendingStatus', () {
    test('true for "pending"', () {
      expect(isPendingStatus({'status': 'pending'}), true);
    });

    test('is case-insensitive', () {
      expect(isPendingStatus({'status': 'Pending'}), true);
    });

    test('false for other statuses', () {
      expect(isPendingStatus({'status': 'approved'}), false);
    });

    test('false when status is missing', () {
      expect(isPendingStatus({}), false);
    });
  });

  group('isSoftDeleted', () {
    test('true when deletedByUser is true', () {
      expect(isSoftDeleted({'deletedByUser': true}), true);
    });

    test('false when deletedByUser is false', () {
      expect(isSoftDeleted({'deletedByUser': false}), false);
    });

    test('false when field is missing', () {
      expect(isSoftDeleted({}), false);
    });
  });

  group('isRestorableWithin60Days', () {
    test('false if item was never deleted', () {
      expect(isRestorableWithin60Days({}), false);
    });

    test('true if deleted but no deletedAt timestamp (old data)', () {
      expect(isRestorableWithin60Days({'deletedByUser': true}), true);
    });

    test('true if deleted 10 days ago', () {
      final data = {
        'deletedByUser': true,
        'deletedAt': Timestamp.fromDate(
            DateTime.now().subtract(const Duration(days: 10))),
      };
      expect(isRestorableWithin60Days(data), true);
    });

    test('true if deleted 59 days ago', () {
      final data = {
        'deletedByUser': true,
        'deletedAt': Timestamp.fromDate(
            DateTime.now().subtract(const Duration(days: 59))),
      };
      expect(isRestorableWithin60Days(data), true);
    });

    test('false if deleted 61 days ago', () {
      final data = {
        'deletedByUser': true,
        'deletedAt': Timestamp.fromDate(
            DateTime.now().subtract(const Duration(days: 61))),
      };
      expect(isRestorableWithin60Days(data), false);
    });
  });

  group('StatusColors', () {
    test('approved/completed/delivered are green', () {
      for (final s in ['approved', 'completed', 'delivered']) {
        expect(StatusColors.bg(s), const Color(0xFFE6F7EE));
        expect(StatusColors.fg(s), const Color(0xFF1B9C63));
      }
    });

    test('pending is orange', () {
      expect(StatusColors.bg('pending'), const Color(0xFFFFF4E0));
      expect(StatusColors.fg('pending'), const Color(0xFFE08E0B));
    });

    test('rejected/cancelled/canceled are red', () {
      for (final s in ['rejected', 'cancelled', 'canceled']) {
        expect(StatusColors.bg(s), const Color(0xFFFDE8E8));
        expect(StatusColors.fg(s), const Color(0xFFE0413F));
      }
    });

    test('status matching ignores case', () {
      expect(StatusColors.fg('APPROVED'), const Color(0xFF1B9C63));
    });

    test('unknown status falls back to grey', () {
      expect(StatusColors.bg('something'), const Color(0xFFE8ECF3));
      expect(StatusColors.fg('something'), const Color(0xFF5C6B85));
    });
  });
}
