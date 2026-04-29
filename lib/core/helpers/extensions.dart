import 'package:flutter/material.dart';
import '../routing/routes.dart';

extension NavigationExtension on BuildContext {
  Future<dynamic> push(String route, {Object? arguments}) =>
      Navigator.of(this).pushNamed(route, arguments: arguments);

  Future<dynamic> pushReplacement(String route, {Object? arguments}) =>
      Navigator.of(this).pushReplacementNamed(route, arguments: arguments);

  void pop([Object? result]) => Navigator.of(this).pop(result);

  Future<dynamic> pushAndRemoveUntil(String route, {Object? arguments}) =>
      Navigator.of(this).pushNamedAndRemoveUntil(
        route,
        (route) => false,
        arguments: arguments,
      );

  void pushToLogin() => pushAndRemoveUntil(Routes.login);
  void pushToDashboard() => pushAndRemoveUntil(Routes.workspaceDashboard);
  void pushToWorkspaceSetup() => pushAndRemoveUntil(Routes.createWorkspace);
}

extension StringExtension on String {
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  String get titleCase => split('_').map((w) => w.capitalize).join(' ');

  bool get isValidEmail => RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      ).hasMatch(this);

  String get formattedDate {
    try {
      final date = DateTime.parse(this).toLocal();
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      final hour = date.hour > 12 ? date.hour - 12 : (date.hour == 0 ? 12 : date.hour);
      final amPm = date.hour >= 12 ? 'PM' : 'AM';
      final minute = date.minute.toString().padLeft(2, '0');
      return '${date.day} ${months[date.month - 1]} ${date.year}, $hour:$minute $amPm';
    } catch (_) {
      return this;
    }
  }
}

extension DateTimeExtension on DateTime {
  String get formatted {
    return '$day/${month.toString().padLeft(2, '0')}/$year';
  }

  bool get isPast => isBefore(DateTime.now());
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}
