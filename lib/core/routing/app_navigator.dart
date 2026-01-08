import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/services/local_storage_service.dart';
import 'package:fitness/src/features/auth/presentation/screens/forgot_password/forgot_password_screen.dart';
import 'package:fitness/src/features/auth/presentation/screens/forgot_password/reset_password_screen.dart';
import 'package:fitness/src/features/auth/presentation/screens/signup/personal_details_second_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../src/features/auth/presentation/screens/forgot_password/verify_otp_screen.dart';
import '../../src/features/auth/presentation/screens/login/login_screen.dart';
import '../../src/features/auth/presentation/screens/signup/personal_details_screen.dart';
import '../../src/features/challenges/presentation/screens/challenge_activities_screen.dart';
import '../../src/features/challenges/presentation/screens/challenge_timer_screen.dart';
import '../../src/features/goals/presentation/screens/goals_screen.dart';
import '../../src/features/home/presentation/screens/home_screen.dart';
import '../../src/features/onboarding/presentation/screens/android_health_permission_screen.dart';
import '../../src/features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../src/features/onboarding/presentation/screens/permission_screen.dart';
import '../../src/features/onboarding/presentation/screens/splash_screen.dart';
import '../../src/features/goals/presentation/screens/statistics_screen.dart';
import '../../src/features/rating/presentation/screens/rating_new_plan_workout.dart';
import '../../src/features/rating/presentation/screens/rating_selection.dart';
import '../../src/features/rating/presentation/screens/slide_rating_workout.dart';
import '../../src/features/space/presentation/screens/equipment_weight_screen.dart';
import '../../src/features/space/presentation/screens/profile_details_screen.dart';
import '../../src/features/space/presentation/screens/subscription_screen.dart';
import '../../src/features/space/presentation/screens/wearable_screen.dart';
import '../../src/features/space/presentation/screens/workout_setting_screen.dart';
import '../../src/features/step/domain/groups/group_model.dart';
import '../../src/features/step/presentation/screens/group_detail_screen.dart';
import '../../src/features/step/presentation/screens/group_members_screen.dart';
import '../../src/features/step/presentation/screens/see_all_group_request_screen.dart';
import '../../src/features/step/presentation/screens/view_all_groups_screen.dart';
import '../../src/features/step/presentation/screens/view_all_my_groups_screen.dart';
import '../../src/features/workout/presentation/screens/active_workout_day_screen.dart';
import '../../src/features/workout/presentation/screens/adjust_journey_screen.dart';
import '../../src/features/workout/presentation/screens/chat_with_gina_screen.dart';
import '../../src/features/workout/presentation/screens/day_work_out_screen.dart';
import '../../src/features/workout/presentation/screens/fitness_journey.dart';
import '../../src/features/workout/presentation/screens/workout_break_screen.dart';
import '../../src/features/workout/presentation/screens/workout_splash_screen.dart';
import '../../src/features/workout_history/presentation/screens/day_work_out_history_screen.dart';
import '../../src/features/workout_history/presentation/screens/fitness_journey_history.dart';
import '../../src/features/workout_history/presentation/widgets/workout_history_content.dart';
import '../constants/colors.dart';
import '../services/git_it_service_locator.dart';
import 'app_route.dart';

class AppNavigator {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static bool get hasNavigatorContext => navigatorKey.currentContext != null;
  static BuildContext get navigatorContext => navigatorKey.currentContext!;

  static void go(BuildContext context, String location, {Object? extra}) {
    context.go(location, extra: extra);
  }

  static Future<Object?> pushNamed(
    BuildContext context,
    String routeName, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? extra,
  }) =>
      context.pushNamed(
        routeName,
        pathParameters: pathParameters,
        queryParameters: queryParameters,
        extra: extra,
      );

  static void pushReplacementNamed(
    BuildContext context,
    String routeName, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? extra,
  }) =>
      context.pushReplacementNamed(
        routeName,
        pathParameters: pathParameters,
        queryParameters: queryParameters,
        extra: extra,
      );

  static GoRouter of(BuildContext context) => GoRouter.of(context);

  static void pop(BuildContext context, [Object? result]) {
    context.pop(result);
  }
}

