import 'package:flutter_test/flutter_test.dart';
import 'package:my_health_care/notification_service.dart';

void main() {
  group('NotificationService.safeNotificationId', () {
    test('same docId and doseIndex always give the same id', () {
      expect(NotificationService.safeNotificationId('doc123', 0),
          NotificationService.safeNotificationId('doc123', 0));
    });

    test('id is never negative', () {
      for (final doc in ['a', 'doc123', 'zzzzzzzzzz', '']) {
        expect(NotificationService.safeNotificationId(doc, 0),
            greaterThanOrEqualTo(0));
      }
    });

    test('base id stays under 1,000,000', () {
      final id = NotificationService.safeNotificationId('someDocumentId', 0);
      expect(id, lessThan(1000000));
    });

    test('each dose index gives a different id for the same medicine', () {
      final ids = {
        for (var i = 0; i < 4; i++)
          NotificationService.safeNotificationId('doc123', i)
      };
      expect(ids.length, 4);
    });

    test('doseIndex is added to the base id', () {
      final base = NotificationService.safeNotificationId('doc123', 0);
      expect(NotificationService.safeNotificationId('doc123', 2), base + 2);
    });
  });
}
