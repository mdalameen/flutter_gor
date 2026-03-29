import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_gor/app_state.dart';
import 'package:flutter_gor/pages/home/home_dashboard_page.dart';
import 'package:flutter_gor/pages/home/home_shell.dart';
import 'package:flutter_gor/pages/home/projects_page.dart';
import 'package:flutter_gor/pages/home/settings_page.dart';
import 'package:flutter_gor/pages/home/teams_page.dart';
import 'package:flutter_gor/pages/login_page.dart';
import 'package:flutter_gor/pages/onboarding_page.dart';
import 'package:flutter_gor/pages/projects/project_details_page.dart';
import 'package:flutter_gor/pages/projects/project_task_detail_page.dart';
import 'package:flutter_gor/pages/projects/project_tasks_page.dart';
import 'package:flutter_gor/pages/teams/team_member_page.dart';
import 'package:go_router/go_router.dart';

part 'router.g.dart';

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const LoginPage();
  }
}

@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
class OnboardingRoute extends GoRouteData with $OnboardingRoute {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const OnboardingPage();
  }
}

@TypedShellRoute<HomeShellRoute>(
  routes: <TypedGoRoute<GoRouteData>>[
    TypedGoRoute<DashboardRoute>(path: '/'),
    TypedGoRoute<ProjectsRoute>(
      path: '/projects',
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<ProjectDetailsRoute>(
          path: ':projectId',
          routes: <TypedGoRoute<GoRouteData>>[
            TypedGoRoute<ProjectTasksRoute>(
              path: 'tasks',
              routes: <TypedGoRoute<GoRouteData>>[
                TypedGoRoute<ProjectTaskDetailsRoute>(path: ':taskId'),
              ],
            ),
          ],
        ),
      ],
    ),

    TypedGoRoute<TeamsRoute>(
      path: '/team',
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<TeamMemberRoute>(path: ':userId/profile'),
      ],
    ),
    TypedGoRoute<SettingsRoute>(path: '/settings'),
  ],
)
class HomeShellRoute extends ShellRouteData {
  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return HomeShell(child: navigator);
  }
}

class DashboardRoute extends GoRouteData
    with $DashboardRoute, NoTransitionPageMixinGoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeDashboardPage();
  }

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    // TODO: implement redirect
    return AppState.instance.isLoggedIn ? null : '/login';
  }
}

class ProjectsRoute extends GoRouteData
    with $ProjectsRoute, NoTransitionPageMixinGoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ProjectsPage();
  }
}

class ProjectDetailsRoute extends GoRouteData with $ProjectDetailsRoute {
  final int projectId;

  ProjectDetailsRoute({required this.projectId});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProjectDetailsPage(projectId: projectId);
  }
}

class TeamsRoute extends GoRouteData
    with $TeamsRoute, NoTransitionPageMixinGoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const TeamsPage();
  }
}

class SettingsRoute extends GoRouteData
    with $SettingsRoute, NoTransitionPageMixinGoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsPage();
  }
}

class ProjectTasksRoute extends GoRouteData with $ProjectTasksRoute {
  final int projectId;

  ProjectTasksRoute({required this.projectId});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProjectTasksPage(projectId: projectId);
  }
}

class ProjectTaskDetailsRoute extends GoRouteData
    with $ProjectTaskDetailsRoute {
  final int projectId;
  final int taskId;

  ProjectTaskDetailsRoute({required this.projectId, required this.taskId});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProjectTaskDetailPage(taskId: taskId);
  }
}

class TeamMemberRoute extends GoRouteData with $TeamMemberRoute {
  final int userId;

  TeamMemberRoute({required this.userId});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return TeamMemberPage(userId: userId);
  }
}

mixin NoTransitionPageMixinGoRouteData on GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
      key: state.pageKey,
      name: state.name,
      child: build(context, state),
    );
  }
}
