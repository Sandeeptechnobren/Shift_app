
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/common/app_load_more.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/network_image_view.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../../shared_widgets/common/zloading.dart';
import '../../domain/participants/participant_model.dart';
import 'challenge_activity_item.dart';

class ParticipantDetailModalContent extends StatefulWidget {
  const ParticipantDetailModalContent({
    super.key,
    required this.participant,
  });

  final ParticipantModel participant;

  @override
  State<ParticipantDetailModalContent> createState() => _ParticipantDetailModalContentState();
}

class _ParticipantDetailModalContentState extends State<ParticipantDetailModalContent> {

  // Future<void> fetchUserActivities([int pageNumber = 1]) async{
  //   if(!mounted) return;
  //   final challengeProvider = context.read<ChallengeViewModel>();
  //   await challengeProvider.fetchUserSessionActivities(
  //     widget.participant.user.id,
  //     challengeProvider.getChallenges.first.id,
  //     pageNumber: pageNumber,
  //   );
  // }
  Future<void> fetchActivities([int pageNumber = 1]) async{
    if(!mounted) return;
    final challengeProvider = context.read<ChallengeViewModel>();
    // if(widget.participant.user.username == ''){}
    await challengeProvider.fetchSessionActivities(
      widget.participant.id,
      // challengeProvider.getUserChallenge.userChallengeId,
      pageNumber: pageNumber,
    );
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await fetchActivities();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final participant = widget.participant;
    return PopupModalBody(
      title: 'User Details',
      child: BaseView<ChallengeViewModel>(
        builder: (context, challengeConsumer, child){
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(AppThemeUtil.radius(16)),
                decoration: BoxDecoration(
                  color: kPrimary300,
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                ),
                child: Row(
                  children: [
                    participant.user.hasProfilePhoto ? NetworkImageView(
                      imageUrl: participant.user.imagePath?? '',
                      width: AppThemeUtil.radius(80),
                      height: AppThemeUtil.radius(80),
                      radius: 100.0,
                      shape: BoxShape.circle,
                    ) :
                    CircleAvatar(
                      maxRadius: AppThemeUtil.radius(40),
                      backgroundColor: kWhiteColor.withOpacity(0.1),
                      child: CircleAvatar(
                        maxRadius: AppThemeUtil.radius(39),
                        backgroundColor: const Color(0xFF445563),
                        child: ZSvgIcon(
                          SvgAsset.user,
                          size: AppThemeUtil.radius(32.0),
                        ),
                      ),
                    ),
                    const HSpace(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(participant.user.username).extraBold().fontSize(20).color(kWhiteColor),

                        if(participant.user.hasCountry) ...[
                          const VSpace(height: 4.0),
                          Row(
                            children: [
                              NetworkImageView(
                                imageUrl: participant.user.getCountryImageUrl,
                                shape: BoxShape.circle,
                                width: AppThemeUtil.radius(14),
                                height: AppThemeUtil.radius(14),
                                radius: 100,
                              ),
                              const HSpace(width: 4),
                              Text(participant.user.country?.name?? 'Ghana').regular().fontSize(14).color(kWhiteColor50),
                            ],
                          ),
                        ],
                      ],
                    ).flexible(),
                  ],
                ),
              ),

              const VSpace(height: 32),
              const Text('Statistics').regular().fontSize(16).color(kWhiteColor50),
              const VSpace(height: 16),
              SizedBox(
                height: MediaQuery.of(context).size.height * (MediaQuery.of(context).size.height < 560 ? 0.4 : 0.45),
                child: Builder(
                  builder: (context) {
                    // if (challengeConsumer.getComponentLoading('userSessionActivities')) {
                    //   return const Center(child: ZLoading());
                    // }
                    //
                    // if(challengeConsumer.isComponentErrorType('userSessionActivities')){
                    //   return Center(child: Text(challengeConsumer.componentErrorType?['error']?? '').bold().fontSize(16).color(kWhiteColor).alignText(TextAlign.center));
                    // }
                    //
                    // if(challengeConsumer.getUserSessionActivities.isEmpty){
                    //   return Center(child: const Text('No session activity found.').bold().fontSize(16).color(kWhiteColor).alignText(TextAlign.center));
                    // }
                    if (challengeConsumer.getComponentLoading('sessionActivities') && challengeConsumer.getSessionActivities.isEmpty) {
                      return const Center(child: ZLoading());
                    }

                    if(challengeConsumer.isComponentErrorType('sessionActivities')){
                      return Center(child: Text(challengeConsumer.componentErrorType?['error']?? '').bold().fontSize(16).color(kWhiteColor));
                    }

                    if(challengeConsumer.getSessionActivities.isEmpty){
                      return Center(child: const Text('No session activity found.').bold().fontSize(16).color(kWhiteColor));
                    }

                    return AppLoadMore(
                      isFinish: challengeConsumer.isSessionActivitiesFinish,
                      onLoadMore: () => fetchActivities(challengeConsumer.getSessionActivitiesMeta.currentPage + 1),
                      children: [
                        const VSpace(height: 20.0),
                        ListView.builder(
                          primary: false,
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(
                              vertical: AppThemeUtil.height(24)
                          ),
                          itemCount: challengeConsumer.getSessionActivities.length,
                          itemBuilder: (context, index){
                            // int currentIndex = challengeConsumer.getUserSessionActivities.length - index;
                            // final activity = challengeConsumer.getUserSessionActivities[index];
                            int currentIndex = challengeConsumer.getSessionActivities.length - index;
                            final activity = challengeConsumer.getSessionActivities[index];
                            return ChallengeActivityItem(
                              session: activity,
                              index: currentIndex,
                            ).paddingOnly(bottom: 24);
                          },
                        )
                      ],
                    );
                  }
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
