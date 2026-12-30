import 'package:doctor_appointment_consultation_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

void showSnackBar(BuildContext context, AuthFailureState state) {
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(state.errorMessage.tr())));
}
