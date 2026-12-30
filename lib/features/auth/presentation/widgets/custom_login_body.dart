import 'package:doctor_appointment_consultation_app/core/helpers/show_snack_bar.dart';
import 'package:doctor_appointment_consultation_app/core/routing/routes.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_colors.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_styles.dart';
import 'package:doctor_appointment_consultation_app/core/widgets/custom_elevated_button.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/account.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/forget_password_widget.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/form_validation.dart';
import 'package:doctor_appointment_consultation_app/core/utils/form_validators.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/header_widget.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/sign_in_with_social_media.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomLoginBody extends StatefulWidget {
  const CustomLoginBody({super.key});

  @override
  State<CustomLoginBody> createState() => _CustomLoginBodyState();
}

class _CustomLoginBodyState extends State<CustomLoginBody> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  void _submit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!mounted) return;
    context.read<AuthCubit>().signIn(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        switch (state) {
          case AuthInitial():
            break;
          case AuthLoadingState():
            break;
          case AuthSuccessState():
            context.go(Routes.mainLayout);
          case AuthFailureState():
            showSnackBar(context, state);
        }
      },
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HeaderWidget(title: AppStrings.welcome),
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.signIn.tr(),
                      style: AppStyles.textStyle26Bold.copyWith(
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppStrings.subTitle.tr(),
                      style: AppStyles.textStyle18Regular,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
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
                validator: FormValidators.loginPassword,
                keyboardType: TextInputType.visiblePassword,
                obscureText: !_isPasswordVisible,
                suffixIcon: IconButton(
                  onPressed: () =>
                      setState(() => _isPasswordVisible = !_isPasswordVisible),
                  tooltip: _isPasswordVisible
                      ? AppStrings.hidePassword.tr()
                      : AppStrings.showPassword.tr(),
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const ForgetPasswordWidget(),
              const SizedBox(height: 36),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26.4),
                child: BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) => CustomElevatedButton(
                    textButton: AppStrings.signIn,
                    isLoading: state is AuthLoadingState,
                    onPressed: state is AuthLoadingState
                        ? null
                        : () => _submit(context),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  AppStrings.or.tr(),
                  style: AppStyles.textStyle22SemiBold.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const SignInWithSocialMedia(),
              SizedBox(height: 38),
              const AccountWidget(existAccount: AppStrings.signUp),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
