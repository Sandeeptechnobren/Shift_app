
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/services/background_task_service.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/permission_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/services/local_storage_service.dart';
import '../../../auth/presentation/view_models/user_view_model.dart';
import '../../../challenges/presentation/view_models/challenge_view_model.dart';
import '../../../goals/presentation/view_models/goal_view_model.dart';
import '../../../space/presentation/view_models/device_view_model.dart';
import '../../../space/presentation/view_models/subscription_view_model.dart';
import '../../../step/presentation/view_models/group_view_model.dart';
import '../../../step/presentation/view_models/steps_view_model.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin{
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);

    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await Future.delayed(const Duration(milliseconds: 300));
      _controller.forward();
      await Future.delayed(const Duration(milliseconds: 2500));
      if(!mounted) return;

      await LocalStorageService().reconcileStorage();
      if(!mounted) return;

      if(await context.read<UserViewModel>().isLoggedIn()){
        if(!mounted) return;
        await fetchPersistedLocalData();

        if(!mounted) return;
        AppNavigator.pushReplacementNamed(context, AppRoute.homeScreen);
        return;
      }

      BackgroundTaskService().stopService();

      if(!(await PermissionUtil.isMotionPermissionGranted())){
        if(!mounted) return;
        AppNavigator.pushReplacementNamed(context, AppRoute.permissionScreen);
        return;
      }

      if(!mounted) return;
      AppNavigator.pushReplacementNamed(context, AppRoute.onboardingScreen);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: ScaleTransition(
          scale: _animation,
          child: Center(
            child: Image.asset(
              ImageAsset.logo,
              width: AppThemeUtil.radius(143),
              height: AppThemeUtil.radius(143),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> fetchPersistedLocalData() async{
    // FETCH DATA IN PERSISTED LOCAL DATABASES
    await context.read<UserViewModel>().initState();
    if(!mounted) return;
    await context.read<GoalViewModel>().initState();
    if(!mounted) return;
    await context.read<StepsViewModel>().initState();
    if(!mounted) return;
    await context.read<GroupViewModel>().initState();
    if(!mounted) return;
    await context.read<DeviceViewModel>().initState();
    if(!mounted) return;
    await context.read<ChallengeViewModel>().initState();
    if(!mounted) return;
    await context.read<SubscriptionViewModel>().initState();
  }
}
