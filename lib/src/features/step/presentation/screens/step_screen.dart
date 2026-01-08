import 'package:fitness/src/features/step/presentation/screens/groups_tab_view.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../../../space/presentation/view_models/subscription_view_model.dart';
import '../view_models/group_view_model.dart';
import '../widgets/home_header.dart';
import 'home_tab_view.dart';


class StepScreen extends StatefulWidget {
  const StepScreen({super.key});

  @override
  State<StepScreen> createState() => _StepScreenState();
}

class _StepScreenState extends State<StepScreen> with TickerProviderStateMixin{
  late TabController _controller;

  @override
  void initState() {
    _controller = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      context.read<SubscriptionViewModel>().fetchPackages();
      context.read<SubscriptionViewModel>().getPackages;


      final inviteGroupCode = await LocalStorageService().read('inviteGroupCode');
      if(inviteGroupCode != null){
        _controller.animateTo(1);
        if(!mounted) return;
        await context.read<GroupViewModel>().joinGroup(
          context,
          code: inviteGroupCode,
          isInvite: true,
        );
      }

      // if (!context.read<UserViewModel>().getUser.hasActiveSubscription) {
      //   AppDialog.popUpModal(
      //     context,
      //     modalContent: SubscriptionModalContent(
      //       onButtonPressed: () {
      //         AppNavigator.pop(context);
      //       },
      //     ),
      //   );
      // }
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: false,
      child: Column(
        children: [
          HomeHeader(
            controller: _controller,
          ),
          Expanded(
            child: TabBarView(
              controller: _controller,
              children: const [
                HomeTabView(),
                GroupsTabView()
              ],
            ),
          ),
        ],
      ),
    );
  }
}
