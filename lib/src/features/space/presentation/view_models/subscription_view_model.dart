

import 'dart:collection';

import 'package:fitness/core/view_models/base_view_model.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/space/domain/packages/package_model.dart';
import 'package:fitness/src/features/space/domain/subscriptions/active_subscription_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../shared_widgets/modals/error_modal_content.dart';
import '../../data/repositories/subscription_repository.dart';

class SubscriptionViewModel extends BaseViewModel{
  final _subscriptionRepository = sl.get<SubscriptionRepository>();
  List<PackageModel> _packages = [];


  /// PACKAGES
  PackageModel get getFirstPackage => _packages.isNotEmpty ? _packages.first : PackageModel.initial();
  UnmodifiableListView<PackageModel> get getPackages => UnmodifiableListView(_packages);

  set setPackages(List<PackageModel> data){
    _packages = data;
    notifyListeners();
    _persistPackages();
  }

  Future<void> fetchPackages() async {
    setError = null;
    setLoading(true, component: 'packages');

    final result = await _subscriptionRepository.fetchPackages();
    result.fold((failure) {
      setComponentErrorType = {
        'component': 'packages',
        'error': FailureToMessage.mapFailureToMessage(failure),
      };
      setLoading(false, component: 'packages');
    }, (list) {
      setLoading(false, component: 'packages', notify: false);
      setPackages = list;
    });
  }

  Future<void> unsubscribe(BuildContext context, {required String subscriptionId}) async {
    AppDialog.loadingDialog(context);

    final result = await _subscriptionRepository.unsubscribe(subscriptionId: subscriptionId);
    if (context.mounted) {
      AppNavigator.pop(context);
    }

    result.fold((failure) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(failure),
          ),
        );
      });
    }, (data) {
      final userProvider = context.read<UserViewModel>();
      List<ActiveSubscriptionModel> activeSubscriptions = List.from(userProvider.getUser.getActiveSubscription)..removeWhere((sub) => sub.id == subscriptionId);
      userProvider.setUser = userProvider.getUser.copyWith(
        activeSubscriptions: activeSubscriptions,
      );
      AppNavigator.pop(context);
      AppDialog.showSuccessAlert(context, 'You\'ve unsubscribed');
    });
  }


  /// PACKAGES
  Future<void> _persistPackages() async {
    final _ = await _subscriptionRepository.persistPackages(_packages);
  }

  Future<void> _retrievePackages() async {
    final result = await _subscriptionRepository.retrievePackages();
    result.fold((l) => null, (data) => _packages = data);
  }

  initState() async{
    await _retrievePackages();
  }

}