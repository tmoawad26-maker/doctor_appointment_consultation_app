import 'package:doctor_appointment_consultation_app/core/di/service_locator.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:doctor_appointment_consultation_app/features/auth/presentation/widgets/custom_sign_up_body.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: const Scaffold(body: SafeArea(child: CustomSignUpBody())),
    );
  }
}
