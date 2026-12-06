/// Phone ও Transaction ID যাচাই করার লজিক।
/// আগে এই কোড appointment_screen.dart ও lab_test_screen.dart-এ
/// কপি করা ছিল; এখন এক জায়গায় রাখা হলো যাতে টেস্ট করা যায়।
class Validators {
  /// ঠিক ১১টা ডিজিট হতে হবে।
  static bool isValidPhone(String phone) {
    return RegExp(r'^\d{11}$').hasMatch(phone.trim());
  }

  /// ঠিক ১০ অক্ষর: শুধু বড় হাতের ইংরেজি অক্ষর (A-Z) ও সংখ্যা।
  static bool isValidTransactionId(String txn) {
    return RegExp(r'^[A-Z0-9]{10}$').hasMatch(txn.trim());
  }

  /// খালি হলে null (এরর দেখাবে না), ভুল হলে এরর মেসেজ।
  static String? phoneError(String phone) {
    if (phone.trim().isEmpty) return null;
    return isValidPhone(phone)
        ? null
        : 'Phone number must be exactly 11 digits';
  }

  static String? txnError(String txn) {
    if (txn.trim().isEmpty) return null;
    return isValidTransactionId(txn)
        ? null
        : 'Must be 10 characters: UPPERCASE letters & numbers only';
  }
}
