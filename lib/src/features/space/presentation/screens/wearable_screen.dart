
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/space/presentation/view_models/device_view_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../widgets/profile_tab.dart';
import '../widgets/wearable_modal_content.dart';


class WearableScreen extends StatefulWidget {
  const WearableScreen({super.key});

  @override
  State<WearableScreen> createState() => _WearableScreenState();
}

class _WearableScreenState extends State<WearableScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(!mounted) return;
      await context.read<DeviceViewModel>().setConnectedDevices();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Sync wearables',
      child: SingleChildScrollView(
        child: BaseView<DeviceViewModel>(
          builder: (context, deviceConsumer, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VSpace(height: 20),
                const Text('Connected Devices').bold().fontSize(16).color(kWhiteColor50),
                const VSpace(height: 12),

                ListView.builder(
                  primary: false,
                  shrinkWrap: true,
                  itemCount: deviceConsumer.getConnectedDevices.length,
                  itemBuilder: (context, index){
                    final device = deviceConsumer.getConnectedDevices[index];
                    return Container(
                      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
                      decoration: BoxDecoration(
                        color: kWhiteColor5,
                        borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                        border: Border.all(color: kWhiteColor.withOpacity(0.08)),
                      ),
                      child: ProfileTab(
                        text: device.name,
                        svgName: device.icon,
                        iconColor: [kGoogleFitService, kAppleHealth].contains(device.name.toLowerCase())? null : kWhiteColor50,
                        onTap: (){},
                        trailingIcon: Icon(
                          CupertinoIcons.check_mark_circled_solid,
                          color: kGreenDeepColor,
                          size: AppThemeUtil.radius(24),
                        ),
                      ),
                    ).paddingOnly(bottom: 12);
                  },
                ),

                const VSpace(height: 32),
                const Text('Devices').bold().fontSize(16).color(kWhiteColor50),
                const VSpace(height: 12),
                ListView.builder(
                  primary: false,
                  shrinkWrap: true,
                  itemCount: deviceConsumer.getUnConnectedDevices.length,
                  itemBuilder: (context, index){
                    final device = deviceConsumer.getUnConnectedDevices[index];
                    return Container(
                      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
                      decoration: BoxDecoration(
                        color: kWhiteColor5,
                        borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                        border: Border.all(color: kWhiteColor.withOpacity(0.08)),
                      ),
                      child: ProfileTab(
                        text: device.name,
                        svgName: device.icon,
                        iconColor: [kGoogleFitService, kAppleHealth].contains(device.name.toLowerCase())? null :  kWhiteColor50,
                        onTap: () async{
                          AppDialog.popUpModal(
                            context,
                            modalContent: WearableModalContent(
                              device: device,
                            ),
                          );
                        },
                      ),
                    ).paddingOnly(bottom: 12);
                  },
                ),

              ],
            ).paddingSymmetric(horizontal: kWidthPadding);
          }
        ),
      ),
    );
  }

}
