import 'package:doctor_appointment_consultation_app/core/di/service_locator.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/entities/authenticated_user.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:doctor_appointment_consultation_app/features/home/presentation/widgets/featured_doctor_card.dart';
import 'package:doctor_appointment_consultation_app/features/home/presentation/widgets/home_category_chip.dart';
import 'package:doctor_appointment_consultation_app/features/home/presentation/widgets/home_header.dart';
import 'package:doctor_appointment_consultation_app/features/home/presentation/widgets/home_promo_banner.dart';
import 'package:doctor_appointment_consultation_app/features/home/presentation/widgets/home_search_field.dart';
import 'package:doctor_appointment_consultation_app/features/home/presentation/widgets/home_section_heading.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _categories = <String>[
    AppStrings.dental,
    AppStrings.therapist,
    AppStrings.surgery,
    AppStrings.cardiology,
  ];

  @override
  Widget build(BuildContext context) {
    final user = getIt<GetCurrentUserUseCase>().call();

    return Scaffold(
      backgroundColor: const Color(0xffF7FAFA),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  HomeHeader(displayName: _displayName(user)),
                  const SizedBox(height: 20),
                  const HomeSearchField(),
                  const SizedBox(height: 20),
                  const HomePromoBanner(),
                  const SizedBox(height: 26),
                  const HomeSectionHeading(title: AppStrings.categories),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 54,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 10),
                      itemBuilder: (context, index) => HomeCategoryChip(
                        title: _categories[index],
                        selected: index == 0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const HomeSectionHeading(title: AppStrings.allDoctors),
                  const SizedBox(height: 14),
                  const FeaturedDoctorCard(),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _displayName(AuthenticatedUser? user) {
    if (user == null) return AppStrings.guestDoctorName.tr();

    final name = user.displayName?.trim();
    if (name != null && name.isNotEmpty) return name;

    final email = user.email.trim();
    if (email.contains('@')) {
      final localPart = email.substring(0, email.indexOf('@')).trim();
      if (localPart.isNotEmpty) return localPart;
    }

    return AppStrings.guestDoctorName.tr();
  }
}
