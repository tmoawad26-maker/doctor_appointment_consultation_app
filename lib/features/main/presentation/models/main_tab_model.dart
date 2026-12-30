import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/core/utils/assets.dart';
import 'package:doctor_appointment_consultation_app/core/routing/routes.dart';

class MainTabModel {
  const MainTabModel({
    required this.label,
    required this.iconAsset,
    required this.route,
  });

  final String label;
  final String iconAsset;
  final String route;

  static const List<MainTabModel> tabs = [
    MainTabModel(
      label: AppStrings.homeTab,
      iconAsset: Assets.iconsHome,
      route: Routes.home,
    ),
    MainTabModel(
      label: AppStrings.appointmentsTab,
      iconAsset: Assets.iconsHour,
      route: Routes.appointments,
    ),
    MainTabModel(
      label: AppStrings.messagesTab,
      iconAsset: Assets.iconsMessage,
      route: Routes.messages,
    ),
    MainTabModel(
      label: AppStrings.profileTab,
      iconAsset: Assets.iconsProfile,
      route: Routes.profile,
    ),
  ];
}
