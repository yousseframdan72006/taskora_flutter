class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'http://192.168.1.9:8000';

  // Auth
  static const String register = '/api/auth/register';
  static const String login = '/api/auth/login';
  static const String me = '/api/auth/me';
  static const String myProfile = '/api/auth/me';
  static const String updateProfile = '/api/auth/profile';
  static const String logout = '/api/auth/logout';

  // Devices
  static const String registerDeviceToken = '/api/devices/token';
  static const String removeDeviceToken = '/api/devices/token';

  // Workspaces
  static const String workspaces = '/api/workspaces';
  static const String workspaceDetails = '/api/workspaces/details';
  static const String workspaceUpdate = '/api/workspaces/update';
  static const String workspaceDashboard = '/api/workspaces/dashboard';
  static const String workspaceMembers = '/api/workspaces/members';

  // Invites
  static const String invitesPending = '/api/invites/pending';
  static const String invites = '/api/invites';

  // Projects
  static const String projects = '/api/projects';

  // Tasks
  static const String tasks = '/api/tasks';

  // Notifications
  static const String notifications = '/api/notifications';
  static const String notificationsReadAll = '/api/notifications/read-all';

  // Analytics
  static const String taskOverview = '/api/dashboard/task-overview';
  static const String analyticsTaskOverview = '/api/dashboard/task-overview';
  static const String analyticsEmployeesStats =
      '/api/workspaces/employees/task-stats';
  static const String analyticsMyStats = '/api/dashboard/my-stats';

  //password

  static const String forgotPassword = '/api/forgot-password';
  static const String verifyOtp = '/api/verify-otp';
  static const String resetPassword = '/api/reset-password';

  // Users
  static const String users = '/api/users';
}
