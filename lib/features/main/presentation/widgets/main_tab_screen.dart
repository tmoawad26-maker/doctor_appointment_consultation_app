import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_styles.dart';
import 'package:doctor_appointment_consultation_app/core/widgets/language_switcher.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class HourTabScreen extends StatelessWidget {
  const HourTabScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          AppStrings.appointmentsTab.tr(),
          style: AppStyles.textStyle22SemiBold,
        ),
      ),
    );
  }
}

class MessageTabScreen extends StatelessWidget {
  const MessageTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          AppStrings.messagesTab.tr(),
          style: AppStyles.textStyle22SemiBold,
        ),
      ),
    );
  }
}

class ProfileTabScreen extends StatelessWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.profileTab.tr(),
              style: AppStyles.textStyle22SemiBold,
            ),
            const SizedBox(height: 20),
            const LanguageSwitcher(),
          ],
        ),
      ),
    );
  }
}
