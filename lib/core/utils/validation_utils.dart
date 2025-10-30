import 'package:flutter/material.dart';

class ValidationUtils {
  // Required field validator
  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return fieldName != null 
          ? '$fieldName is required' 
          : 'This field is required';
    }
    return null;
  }

  // Email validator
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    // final emailRegex = RegExp(
    //   r'^[a-zA-Z0-9.!#$%&\'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*\$'
    // );
//     final emailRegex = RegExp(
//   r'^[a-zA-Z0-9.!#$%&\'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$'
// );
    
//     if (!emailRegex.hasMatch(value)) {
//       return 'Please enter a valid email address';
//     }
    return null;
  }

  // Password validator
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    
    if (!value.contains(RegExp(r'[!@#\$%^&*(),.?\":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }
    
    return null;
  }

  // Phone number validator
  static String? validatePhoneNumber(String? value, {bool isRequired = true}) {
    if (value == null || value.isEmpty) {
      return isRequired ? 'Phone number is required' : null;
    }
    
    final phoneRegex = RegExp(r'^[0-9]{10,15}\$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }
    
    return null;
  }

  // Confirm password validator
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (value != password) {
      return 'Passwords do not match';
    }
    
    return null;
  }

  // Numeric field validator
  static String? validateNumeric(String? value, {String? fieldName, double? min, double? max}) {
    if (value == null || value.isEmpty) {
      return fieldName != null 
          ? '$fieldName is required' 
          : 'This field is required';
    }
    
    final number = double.tryParse(value);
    if (number == null) {
      return 'Please enter a valid number';
    }
    
    if (min != null && number < min) {
      return 'Value must be greater than or equal to $min';
    }
    
    if (max != null && number > max) {
      return 'Value must be less than or equal to $max';
    }
    
    return null;
  }

  // Date validator
  static String? validateDate(DateTime? date, {bool isRequired = true}) {
    if (date == null) {
      return isRequired ? 'Date is required' : null;
    }
    
    final now = DateTime.now();
    if (date.isAfter(now)) {
      return 'Date cannot be in the future';
    }
    
    return null;
  }

  // Form validator that combines multiple validators
  static String? validateFormField({
    required String? value,
    bool isRequired = true,
    String? fieldName,
    String? Function(String?)? customValidator,
    List<String? Function(String?)> validators = const [],
  }) {
    // Check if field is required
    if (isRequired) {
      final requiredError = validateRequired(value, fieldName: fieldName);
      if (requiredError != null) return requiredError;
    } else if (value == null || value.isEmpty) {
      return null; // If not required and empty, no need to run other validators
    }

    // Run custom validator if provided
    if (customValidator != null) {
      final customError = customValidator(value);
      if (customError != null) return customError;
    }

    // Run additional validators
    for (final validator in validators) {
      final error = validator(value);
      if (error != null) return error;
    }

    return null;
  }

  // Validate a form and show error messages
  static bool validateForm(GlobalKey<FormState> formKey, {bool showSnackBar = false}) {
    final form = formKey.currentState;
    if (form == null) return false;

    final isValid = form.validate();
    if (!isValid && showSnackBar) {
      // You can add a snackbar here if needed
    }

    return isValid;
  }
}
