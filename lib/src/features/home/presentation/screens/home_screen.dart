import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/center_extension.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'package:fitness/src/features/community/presentation/screens/community_screen.dart';
import 'package:fitness/src/features/step/presentation/screens/step_screen.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/services/background_task_service.dart';
import '../../../../../core/services/crash_service.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/services/local_notification_service.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../../../../../core/services/push_notification_service.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/modals/confetti_modal_content.dart';
import '../../../auth/domain/models/country/country_model.dart';
import '../../../auth/presentation/widgets/country_modal_content.dart';
import '../../../challenges/presentation/screens/challenges_screen.dart';
import '../../../goals/presentation/widgets/set_goals_modal_content.dart';
import '../../../space/presentation/screens/space_screen.dart';
import '../../../step/presentation/view_models/steps_view_model.dart';
import '../../../workout/presentation/screens/workout_screen.dart';
import '../view_models/bottom_nav_view_model.dart';
import '../widgets/bottom_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  List<Widget> _widgetOptions = [];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<UserViewModel>().getUser;
      await onWidgetInit();
      await _fcmInitialization();
      await _requestForNotificationPermissions();
      _initializeWidgetOptions();
    });
  }

  void _initializeWidgetOptions() {
    final user = context.read<UserViewModel>().getUser;

    setState(() {
      _widgetOptions = user.hasActiveSubscription
          ? const <Widget>[
              StepScreen(),
              CommunityScreen(),
              WorkoutScreen(),
              ChallengesScreen(),
              SpaceScreen(),
            ]
          : const <Widget>[
              StepScreen(),
              CommunityScreen(),
              SpaceScreen(),
            ];
    });
  }

  void onTap(int index) =>
      context.read<BottomNavViewModel>().selectNavTab = index;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.resumed:
        BackgroundTaskService().stopService();
        break;
      case AppLifecycleState.paused || AppLifecycleState.detached:
        await BackgroundTaskService().startOrStopService();
        BackgroundTaskService().startBackground();
        break;
      default:
        break;
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: kPrimary300,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: BaseView<BottomNavViewModel>(
          builder: (context, bottomNavProvider, child) {
            // Ensure that _widgetOptions is initialized before trying to access it
            if (_widgetOptions.isEmpty) {
              return const ZLoading(
                color: kGreenColor,
              ).toCenter();
            }
            return _widgetOptions
                .elementAt(bottomNavProvider.getSelectedNavTab);
          },
        ),
        // BaseView<BottomNavViewModel>(
        //   builder: (context, bottomNavProvider, child) =>
        //       _widgetOptions.elementAt(bottomNavProvider.getSelectedNavTab),
        // ),
      ),
      bottomNavigationBar: BaseView<BottomNavViewModel>(
        builder: (context, bottomNavProvider, child) {
          // Ensure that selectedNavTab is within range
          if (_widgetOptions.isEmpty ||
              bottomNavProvider.getSelectedNavTab >= _widgetOptions.length) {
            return const SizedBox
                .shrink(); // Return an empty widget if not ready
          }
          return HomeBottomNavigationBar(
            currentIndex: bottomNavProvider.getSelectedNavTab,
            onTap: onTap,
          );
        },
      ),
    );
  }

  Future<void> getReferralCode() async {
    final code = await sl.get<LocalStorageService>().read('referralCode') ?? '';
    if (!mounted) return;
    if (code.isNotEmpty) {
      await context.read<UserViewModel>().makeFriend(
            context,
            code,
          );
    }
  }

  Future<void> onWidgetInit() async {
    await BackgroundTaskService().startOrStopService();
    BackgroundTaskService().startBackground();
    if (!mounted) return;

    final userProvider = context.read<UserViewModel>();
    userProvider.connectToSocket();
    context.read<StepsViewModel>().initStepPlatformState();

    final user = userProvider.getUser;

    CrashService.setUserIdentifier(user.id);
    if (user.joinedChallenge) {
      final challengeProvider = context.read<ChallengeViewModel>();
      challengeProvider.emitUserChallenge();
      challengeProvider.broadcastUserChallenge();
    }

    if (user.canSetGoal) {
      AppDialog.popUpModal(
        context,
        modalContent: const SetGoalsModalContent(hasClose: false),
      );
    }
    await getReferralCode();
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    if (user.hitTodayGoal) {
      AppDialog.popUpModal(
        context,
        modalContent: ConfettiModalContent(
          title: 'Congratulations',
          messageWidget: RichText(
            text: TextSpan(
              text: 'You have completed your daily goal \nof ',
              style: kRegularFontStyle.copyWith(
                  fontSize: AppThemeUtil.fontSize(16),
                  color: kWhiteColor.withOpacity(0.6),
                  height: AppThemeUtil.getLineHeight(24, 16)),
              children: [
                TextSpan(
                  text: '${user.goal.toString().toCurrencyFormat} ',
                  style: kRegularFontStyle.copyWith(
                    fontSize: AppThemeUtil.fontSize(16),
                    color: kYellowColor,
                    height: AppThemeUtil.getLineHeight(24, 16),
                  ),
                ),
                TextSpan(
                  text: 'steps today',
                  style: kRegularFontStyle.copyWith(
                    fontSize: AppThemeUtil.fontSize(16),
                    color: kWhiteColor.withOpacity(0.6),
                    height: AppThemeUtil.getLineHeight(24, 16),
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          buttonText: 'Awesome!',
        ),
      );
    }
    if (!user.hasCountry) {
      final result = await AppDialog.popUpModal(
        willPop: false,
        context,
        modalContent: const CountryModalContent(showClose: false),
      );
      if (result != null) {
        if (!mounted) return;
        await context.read<UserViewModel>().updateUser(
          context,
          requestBody: {'country': (result as CountryModel).id},
        );
      }
    }
  }

  Future<void> _requestForNotificationPermissions() async {
    await Future.delayed(const Duration(seconds: 3));
    LocalNotificationService().requestNotificationPermissions();
  }

  Future<void> _fcmInitialization() async {
    if (mounted) {
      await sl.get<PushNotificationService>().setupInteractedMessage();
    }
  }
}
