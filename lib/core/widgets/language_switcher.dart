import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLanguage = context.locale.languageCode == 'ar'
        ? AppStrings.languageArabic
        : AppStrings.languageEnglish;

    return PopupMenuButton<Locale>(
      tooltip: AppStrings.language.tr(),
      initialValue: context.locale,
      position: PopupMenuPosition.under,
      onSelected: (locale) async {
        if (locale.languageCode == context.locale.languageCode) return;
        await context.setLocale(locale);
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: const Locale('en'),
          child: Text(AppStrings.languageEnglish.tr()),
        ),
        PopupMenuItem(
          value: const Locale('ar'),
          child: Text(AppStrings.languageArabic.tr()),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.language),
            const SizedBox(width: 6),
            Text(currentLanguage.tr()),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }
}
