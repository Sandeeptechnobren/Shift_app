import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class ChatWithGinaScreen extends StatefulWidget {
  const ChatWithGinaScreen({super.key});

  @override
  State<ChatWithGinaScreen> createState() => _ChatWithGinaScreenState();
}

class _ChatWithGinaScreenState extends State<ChatWithGinaScreen> {
  final List<Message> messages = [
    Message(
      "Welcome to your new fitness journey with Just Geen! Let's get started by setting up a personalized workout program just for you 😊",
      false,
      time: "11:45",
      status: "Delivered",
      senderName: "Gina",
    ),
    Message(
      "Ok cool,so tell me a bit about your fitness goals. Are you looking to lose weight, gain muscle, or perhaps improve flexibility?",
      false,
      time: "11:46",
      status: "Delivered",
      senderName: "Gina",
    ),
    Message(
      "I’m trying to gain some muscles and get flexible while at it",
      true,
      time: "11:48",
      status: "Delivered",
    ),
    Message(
      "How would you describe your current fitness level? (Beginner, Intermediate, Advanced)",
      false,
      time: "11:46",
      status: "Delivered",
      senderName: "Gina",
    ),
    Message(
      "Intermediate",
      true,
      time: "11:49",
      status: "Delivered",
    ),
    Message(
      "My workout programs are usually 4-days a week, so let’s start you off with that. Which will allow you to have a few days of rest. You can complete the 4 days in any order or day as you like",
      false,
      time: "11:46",
      status: "Delivered",
      senderName: "Gina",
    ),
    Message(
      "Fine with me",
      true,
      time: "11:49",
      status: "Delivered",
    ),
    Message(
      "What types of workouts do you enjoy? (e.g., Yoga, HIIT, Strength Training, Cardio) - List should be what Gina provides us",
      false,
      time: "11:46",
      status: "Delivered",
      senderName: "Gina",
    ),
    Message(
      "All",
      true,
      time: "11:49",
      status: "Delivered",
    ),
    Message(
      "Great! Based on what you've told me, I’ll craft a personalized workout plan for you. Give me a moment...",
      false,
      time: "11:46",
      status: "Delivered",
      senderName: "Gina",
    ),
    Message(
      "Great! Click on the button below",
      false,
      time: "11:50",
      status: "Delivered",
      senderName: "Gina",
      hasButtons: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: true,
      appBarBackgroundColor: Color(0xFF293948),
      title: "Workout",
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];

                  final isLastInGroup = index == messages.length - 1 ||
                      messages[index + 1].isMe != msg.isMe;
                  final isFirstInGroup =
                      index == 0 || messages[index - 1].isMe != msg.isMe;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: msg.isMe
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        if (!msg.isMe) ...[
                          // avatar only on first in group
                          if (isFirstInGroup)
                            Column(
                              children: [
                                CircleAvatar(
                                  backgroundImage:
                                      AssetImage(ImageAsset.justGeensProfile),
                                  backgroundColor: Colors.transparent,
                                  radius: 16,
                                ),
                              ],
                            )
                          else
                            const HSpace(width: 32),
                          const HSpace(width: 6),
                        ],

                        // Name + bubble + time
                        Flexible(
                          child: Column(
                            crossAxisAlignment: msg.isMe
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              // show name only on first bubble in group
                              if (!msg.isMe &&
                                  isFirstInGroup &&
                                  msg.senderName != null)
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 2, bottom: 2),
                                  child: Text(
                                    msg.senderName!,
                                  ).fontSize(14).color(kWhiteColor).bold(),
                                ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14, horizontal: 14),
                                decoration: BoxDecoration(
                                  color: msg.isMe ? kGreenColor : kWhiteColor10,
                                  borderRadius: BorderRadius.only(
                                    topLeft: msg.isMe
                                        ? Radius.circular(
                                            isFirstInGroup ? 18 : 18)
                                        : Radius.circular(
                                            isFirstInGroup ? 6 : 18),
                                    topRight: msg.isMe
                                        ? Radius.circular(
                                            isFirstInGroup ? 6 : 18)
                                        : Radius.circular(18),
                                    bottomLeft: Radius.circular(18),
                                    bottomRight: Radius.circular(18),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      msg.text,
                                    ).fontSize(16).regular().color(kWhiteColor),
                                    if (msg.hasButtons) ...[
                                      const VSpace(height: 8),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          _buildReplyButton("Start Workout"),
                                        ],
                                      ),
                                    ]
                                  ],
                                ),
                              ),

                              if (isLastInGroup)
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 2, left: 4, right: 4),
                                  child: Text(
                                    "${msg.status}    ${msg.time}",
                                  ).fontSize(14).regular().color(kWhiteColor70),
                                ),
                            ],
                          ),
                        ),

                        if (msg.isMe) ...[
                          const HSpace(width: 6),
                          if (isFirstInGroup)
                            CircleAvatar(
                              maxRadius: AppThemeUtil.radius(16),
                              backgroundColor: kWhiteColor.withOpacity(0.1),
                              child: CircleAvatar(
                                maxRadius: AppThemeUtil.radius(16),
                                backgroundColor: const Color(0xFF445563),
                                child: ZSvgIcon(
                                  SvgAsset.user,
                                  size: AppThemeUtil.radius(16.0),
                                ),
                              ),
                            )
                          else
                            const HSpace(width: 32),
                        ],
                      ],
                    ),
                  );
                }),
          ),
          _buildInputBox(),
        ],
      ),
    );
  }

  Widget _buildReplyButton(String label) {
    return Container(
      margin: EdgeInsets.only(top: 6),
      child: AppPrimaryButton(
        text: label,
        onPressed: () {
          print("$label tapped");
        },
      ),
    );
  }

  Widget _buildInputBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      color: kWhiteColor10,
      child: Row(
        children: [
          /// TextField container
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF3C4A57),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  /// Left - Emoji icon
                  Image.asset(
                    ImageAsset.faces,
                    height: 20,
                    width: 20,
                    fit: BoxFit.cover,
                  ),

                  const SizedBox(width: 8),

                  /// Middle - Input field
                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Type message",
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  /// Right - Plus icon
                  Icon(Icons.add_circle_outline,
                      color: Colors.grey, size: 22),
                ],
              ),
            ),
          ),

          const HSpace(width: 8),

          /// Send button
          CircleAvatar(
            backgroundColor: kGreenColor,
            child: Image.asset(
              ImageAsset.send,
              height: 20,
              width: 20,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}

class Message {
  final String text;
  final bool isMe;
  final String time;
  final String status;
  final bool hasButtons;
  final String? senderName;

  Message(
    this.text,
    this.isMe, {
    required this.time,
    required this.status,
    this.hasButtons = false,
    this.senderName,
  });
}
