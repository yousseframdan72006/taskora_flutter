import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/models/workspace_model.dart';
import 'invite_card.dart';

class InvitesListWidget extends StatelessWidget {
  final List<InviteModel> invites;
  const InvitesListWidget({super.key, required this.invites});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(20.w),
      itemCount: invites.length,
      itemBuilder: (_, i) => InviteCard(invite: invites[i])
          .animate()
          .fadeIn(delay: Duration(milliseconds: i * 80))
          .slideY(begin: 0.2),
    );
  }
}
