import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/src/features/goals/presentation/view_models/goal_view_model.dart';
import 'package:fitness/src/features/goals/presentation/widgets/goal_analytics.dart';
import 'package:fitness/src/features/goals/presentation/widgets/goal_graph.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {

  Future<void> fetchUserAnalytics([String? month]) async{
    if(!mounted) return;
    await context.read<GoalViewModel>().fetchUserAnalytics(month?? DateTime.now().format('M'));
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await fetchUserAnalytics();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Goals',
      child: SingleChildScrollView(
        child: const Column(
          children: [
            VSpace(height: 20),
            GoalAnalytics(),
            VSpace(height: 32),
            GoalGraph(),
            VSpace(height: 20),
          ],
        ).paddingSymmetric(horizontal: kWidthPadding),
      ),
    );
  }
}
