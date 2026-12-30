import 'package:doctor_appointment_consultation_app/core/utils/app_styles.dart';
import 'package:doctor_appointment_consultation_app/core/widgets/language_switcher.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        const SizedBox(height: 16),
        const Align(
          alignment: AlignmentDirectional.centerEnd,
          child: LanguageSwitcher(),
        ),
        const SizedBox(height: 8),
        Text(
          title.tr(),
          style: AppStyles.textStyle26Bold,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
