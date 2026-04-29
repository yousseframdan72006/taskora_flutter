import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/models/notification_model.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../cubit/notifications_list_cubit.dart';
import 'notification_tile.dart';

class NotificationsListContent extends StatelessWidget {
  final List<NotificationModel> notifications;
  const NotificationsListContent({super.key, required this.notifications});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: AppColors.card,
      onRefresh: () => context.read<NotificationsListCubit>().load(),
      child: ListView.builder(
        padding: EdgeInsets.all(20.w),
        itemCount: notifications.length,
        itemBuilder: (_, i) => NotificationTile(notification: notifications[i])
            .animate()
            .fadeIn(delay: Duration(milliseconds: i * 60))
            .slideX(begin: 0.1),
      ),
    );
  }
}
