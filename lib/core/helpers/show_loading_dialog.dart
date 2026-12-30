import 'package:doctor_appointment_consultation_app/core/utils/app_colors.dart';
import 'package:doctor_appointment_consultation_app/core/widgets/loading_indicator_widget.dart';
import 'package:material_ui/material_ui.dart';

void showLoadingDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: AppColors.barriarColor,
    builder: (_) => const LoadingIndicatorWidget(),
  );
}

void hideLoadingDialog(BuildContext context) {
  Navigator.of(context, rootNavigator: true).pop();
}
