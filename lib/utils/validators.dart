class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? minLength(String? value, int length) {
    if (value == null || value.length < length) {
      return 'Minimum $length characters required';
    }
    return null;
  }

  static String? number(String? value) {
    if (value == null || int.tryParse(value) == null) {
      return 'Enter valid number';
    }
    return null;
  }
}