class GoRouterConfig {
  static final _router = GoRouter(
    navigatorKey: AppNavigator.navigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        name: AppRoute.splashScreen,
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
          path: '/refer/code/:code',
          builder: (context, state) {
            sl.get<LocalStorageService>().write('referralCode', state.pathParameters['code'] ?? '');
            return const SplashScreen();
          }),
      GoRoute(
        name: AppRoute.permissionScreen,
        path: '/permission',
        builder: (context, state) => const PermissionScreen(),
      ),
      GoRoute(
        name: AppRoute.healthConnectPermissionScreen,
        path: '/health-connect-permission',
        builder: (context, state) => const AndroidHealthPermissionScreen(),
      ),
      GoRoute(
        name: AppRoute.onboardingScreen,
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        name: AppRoute.personalDetailScreen,
        path: '/personal-detail',
        builder: (context, state) => const PersonalDetailsScreen(),
      ),
      GoRoute(
        name: AppRoute.personalDetailSecondScreen,
        path: '/personal-second-detail',
        builder: (context, state) => const PersonalDetailsSecondScreen(),
      ),
      GoRoute(
        name: AppRoute.login,
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: AppRoute.homeScreen,
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        name: AppRoute.goalsScreen,
        path: '/goals',
        builder: (context, state) => const GoalsScreen(),
      ),
      GoRoute(
        name: AppRoute.statisticsScreen,
        path: '/statistics',
        builder: (context, state) => StatisticsScreen(
          param: state.extra as Map<String, dynamic>,
        ),
      ),
      GoRoute(
        name: AppRoute.profileDetailsScreen,
        path: '/profile-details',
        builder: (context, state) => const ProfileDetailsScreen(),
      ),
      GoRoute(
        name: AppRoute.wearableScreen,
        path: '/wearables',
        builder: (context, state) => const WearableScreen(),
      ),
      GoRoute(
        name: AppRoute.subscriptionScreen,
        path: '/subscriptions',
        builder: (context, state) => const SubscriptionScreen(),
      ),
      GoRoute(
          name: AppRoute.groupDetailScreen,
          path: '/group-details',
          builder: (context, state) => GroupDetailScreen(group: state.extra as GroupModel),
          routes: [
            GoRoute(
              name: AppRoute.groupMembersScreen,
              path: 'members',
              builder: (context, state) => GroupMembersScreen(
                groupId: state.extra as String,
              ),
            ),
            GoRoute(
              name: AppRoute.seeAllGroupRequestScreen,
              path: 'requests',
              builder: (context, state) => const SeeAllGroupRequestScreen(),
            ),
          ]),
      GoRoute(
          path: '/invite-group/code/:code',
          builder: (context, state) {
            sl.get<LocalStorageService>().write('inviteGroupCode', state.pathParameters['code'] ?? '');
            return const HomeScreen();
          }),
      GoRoute(
        name: AppRoute.viewAllMyGroupsScreen,
        path: '/my-groups',
        builder: (context, state) => const ViewAllMyGroupsScreen(),
      ),
      GoRoute(
        name: AppRoute.viewAllGroupsScreen,
        path: '/groups',
        builder: (context, state) => const ViewAllGroupsScreen(),
      ),
      GoRoute(
        name: AppRoute.challengeTimerScreen,
        path: '/challenge-timer',
        builder: (context, state) => const ChallengeTimerScreen(),
      ),
      GoRoute(
        name: AppRoute.challengeActivitiesScreen,
        path: '/challenge-activities',
        builder: (context, state) => const ChallengeActivitiesScreen(),
      ),
      GoRoute(
        name: AppRoute.forgotPasswordScreen,
        path: '/forgot-password-screen',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        name: AppRoute.verifyOTPScreen,
        path: '/verify-otp-screen',
        builder: (context, state) => OtpVerificationScreen(otpCode: state.extra as String,),
      ),
      GoRoute(
        name: AppRoute.resetPasswordScreen,
        path: '/reset-password-screen',
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      // GoRoute(
      //   name: AppRoute.viewPricingScreen,
      //   path: '/view-pricing-screen',
      //   builder: (context, state) => ViewPricingScreen(url: state.extra as String),
      // ),
      GoRoute(
        name: AppRoute.fitnessJourneyScreen,
        path: '/fitness-journey-screen',
        builder: (context, state) => const FitnessJourneyScreen(),
      ),
      GoRoute(
        name: AppRoute.dayWorkoutScreen,
        path: '/day-workout-screen',
        builder: (context, state) => DayWorkOutScreen(day: state.extra as int,),
      ),
      GoRoute(
        name: AppRoute.workoutSplashScreen,
        path: '/workout-splash-screen',
        builder: (context, state) => const WorkoutSplashScreen(),
      ),
      GoRoute(
        name: AppRoute.activeWorkoutScreen,
        path: '/active-workout-screen',
        builder: (context, state) => ActiveWorkoutDayScreen(day: state.extra as int,),
      ),
      GoRoute(
        name: AppRoute.workoutBreakScreen,
        path: '/workout-break-screen',
        builder: (context, state) => WorkoutBreakScreen(),
      ),
      GoRoute(
        name: AppRoute.chatGina,
        path: '/chat-gina',
        builder: (context, state) => ChatWithGinaScreen(),
      ),
      GoRoute(
        name: AppRoute.rateWorkout,
        path: '/${AppRoute.rateWorkout}',
        builder: (context, state) => RatingWorkoutScreen(),
      ),
      GoRoute(
        name: AppRoute.rateOptionWorkout,
        path: '/${AppRoute.rateOptionWorkout}',
        builder: (context, state) => RatingSelectionForWorkout(strQuestion: state.extra as String?),
      ),
      GoRoute(
        name: AppRoute.rateNewPlanWorkout,
        path: '/${AppRoute.rateNewPlanWorkout}',
        builder: (context, state) => RatingNewPlanWorkoutScreen(),
      ),
      GoRoute(
        name: AppRoute.adjustJourney,
        path: '/${AppRoute.adjustJourney}',
        builder: (context, state) => AdjustJourneyScreen(),
      ),
      GoRoute(
        name: AppRoute.workoutSetting,
        path: '/${AppRoute.workoutSetting}',
        builder: (context, state) => WorkoutSettingScreen(),
      ),
      GoRoute(
        name: AppRoute.workoutHistory,
        path: '/${AppRoute.workoutHistory}',
        builder: (context, state) => WorkoutHistoryContent(),
      ),
      GoRoute(
        name: AppRoute.fitnessJourneyHistoryScreen,
        path: '/${AppRoute.fitnessJourneyHistoryScreen}',
        builder: (context, state) => const FitnessJourneyHistoryScreen(),
      ),
      GoRoute(
        name: AppRoute.dayWorkoutHistoryScreen,
        path: '/${AppRoute.dayWorkoutHistoryScreen}',
        builder: (context, state) => DayWorkOutHistoryScreen(day: state.extra as int,),
      ),
      GoRoute(
        name: AppRoute.equipmentWeight,
        path: '/${AppRoute.equipmentWeight}',
        builder: (context, state) => EquipmentWeightScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      backgroundColor: kPrimaryColor,
      body: Center(
        child: const Text('Page Not Found!').regular().fontSize(16).color(kWhiteColor),
      ),
    ),
  );

  static GoRouter get getRouter => _router;
}
