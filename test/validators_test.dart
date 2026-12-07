import 'package:flutter_test/flutter_test.dart';
import 'package:darb_booking/utils/validators.dart';

void main() {
  group('name', () {
    test('accepts two-word English and Arabic names', () {
      expect(Validators.isValidName('Fatma Yousry'), isTrue);
      expect(Validators.isValidName('فاطمة يوسف'), isTrue);
    });
    test('rejects short or non-letter names', () {
      expect(Validators.isValidName('Al'), isFalse);
      expect(Validators.isValidName('Ahmed123'), isFalse);
      expect(Validators.isValidName('   '), isFalse);
    });
  });

  group('email', () {
    test('accepts valid emails', () {
      expect(Validators.isValidEmail('fatma@gmail.com'), isTrue);
      expect(Validators.isValidEmail('a.b@mail.eg'), isTrue);
    });
    test('rejects invalid emails', () {
      expect(Validators.isValidEmail('fatma@gmail'), isFalse);
      expect(Validators.isValidEmail('fatma.gmail.com'), isFalse);
    });
  });

  group('phone', () {
    test('accepts Egyptian mobile numbers', () {
      expect(Validators.isValidPhone('01012345678'), isTrue);
    });
    test('rejects wrong prefix or length', () {
      expect(Validators.isValidPhone('01312345678'), isFalse);
      expect(Validators.isValidPhone('0112345678'), isFalse);
    });
  });
}