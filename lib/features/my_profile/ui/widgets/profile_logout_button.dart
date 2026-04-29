import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:taskora/core/widgets/app_widgets.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/shared_pref_helper.dart';
import '../../../../../core/widgets/app_button.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/services/push_notifications_service.dart';
import '../../data/repo/my_profile_repo.dart' as import_repo;

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: 'logout'.tr(),
      color: AppColors.error,
      isOutlined: true,
      onTap: () async {
        // Show a simple loading indicator
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => Center(child: const LoadingWidget(size: 24)),
        );

        // Call backend logout
        await getIt<import_repo.MyProfileRepo>().logout();
        await PushNotificationsService.removeDeviceToken();
        await SharedPrefHelper.clearAuthData();
        resetAllDataCubits();
        if (context.mounted) {
          Navigator.pop(context); // close dialog
          context.pushAndRemoveUntil(Routes.login);
        }
      },
    ).animate().fadeIn(delay: 400.ms);
  }
}
