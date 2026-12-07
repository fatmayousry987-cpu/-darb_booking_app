class Validators {
  Validators._();

  static final _nameRegex = RegExp(r'^[a-zA-Zء-ي\s]{3,}$');
  static final _phoneRegex = RegExp(r'^(010|011|012|015)[0-9]{8}$');
  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static bool isValidName(String value) => _nameRegex.hasMatch(value.trim());
  static bool isValidPhone(String value) => _phoneRegex.hasMatch(value.trim());
  static bool isValidEmail(String value) => _emailRegex.hasMatch(value.trim());
}