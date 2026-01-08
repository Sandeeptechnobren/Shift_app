import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';

class AppKeyboardAction extends StatelessWidget {
  const AppKeyboardAction({
    super.key,
    required this.child,
    this.actions,
    this.bothPlatform = false,
    this.disableScroll = false,
  });

  final Widget child;
  final List<KeyboardActionsItem>? actions;
  final bool bothPlatform;
  final bool disableScroll;

  @override
  Widget build(BuildContext context) {
    return KeyboardActions(
      disableScroll: disableScroll,
      config: KeyboardActionsConfig(
        keyboardActionsPlatform: bothPlatform? KeyboardActionsPlatform.ALL : KeyboardActionsPlatform.IOS,
        nextFocus: false,
        keyboardBarColor: kPrimaryColor,
        defaultDoneWidget: const Text('Done').semiBold().fontSize(16.0).color(kGreenColor),
        actions: actions,
      ),
      child: child,
    );
  }
}
