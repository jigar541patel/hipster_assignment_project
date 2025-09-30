String? validateEmail(String value) {
  if (value.isEmpty) {
    return 'Please enter your email';
  }
  final emailRegex =
      RegExp(r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
  if (!emailRegex.hasMatch(value)) {
    return 'Please enter a valid email address';
  }
  return null; // No error
}
String? validateEmailOrPhoneNumber(String value) {
  // Regular expression for a standard email format
  final emailRegex = RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+');

  // Regular expression for a standard 10-digit phone number
  final phoneRegex = RegExp(r'^[0-9]{10}$');

  if (value.isEmpty) {
    return 'Please enter an email or phone number';
  } else if (emailRegex.hasMatch(value)) {
    return null; // The input is a valid email
  } else if (phoneRegex.hasMatch(value)) {
    return null; // The input is a valid phone number
  } else {
    return 'Please enter a valid email or 10-digit phone number';
  }
}


String? validateFullName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Full name is required.";
  } else if (!RegExp(r"^[a-zA-Z]+(\s[a-zA-Z]+)+$").hasMatch(value)) {
    return "Enter a valid full name (e.g., John Doe).";
  }
  return null; // No error
}

String? validatePassword(String value) {
  //final passwordRegex = RegExp(r'^(?=.*[a-zA-Z])(?=.*[0-9])[a-zA-Z0-9]+$');

  if (value.isEmpty) {
    return 'Please enter your password';
  }
  // else if (!passwordRegex.hasMatch(value)) {
  //   return 'Password must be alphanumeric';
  // }
  else if (value.length < 6) {
    return 'Password must be at least 8 characters long';
  }
  return null;
}
