import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/notifications_list_cubit.dart';
import '../cubit/notifications_list_state.dart';
import 'widgets/notifications_empty_state.dart';
import 'widgets/notifications_list_content.dart';

class NotificationsListScreen extends StatelessWidget {
  const NotificationsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NotificationsListCubit>()..load(),
      child: const _NotificationsListView(),
    );
  }
}

class _NotificationsListView extends StatefulWidget {
  const _NotificationsListView();

  @override
  State<_NotificationsListView> createState() => _NotificationsListViewState();
}

class _NotificationsListViewState extends State<_NotificationsListView> {
  // Capture the cubit reference early so we can safely call it in dispose()
  // (context.read is unsafe after widget is unmounted)
  late final NotificationsListCubit _cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _cubit = context.read<NotificationsListCubit>();
  }

  @override
  void dispose() {
    // Mark all as read when user leaves — optimistic + fire-and-forget API call
    _cubit.markAllAsRead();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: AppBar(
        backgroundColor: AppColors.bgBase,
        title: Text('notifications'.tr(), style: AppTextStyles.h2),
        actions: [
          // "Mark all read" button visible only when there are unread items
          BlocBuilder<NotificationsListCubit, NotificationsListState>(
            builder: (context, state) {
              if (state is! NotificationsListSuccess) return const SizedBox();
              final hasUnread =
                  state.notifications.any((n) => n.readAt == null);
              if (!hasUnread) return const SizedBox();
              return TextButton.icon(
                onPressed: () => _cubit.markAllAsRead(),
                icon: Icon(Icons.done_all_rounded,
                    size: 18, color: AppColors.primary),
                label: Text(
                  'mark_all_read'.tr(),
                  style:
                      AppTextStyles.caption.copyWith(color: AppColors.primary),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<NotificationsListCubit, NotificationsListState>(
        builder: (context, state) => switch (state) {
          NotificationsListLoading() =>
            const ShimmerList(itemCount: 7, itemHeight: 80),
          NotificationsListFailure(:final message) => AppErrorWidget(
              message: message,
              onRetry: () => _cubit.load(),
            ),
          NotificationsListSuccess(:final notifications) =>
            notifications.isEmpty
                ? const NotificationsEmptyState()
                : NotificationsListContent(notifications: notifications),
          _ => const SizedBox(),
        },
      ),
    );
  }
}
