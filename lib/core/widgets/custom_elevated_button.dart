import 'package:doctor_appointment_consultation_app/core/utils/app_colors.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.textButton,
    required this.onPressed,
    this.width,
    this.height,
    this.isLoading = false,
  });
  final String textButton;
  final VoidCallback? onPressed;
  final double? width, height;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: AppColors.primary,
        minimumSize: Size(width ?? double.infinity, height ?? 60),
      ),
      child: isLoading
          ? SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppColors.white,
              ),
            )
          : Text(
              textButton.tr(),
              style: AppStyles.textStyle20SemiBold.copyWith(
                color: AppColors.white,
              ),
            ),
    );
  }
}
