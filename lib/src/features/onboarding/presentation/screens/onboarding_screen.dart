
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/space/presentation/view_models/device_view_model.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/sliders/zcarousel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  List<String> images = [ImageAsset.slide1, ImageAsset.slide2, ImageAsset.slide3];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await context.read<DeviceViewModel>().setConnectedDevices();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            foregroundDecoration: const BoxDecoration(
              color: Color(0x99070F15),
            ),
            child: ZCarousel(
              height: MediaQuery.of(context).size.height,
              viewportFraction: 1,
              initialPage: 0,
              autoPlay: true,
              itemCount: images.length,
              itemBuilder: (context , index , id ) {
                final image = images[index];
                return Image.asset(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  image,
                  fit: BoxFit.cover,
                );
              },

            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 6),
              Image.asset(
                ImageAsset.textLogo,
                height: AppThemeUtil.height(32.0),
                fit: BoxFit.cover,
              ),
              const Spacer(flex: 4),
              AppPrimaryButton(
                text: 'Sign Up',
                onPressed: (){
                  AppNavigator.pushNamed(context, AppRoute.personalDetailScreen);
                },
                minWidth: double.infinity,
              ),
              const VSpace(height: 16.0),
              AppPrimaryButton(
                text: 'Log In',
                onPressed: (){
                  AppNavigator.pushNamed(context, AppRoute.login);
                },
                minWidth: double.infinity,
                color: Colors.transparent,
                textColor: kGreenColor,
              ),
              const VSpace(height: 32.0),
            ],
          ).paddingSymmetric(horizontal: kWidthPadding),
        ],
      ),
    );
  }
}
