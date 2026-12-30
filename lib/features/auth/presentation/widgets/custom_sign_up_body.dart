import 'package:doctor_appointment_consultation_app/core/helpers/show_loading_dialog.dart';
import 'package:doctor_appointment_consultation_app/core/helpers/show_snack_bar.dart';
import 'package:doctor_appointment_consultation_app/core/routing/routes.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_colors.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_styles.dart';
import 'package:doctor_appointment_consultation_app/core/widgets/custom_elevated_button.dart';
import 'package:doctor_appointment_consultation_app/features/auth/data/models/app_user.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/bloc/bloc/auth_bloc.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/account.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/form_validation.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/form_validators.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/header_widget.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/sign_in_with_social_media.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomSignUpBody extends StatefulWidget {
  const CustomSignUpBody({super.key});

  @override
  State<CustomSignUpBody> createState() => _CustomSignUpBodyState();
}

class _CustomSignUpBodyState extends State<CustomSignUpBody> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _mobilePhoneController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isLoadingDialogVisible = false;

  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final user = AppUser(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
    context.read<AuthBloc>().add(RegisterEvent(user));
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _mobilePhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        switch (state) {
          case AuthBlocInitial():
            break;
          case AuthLoadingState():
            if (!_isLoadingDialogVisible) {
              _isLoadingDialogVisible = true;
              showLoadingDialog(context);
            }
          case AuthSuccessState():
            _dismissLoadingDialog(context);
            context.go(Routes.mainLayout);
          case AuthFailureState():
            _dismissLoadingDialog(context);
            showSnackBar(context, state);
        }
      },
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HeaderWidget(title: AppStrings.createAccount),
              const SizedBox(height: 36),
              FormValidation(
                label: AppStrings.fullName,
                hintText: AppStrings.enterFullName,
                controller: _fullNameController,
                validator: FormValidators.fullName,
                keyboardType: TextInputType.name,
              ),
              const SizedBox(height: 20),
              FormValidation(
                label: AppStrings.emailLabel,
                hintText: AppStrings.enterYourEmail,
                controller: _emailController,
                validator: FormValidators.email,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              FormValidation(
                label: AppStrings.password,
                hintText: AppStrings.enterPassword,
                controller: _passwordController,
                validator: FormValidators.password,
                keyboardType: TextInputType.visiblePassword,
                obscureText: !_isPasswordVisible,
                suffixIcon: IconButton(
                  onPressed: () => setState(
                    () => _isPasswordVisible = !_isPasswordVisible,
                  ),
                  tooltip: _isPasswordVisible
                      ? AppStrings.hidePassword
                      : AppStrings.showPassword,
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FormValidation(
                label: AppStrings.mobilePhone,
                hintText: AppStrings.enterMobilePhone,
                controller: _mobilePhoneController,
                validator: FormValidators.mobilePhone,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 36),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26.4),
                child: CustomElevatedButton(
                  textButton: AppStrings.createAccount,
                  onPressed: () => _submit(context),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  AppStrings.or,
                  style: AppStyles.textStyle22SemiBold.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const SignInWithSocialMedia(),
              const SizedBox(height: 38),
              const AccountWidget(
                prompt: AppStrings.alreadyHaveAccount,
                existAccount: AppStrings.signIn,
                route: Routes.login,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _dismissLoadingDialog(BuildContext context) {
    if (!_isLoadingDialogVisible) return;
    _isLoadingDialogVisible = false;
    hideLoadingDialog(context);
  }
}
