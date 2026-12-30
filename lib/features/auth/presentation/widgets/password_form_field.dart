import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_strings.dart';
import 'form_validation.dart';
import '../../../../core/utils/form_validators.dart';

class PasswordFormField extends StatefulWidget {
  final TextEditingController controller;

  const PasswordFormField({super.key, required this.controller});

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return FormValidation(
      label: AppStrings.password,
      hintText: AppStrings.enterPassword,
      controller: widget.controller,
      validator: FormValidators.password,
      keyboardType: TextInputType.visiblePassword,
      obscureText: !_isPasswordVisible,
      suffixIcon: IconButton(
        onPressed: () =>
            setState(() => _isPasswordVisible = !_isPasswordVisible),
        tooltip: _isPasswordVisible
            ? AppStrings.hidePassword.tr()
            : AppStrings.showPassword.tr(),
        icon: Icon(
          _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
