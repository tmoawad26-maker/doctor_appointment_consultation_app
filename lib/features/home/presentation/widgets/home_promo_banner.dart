import 'package:doctor_appointment_consultation_app/core/utils/app_colors.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/core/utils/assets.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class HomePromoBanner extends StatelessWidget {
  const HomePromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 150,
        color: AppColors.primary,
        child: Stack(
          children: [
            PositionedDirectional(
              start: 14,
              top: 18,
              end: 115,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.medicalCenter.tr(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.textStyle20SemiBold.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    AppStrings.medicalCenterDescription.tr(),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 10,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              end: -10,
              bottom: 0,
              child: Image.asset(
                Assets.imagesIstockphoto,
                width: 135,
                height: 146,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
