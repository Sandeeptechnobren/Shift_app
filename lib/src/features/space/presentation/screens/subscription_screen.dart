
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/space/presentation/view_models/subscription_view_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../shared_widgets/common/zloading.dart';
import '../widgets/package_item.dart';


class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await context.read<SubscriptionViewModel>().fetchPackages();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Subscription',
      child: BaseView<SubscriptionViewModel>(
        builder: (context, consumer, child){
          if (consumer.getComponentLoading('packages') && consumer.getPackages.isEmpty) {
            return const Center(child: ZLoading());
          }
          if (consumer.isComponentErrorType('packages')) {
            return Center(child: Text(consumer.componentErrorType?['error']?? '').bold().fontSize(16).color(kWhiteColor).alignText(TextAlign.center));
          }

          return ListView.builder(
            itemCount: consumer.getPackages.length,
            padding: EdgeInsets.only(
              bottom: AppThemeUtil.height(32),
            ),
            itemBuilder: (context, index){
              final package = consumer.getPackages[index];
              return PackageItem(
                package: package,
              );
            },
          );
        },
      ).paddingSymmetric(horizontal: kWidthPadding),
    );
  }

}
