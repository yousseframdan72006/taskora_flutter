import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/shared_pref_helper.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import 'profile_menu_tile.dart';

class ProfileLanguageTile extends StatelessWidget {
  const ProfileLanguageTile({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    return ProfileMenuTile(
      title: 'change_language'.tr(),
      icon: Icons.language_rounded,
      trailing: Text(
        isArabic ? 'العربية' : 'English',
        style: AppTextStyles.caption.copyWith(color: AppColors.primary),
      ),
      onTap: () async {
        final newLocale = isArabic ? const Locale('en') : const Locale('ar');
        await context.setLocale(newLocale);
        await SharedPrefHelper.saveLanguage(newLocale.languageCode);
        if (context.mounted) {
          context.pushAndRemoveUntil(Routes.workspaceDashboard);
        }
      },
    ).animate().fadeIn(delay: 350.ms).slideX(begin: -0.1);
  }
}
