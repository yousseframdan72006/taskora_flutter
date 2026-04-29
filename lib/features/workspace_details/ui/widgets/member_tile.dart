import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class MemberTile extends StatelessWidget {
  final String userId;
  final String name;
  final String role;
  final String currentUserRole;
  final VoidCallback onRemove;
  final Function(String) onChangeRole;

  const MemberTile({
    super.key,
    required this.userId,
    required this.name,
    required this.role,
    required this.currentUserRole,
    required this.onRemove,
    required this.onChangeRole,
  });

  @override
  Widget build(BuildContext context) {
    bool canManage = false;
    bool canChangeRole = false;

    if (currentUserRole == 'owner' && role != 'owner') {
      canManage = true;
      canChangeRole = true;
    } else if (currentUserRole == 'admin' && role == 'member') {
      canManage = true;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18.r,
            backgroundColor: AppColors.primary.withValues(alpha: 0.2),
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : '?',
              style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(child: Text(name, style: AppTextStyles.bodyMedium)),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text('role_${role.toLowerCase()}'.tr(),
                style:
                    AppTextStyles.caption.copyWith(color: AppColors.primary)),
          ),
          if (canManage)
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              color: AppColors.card,
              onSelected: (val) {
                if (val == 'remove') {
                  onRemove();
                } else if (val == 'make_admin') {
                  onChangeRole('admin');
                } else if (val == 'make_member') {
                  onChangeRole('member');
                }
              },
              itemBuilder: (context) => [
                if (canChangeRole && role == 'member')
                  PopupMenuItem(
                      value: 'make_admin', child: Text('role_admin'.tr())),
                if (canChangeRole && role == 'admin')
                  PopupMenuItem(
                      value: 'make_member', child: Text('role_member'.tr())),
                PopupMenuItem(
                    value: 'remove',
                    child: Text('delete'.tr(),
                        style: const TextStyle(color: Colors.red))),
              ],
            ),
        ],
      ),
    );
  }
}
