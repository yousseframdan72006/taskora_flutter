import 'package:flutter/material.dart';
import '../../../../../core/widgets/app_widgets.dart';
import 'package:easy_localization/easy_localization.dart';

class NotificationsEmptyState extends StatelessWidget {
  const NotificationsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyWidget(
      title: 'notif_empty_title'.tr(),
      subtitle: 'notif_empty_subtitle'.tr(),
      icon: Icons.notifications_active_outlined,
    );
  }
}
