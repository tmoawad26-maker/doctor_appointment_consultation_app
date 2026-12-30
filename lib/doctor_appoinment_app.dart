import 'package:doctor_appointment_consultation_app/core/routing/app_router.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class DoctorAppoinmentApp extends StatelessWidget {
  const DoctorAppoinmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName.tr(),
      debugShowCheckedModeBanner: false,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: [
        ...context.localizationDelegates,
        GlobalMaterialLocalizations.delegate,
      ],
      routerConfig: AppRouter.createRouter,
    );
  }
}
