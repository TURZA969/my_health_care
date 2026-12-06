import 'package:flutter_test/flutter_test.dart';
import 'validators.dart';

void main() {
  group('Validators.isValidPhone', () {
    test('11 digit number is valid', () {
      expect(Validators.isValidPhone('01712345678'), true);
    });

    test('surrounding spaces are trimmed', () {
      expect(Validators.isValidPhone('  01712345678  '), true);
    });

    test('10 digits is invalid', () {
      expect(Validators.isValidPhone('0171234567'), false);
    });

    test('12 digits is invalid', () {
      expect(Validators.isValidPhone('017123456789'), false);
    });

    test('letters are invalid', () {
      expect(Validators.isValidPhone('0171234567a'), false);
    });

    test('empty string is invalid', () {
      expect(Validators.isValidPhone(''), false);
    });
  });

  group('Validators.isValidTransactionId', () {
    test('10 uppercase letters/digits is valid', () {
      expect(Validators.isValidTransactionId('ABCD123456'), true);
    });

    test('lowercase letters are invalid', () {
      expect(Validators.isValidTransactionId('abcd123456'), false);
    });

    test('9 characters is invalid', () {
      expect(Validators.isValidTransactionId('ABCD12345'), false);
    });

    test('11 characters is invalid', () {
      expect(Validators.isValidTransactionId('ABCD1234567'), false);
    });

    test('special characters are invalid', () {
      expect(Validators.isValidTransactionId('ABCD12345!'), false);
    });

    test('empty string is invalid', () {
      expect(Validators.isValidTransactionId(''), false);
    });
  });

  group('Validators error messages', () {
    test('phoneError is null for empty input', () {
      expect(Validators.phoneError(''), isNull);
      expect(Validators.phoneError('   '), isNull);
    });

    test('phoneError is null for valid phone', () {
      expect(Validators.phoneError('01712345678'), isNull);
    });

    test('phoneError returns message for invalid phone', () {
      expect(
        Validators.phoneError('123'),
        'Phone number must be exactly 11 digits',
      );
    });

    test('txnError is null for empty input', () {
      expect(Validators.txnError(''), isNull);
    });

    test('txnError is null for valid transaction id', () {
      expect(Validators.txnError('ABCD123456'), isNull);
    });

    test('txnError returns message for invalid transaction id', () {
      expect(
        Validators.txnError('abc'),
        'Must be 10 characters: UPPERCASE letters & numbers only',
      );
    });
  });
}
