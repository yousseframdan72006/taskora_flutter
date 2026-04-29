class Routes {
  Routes._();

  static const String splash = '/';
  static const String languageSelection = '/language-selection';
  static const String login = '/login';
  static const String register        = '/register';
  static const String forgotPassword  = '/forgot-password';

  // Workspace
  static const String createWorkspace = '/create-workspace';
  static const String workspaceDetails = '/workspace-details';
  static const String workspaceDashboard = '/workspace-dashboard';
  static const String updateWorkspace = '/update-workspace';

  // Invites
  static const String invitesList = '/invites-list';
  static const String inviteAction = '/invite-action';
  static const String sendInvite = '/send-invite';

  // Projects
  static const String projectsList = '/projects-list';
  static const String createProject = '/create-project';
  static const String projectDetails = '/project-details';
  static const String updateProject = '/update-project';
  static const String assignProjectUsers = '/assign-project-users';

  // Tasks
  static const String tasksList = '/tasks-list';
  static const String createTask = '/create-task';
  static const String taskDetails = '/task-details';
  static const String updateTask = '/update-task';
  static const String assignTask = '/assign-task';

  // Comments
  static const String addComment = '/add-comment';

  // Notifications
  static const String notificationsList = '/notifications-list';

  // Analytics
  static const String taskOverview = '/task-overview';
  static const String employeesStats = '/employees-stats';
  static const String userStats = '/user-stats';

  // Profile
  static const String myProfile = '/my-profile';
  static const String editProfile = '/edit-profile';
}
