import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:easy_localization/easy_localization.dart';

class FormValidators {
  const FormValidators._();

  static final RegExp _passwordPattern = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$',
  );
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final RegExp _mobilePhonePattern = RegExp(r'^(011|012|015)\d{8}$');
  static String? email(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return AppStrings.emailRequired.tr();
    if (!_emailPattern.hasMatch(email)) {
      return AppStrings.invalidEmail.tr();
    }
    return null;
  }

  static String? fullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.fullNameRequired.tr();
    }
    return null;
  }

  static String? mobilePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.mobilePhoneRequired.tr();
    }
    if (!_mobilePhonePattern.hasMatch(value.trim())) {
      return AppStrings.invalidMobilePhone.tr();
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return AppStrings.passwordRequired.tr();
    if (!_passwordPattern.hasMatch(value)) {
      return AppStrings.invalidPassword.tr();
    }
    return null;
  }

  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) return AppStrings.passwordRequired.tr();
    return null;
  }
}
