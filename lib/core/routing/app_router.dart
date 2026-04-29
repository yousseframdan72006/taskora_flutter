import 'package:flutter/material.dart';
import 'routes.dart';
import '../../features/login/ui/login_screen.dart';
import '../../features/language_selection/ui/language_selection_screen.dart';
import '../../features/register/ui/register_screen.dart';
import '../../features/forgot_password/ui/forgot_password_screen.dart';
import '../../features/create_workspace/ui/create_workspace_screen.dart';
import '../../features/workspace_details/ui/workspace_details_screen.dart';
import '../../features/workspace_dashboard/ui/workspace_dashboard_screen.dart';
import '../../features/update_workspace/ui/update_workspace_screen.dart';
import '../../features/invites_list/ui/invites_list_screen.dart';
import '../../features/invite_action/ui/invite_action_screen.dart';
import '../../features/send_invite/ui/send_invite_screen.dart';
import '../../features/projects_list/ui/projects_list_screen.dart';
import '../../features/create_project/ui/create_project_screen.dart';
import '../../features/project_details/ui/project_details_screen.dart';
import '../../features/update_project/ui/update_project_screen.dart';
import '../../features/assign_project_users/ui/assign_project_users_screen.dart';
import '../../features/tasks_list/ui/tasks_list_screen.dart';
import '../../features/create_task/ui/create_task_screen.dart';
import '../../features/task_details/ui/task_details_screen.dart';
import '../../features/update_task/ui/update_task_screen.dart';
import '../../features/assign_task/ui/assign_task_screen.dart';
import '../../features/add_comment/ui/add_comment_screen.dart';
import '../../features/notifications_list/ui/notifications_list_screen.dart';
import '../../features/task_overview/ui/task_overview_screen.dart';
import '../../features/employees_stats/ui/employees_stats_screen.dart';
import '../../features/user_stats/ui/user_stats_screen.dart';
import '../../features/my_profile/ui/my_profile_screen.dart';
import '../../features/edit_profile/ui/edit_profile_screen.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.languageSelection:
        return _buildRoute(const LanguageSelectionScreen(), settings);

      case Routes.login:
        return _buildRoute(const LoginScreen(), settings);

      case Routes.register:
        return _buildRoute(const RegisterScreen(), settings);

      case Routes.forgotPassword:
        return _buildRoute(const ForgotPasswordScreen(), settings);

      case Routes.createWorkspace:
        return _buildRoute(const CreateWorkspaceScreen(), settings);

      case Routes.workspaceDetails:
        return _buildRoute(const WorkspaceDetailsScreen(), settings);

      case Routes.workspaceDashboard:
        return _buildRoute(const WorkspaceDashboardScreen(), settings);

      case Routes.updateWorkspace:
        return _buildRoute(const UpdateWorkspaceScreen(), settings);

      case Routes.invitesList:
        return _buildRoute(const InvitesListScreen(), settings);

      case Routes.inviteAction:
        return _buildRoute(const InviteActionScreen(), settings);

      case Routes.sendInvite:
        return _buildRoute(const SendInviteScreen(), settings);

      case Routes.projectsList:
        return _buildRoute(const ProjectsListScreen(), settings);

      case Routes.createProject:
        return _buildRoute(const CreateProjectScreen(), settings);

      case Routes.projectDetails:
        final id = settings.arguments as String;
        return _buildRoute(ProjectDetailsScreen(projectId: id), settings);

      case Routes.updateProject:
        final id = settings.arguments as String;
        return _buildRoute(UpdateProjectScreen(projectId: id), settings);

      case Routes.assignProjectUsers:
        final id = settings.arguments as String;
        return _buildRoute(
            AssignProjectUsersScreen(projectId: id), settings);

      case Routes.tasksList:
        final projectId = settings.arguments as String?;
        return _buildRoute(
            TasksListScreen(projectId: projectId), settings);

      case Routes.createTask:
        final projectId = settings.arguments as String?;
        return _buildRoute(
            CreateTaskScreen(projectId: projectId), settings);

      case Routes.taskDetails:
        final id = settings.arguments as String;
        return _buildRoute(TaskDetailsScreen(taskId: id), settings);

      case Routes.updateTask:
        final id = settings.arguments as String;
        return _buildRoute(UpdateTaskScreen(taskId: id), settings);

      case Routes.assignTask:
        final id = settings.arguments as String;
        return _buildRoute(AssignTaskScreen(taskId: id), settings);

      case Routes.addComment:
        final taskId = settings.arguments as String;
        return _buildRoute(AddCommentScreen(taskId: taskId), settings);

      case Routes.notificationsList:
        return _buildRoute(const NotificationsListScreen(), settings);

      case Routes.taskOverview:
        return _buildRoute(const TaskOverviewScreen(), settings);

      case Routes.employeesStats:
        return _buildRoute(const EmployeesStatsScreen(), settings);

      case Routes.userStats:
        final userId = settings.arguments as String;
        return _buildRoute(UserStatsScreen(userId: userId), settings);

      case Routes.myProfile:
        return _buildRoute(const MyProfileScreen(), settings);

      case Routes.editProfile:
        final args = settings.arguments as Map<String, String>;
        return _buildRoute(
            EditProfileScreen(
              currentName: args['name'] ?? '',
              currentEmail: args['email'] ?? '',
            ),
            settings);

      default:
        return _buildRoute(const LoginScreen(), settings);
    }
  }

  static PageRouteBuilder _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        final tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
