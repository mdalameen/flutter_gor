// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $loginRoute,
  $onboardingRoute,
  $homeShellRoute,
];

RouteBase get $loginRoute =>
    GoRouteData.$route(path: '/login', factory: $LoginRoute._fromState);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) => LoginRoute();

  @override
  String get location => GoRouteData.$location('/login');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboardingRoute => GoRouteData.$route(
  path: '/onboarding',
  factory: $OnboardingRoute._fromState,
);

mixin $OnboardingRoute on GoRouteData {
  static OnboardingRoute _fromState(GoRouterState state) => OnboardingRoute();

  @override
  String get location => GoRouteData.$location('/onboarding');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $homeShellRoute => ShellRouteData.$route(
  factory: $HomeShellRouteExtension._fromState,
  routes: [
    GoRouteData.$route(path: '/', factory: $DashboardRoute._fromState),
    GoRouteData.$route(
      path: '/projects',
      factory: $ProjectsRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: ':projectId',
          factory: $ProjectDetailsRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'tasks',
              factory: $ProjectTasksRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: ':taskId',
                  factory: $ProjectTaskDetailsRoute._fromState,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/team',
      factory: $TeamsRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: ':userId/profile',
          factory: $TeamMemberRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(path: '/settings', factory: $SettingsRoute._fromState),
  ],
);

extension $HomeShellRouteExtension on HomeShellRoute {
  static HomeShellRoute _fromState(GoRouterState state) => HomeShellRoute();
}

mixin $DashboardRoute on GoRouteData {
  static DashboardRoute _fromState(GoRouterState state) => DashboardRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProjectsRoute on GoRouteData {
  static ProjectsRoute _fromState(GoRouterState state) => ProjectsRoute();

  @override
  String get location => GoRouteData.$location('/projects');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProjectDetailsRoute on GoRouteData {
  static ProjectDetailsRoute _fromState(GoRouterState state) =>
      ProjectDetailsRoute(
        projectId: int.parse(state.pathParameters['projectId']!),
      );

  ProjectDetailsRoute get _self => this as ProjectDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/projects/${Uri.encodeComponent(_self.projectId.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProjectTasksRoute on GoRouteData {
  static ProjectTasksRoute _fromState(GoRouterState state) => ProjectTasksRoute(
    projectId: int.parse(state.pathParameters['projectId']!),
  );

  ProjectTasksRoute get _self => this as ProjectTasksRoute;

  @override
  String get location => GoRouteData.$location(
    '/projects/${Uri.encodeComponent(_self.projectId.toString())}/tasks',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProjectTaskDetailsRoute on GoRouteData {
  static ProjectTaskDetailsRoute _fromState(GoRouterState state) =>
      ProjectTaskDetailsRoute(
        projectId: int.parse(state.pathParameters['projectId']!),
        taskId: int.parse(state.pathParameters['taskId']!),
      );

  ProjectTaskDetailsRoute get _self => this as ProjectTaskDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/projects/${Uri.encodeComponent(_self.projectId.toString())}/tasks/${Uri.encodeComponent(_self.taskId.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeamsRoute on GoRouteData {
  static TeamsRoute _fromState(GoRouterState state) => TeamsRoute();

  @override
  String get location => GoRouteData.$location('/team');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TeamMemberRoute on GoRouteData {
  static TeamMemberRoute _fromState(GoRouterState state) =>
      TeamMemberRoute(userId: int.parse(state.pathParameters['userId']!));

  TeamMemberRoute get _self => this as TeamMemberRoute;

  @override
  String get location => GoRouteData.$location(
    '/team/${Uri.encodeComponent(_self.userId.toString())}/profile',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SettingsRoute on GoRouteData {
  static SettingsRoute _fromState(GoRouterState state) => SettingsRoute();

  @override
  String get location => GoRouteData.$location('/settings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
