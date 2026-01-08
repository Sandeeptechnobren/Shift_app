
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/domain/models/connected_device/device_model.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/services/health_service.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../view_models/device_view_model.dart';

class WearableModalContent extends StatefulWidget {
  const WearableModalContent({
    super.key,
    required this.device,
  });

  final DeviceModel device;

  @override
  State<WearableModalContent> createState() => _WearableModalContentState();
}

class _WearableModalContentState extends State<WearableModalContent> {
  @override
  Widget build(BuildContext context) {
    final device = widget.device;
    return PopupModalBody(
      title: 'Sync with ${device.name}',
      titleFontSize: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const VSpace(height: 16),
          ZSvgIcon(
            device.icon,
            size: AppThemeUtil.radius(64),
            color: [kGoogleFitService, kAppleHealth].contains(device.name.toLowerCase())? null : kWhiteColor50,
          ).alignCenter(),
          const VSpace(height: 32),
          Text(HelperUtil.getWearableDescription(device)).regular().fontSize(16).color(kWhiteColor60),

          const VSpace(height: 48),
          BaseView<DeviceViewModel>(
            builder: (context, deviceConsumer, child) {
              final connectedDevice = deviceConsumer.getActiveConnectedDevice;
              return AppPrimaryButton(
                onPressed: isHealthConnected(connectedDevice) && device.name.toLowerCase() != kPhone ? null : () async{
                  if(HelperUtil.isIOS){
                    if(device.name.toLowerCase() == kPhone){
                      await context.read<DeviceViewModel>().updateIosConnections(kPhone);
                      if(!context.mounted) return;
                      AppNavigator.pop(context);
                      return;
                    }

                    final authorized = await sl.get<HealthService>().requestAuthorization();
                    final available = await sl.get<HealthService>().isStepCountForTodayOnIosAvailable();
                    if(authorized && available){
                      if(!context.mounted) return;
                      await context.read<DeviceViewModel>().updateIosConnections(kAppleHealth);
                      if(!context.mounted) return;
                      AppNavigator.pop(context);
                    }

                  }else{
                    if(device.name.toLowerCase() == kPhone){
                      await context.read<DeviceViewModel>().updateAndroidConnections(kPhone);
                      if(!context.mounted) return;
                      AppNavigator.pop(context);
                      return;
                    }

                    final authorized = await sl.get<HealthService>().requestAuthorization();
                    if(authorized){
                      if(!context.mounted) return;
                      await context.read<DeviceViewModel>().updateAndroidConnections(kGoogleFitService);
                      if(!context.mounted) return;
                      AppNavigator.pop(context);
                    }
                  }
                },
                text: '${isHealthConnected(connectedDevice)? 'Connected':'Connect'} to ${device.name.toLowerCase() == kPhone? 'Phone': getConnectedDeviceName(connectedDevice)}',
                minWidth: double.infinity,
              );
            }
          ),
        ],
      ),
    );
  }

  bool isHealthConnected(DeviceModel connectedDevice){
    if(HelperUtil.isIOS){
      return connectedDevice.isConnected && (connectedDevice.name.toLowerCase() == kAppleHealth);
    }
    return connectedDevice.isConnected && (connectedDevice.name.toLowerCase() == kGoogleFitService);
  }

  String getConnectedDeviceName(DeviceModel connectedDevice) => (HelperUtil.isIOS) ? 'Apple Health' : 'Google Fit Service';
}
