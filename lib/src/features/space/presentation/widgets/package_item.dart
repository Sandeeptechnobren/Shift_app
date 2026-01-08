
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/space/presentation/view_models/subscription_view_model.dart';
import 'package:fitness/src/shared_widgets/buttons/app_text_button.dart';
import 'package:fitness/src/shared_widgets/modals/question_modal_content.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/buttons/subscription_button.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/network_image_view.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../auth/presentation/view_models/user_view_model.dart';
import '../../domain/packages/package_model.dart';

class PackageItem extends StatelessWidget {
  const PackageItem({
    super.key,
    required this.package,
  });

  final PackageModel package;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const VSpace(height: 20),
        Text(package.name).extraBold().fontSize(32).color(kWhiteColor).alignCenter(),
        const VSpace(height: 16),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppThemeUtil.radius(16)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
            border: Border.all(color: kWhiteColor5),
          ),
          child: Column(
            children: [
              NetworkImageView(
                imageUrl: package.imageUrl,
                width: double.infinity,
                height: AppThemeUtil.height(232),
                radius: 8,
              ),
              const VSpace(height: 32),
              Column(
                children: List.generate(package.descriptions.length, (index){
                  final description = package.descriptions[index];
                  return Row(
                    children: [
                      ZSvgIcon(
                        SvgAsset.stars,
                        size: AppThemeUtil.radius(20),
                        color: kYellowColor,
                      ),
                      const HSpace(width: 12),
                      Text(description).regular().fontSize(16).color(kWhiteColor).flexible(),
                    ],
                  ).paddingOnly(bottom: 16);
                },),
              ),

              BaseView<UserViewModel>(
                builder: (context, consumer, child){
                  final hasSubscription = consumer.getUser.hasSubscriptionBy(package.id);
                  final subscription = consumer.getUser.getSubscriptionBy(package.id);
                  final endDate =  subscription.endDate.isEmpty? DateTime.now().toString() : subscription.endDate;
                  final isActiveSubscription = (hasSubscription && subscription.status == kActive);

                  return Column(
                    children: [
                      const VSpace(height: 16),
                      SubscriptionButton(
                        isActiveSubscription: isActiveSubscription,
                        package: package,
                      ),

                      if(hasSubscription) const VSpace(height: 16),

                      if(isActiveSubscription) AppTextButton(
                        onPressed: (){
                          AppDialog.popUpModal(
                            context,
                            modalContent: QuestionModalContent(
                              questionText: 'Are you really sure about leaving all these great activities?',
                              title: 'Unsubscribing',
                              onYesPressed: () async{
                                await context.read<SubscriptionViewModel>().unsubscribe(
                                  context,
                                  subscriptionId: subscription.id,
                                );
                              },
                            ),
                          );
                        },
                        textColor: kError500,
                        text: 'Cancel Subscription',
                      ),

                      if(hasSubscription) const VSpace(height: 16),

                      if(isActiveSubscription) Text('Next renewal is on ${DateTime.parse(endDate).format('dd MMMM yyyy')}').regular().fontSize(16).color(kWhiteColor),

                      if(hasSubscription && subscription.status != kActive) const Text('Your subscription has ended').regular().fontSize(16).color(kError400)
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
