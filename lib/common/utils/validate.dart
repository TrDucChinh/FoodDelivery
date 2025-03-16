class Validate {
  /// Kiểm tra xem chuỗi có phải là email hợp lệ không.
  static bool isEmail(String email) {
    if (email.isEmpty) return false;
    final String pattern =
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    return RegExp(pattern).hasMatch(email);
  }

  /// Kiểm tra xem chuỗi có phải là số điện thoại hợp lệ không (10-12 số).
  static bool isPhone(String phone) {
    if (phone.isEmpty) return false;
    final String pattern = r'^(?:[+0]9)?[0-9]{10,12}$';
    return RegExp(pattern).hasMatch(phone);
  }

  /// Kiểm tra xem mật khẩu có hợp lệ không (ít nhất 8 ký tự, có chữ & số, có thể thêm ký tự đặc biệt).
  static bool isPassword(String password) {
    if (password.isEmpty) return false;
    final String pattern = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]{8,}$';
    return RegExp(pattern).hasMatch(password);
  }

  /// Kiểm tra xem chuỗi có phải là tên hợp lệ không (chữ cái và khoảng trắng, hỗ trợ dấu tiếng Việt).
  static bool isName(String name) {
    if (name.isEmpty) return false;
    final String pattern = r'^[a-zA-ZÀ-ỹ\s]+$';
    return RegExp(pattern, caseSensitive: false).hasMatch(name);
  }

  /// Kiểm tra xem chuỗi có phải là số hay không.
  static bool isNumber(String number) {
    if (number.isEmpty) return false;
    final String pattern = r'^[0-9]+$';
    return RegExp(pattern).hasMatch(number);
  }
}
