import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.language_rounded, size: 80.sp, color: AppColors.primary)
                  .animate().scale(delay: 200.ms).fadeIn(),
              SizedBox(height: 32.h),
              Text(
                'select_language'.tr(),
                style: AppTextStyles.h1,
                textAlign: TextAlign.center,
              ).animate().slideY(begin: 0.2).fadeIn(delay: 300.ms),
              SizedBox(height: 48.h),
              _LanguageButton(
                title: 'english'.tr(),
                locale: 'en',
              ).animate().fadeIn(delay: 400.ms),
              SizedBox(height: 16.h),
              _LanguageButton(
                title: 'arabic'.tr(),
                locale: 'ar',
              ).animate().fadeIn(delay: 500.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  final String title;
  final String locale;

  const _LanguageButton({required this.title, required this.locale});

  @override
  Widget build(BuildContext context) {
    final isSelected = context.locale.languageCode == locale;
    return AppButton(
      text: title,
      color: isSelected ? AppColors.primary : AppColors.card,
      onTap: () async {
        await context.setLocale(Locale(locale));
        await SharedPrefHelper.saveLanguage(locale);
        if (context.mounted) {
          final isLoggedIn = await SharedPrefHelper.isLoggedIn();
          if (!context.mounted) return;
          if (isLoggedIn) {
            final hasWorkspace = await SharedPrefHelper.getHasWorkspace();
            context.pushAndRemoveUntil(hasWorkspace ? Routes.workspaceDashboard : Routes.createWorkspace);
          } else {
            context.pushAndRemoveUntil(Routes.login);
          }
        }
      },
    );
  }
}
