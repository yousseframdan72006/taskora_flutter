import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/helpers/shared_pref_helper.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../main.dart';
import 'profile_menu_tile.dart';

class ProfileThemeTile extends StatelessWidget {
  const ProfileThemeTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: TaskoraApp.themeNotifier,
      builder: (context, mode, _) {
        String modeName = 'theme_system'.tr();
        if (mode == ThemeMode.light) modeName = 'theme_light'.tr();
        if (mode == ThemeMode.dark) modeName = 'theme_dark'.tr();

        return ProfileMenuTile(
          title: 'app_theme'.tr(),
          icon: mode == ThemeMode.light
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
          trailing: Text(modeName,
              style: AppTextStyles.caption.copyWith(color: AppColors.primary)),
          onTap: () async {
            ThemeMode newMode = ThemeMode.system;
            if (mode == ThemeMode.system) {
              newMode = ThemeMode.light;
            } else if (mode == ThemeMode.light) {
              newMode = ThemeMode.dark;
            }

            TaskoraApp.themeNotifier.value = newMode;
            await SharedPrefHelper.saveThemeMode(newMode.name);
          },
        ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1);
      },
    );
  }
}
