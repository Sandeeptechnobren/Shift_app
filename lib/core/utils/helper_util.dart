
import 'dart:io';

import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/domain/models/connected_device/device_model.dart';
import 'package:intl/intl.dart';

import '../routing/app_navigator.dart';
import '../routing/app_route.dart';
import '../services/git_it_service_locator.dart';
import '../services/local_storage_service.dart';


class HelperUtil{
  static void logOut(){
    sl.get<LocalStorageService>().clearOnLogout();
    AppNavigator.go(AppNavigator.navigatorContext, '/${AppRoute.onboardingScreen}');
  }

  static bool get isIOS => Platform.isIOS;
  static bool get isAndroid => Platform.isAndroid;

  static int get timeOutSeconds => 6000;

  static String addZeroToSingleInteger(int? time) => (time?? 0).toString().padLeft(2, '0');

  static String get getOSPlatform {
    if (Platform.isAndroid) return 'android';

    if (Platform.isIOS) return 'ios';

    return 'unknown';
  }

  static List<int> get getStepGoalList{
    List<int> numbers = [];
    for(int i = 1; i <= 90; i++) {
      int value;
      if (i <= 10) {
        value = i * 1000;
      } else {
        value = 10000 + (i - 10) * 500;
      }
      if (value <= 50000) {
        numbers.add(value);
      }
    }
    return numbers;
  }

  //equipment weight list
  static List<String> get getWeightList {
    List<String> weights = [];
    for (int i = 1; i <= 50; i++) {
      int weight;
      if (i <= 10) {
        weight = i; // For the first 10, 1kg, 2kg, ..., 10kg
      } else {
        weight = 10 + (i - 10) * 2; // For the rest, increasing by 2kg, e.g., 12kg, 14kg, ..., up to 50kg
      }
      if (weight <= 100) { // Limiting to a max of 100kg
        weights.add("${weight}kg");
      }
    }
    return weights;
  }

// user weight list
  static List<String> get getUserWeightList {
    return List.generate(250 - 30 + 1, (index) => "${30 + index}kg");
  }

  // height list in cm
  static List<String> get getHeightList {
    return List.generate(101, (index) =>  "${120 + index}cm");
  }

  // breather time list with common intervals
  static List<String> get getBreatherTimeList {
    List<int> times = [15, 20, 25, 30, 45, 60, 90, 120, 180];
    return times.map((t) => "${t}s").toList();
  }


  static String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years year${years != 1 ? 's' : ''} ago';
    } else if (difference.inDays >= 30) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months != 1 ? 's' : ''} ago';
    } else if (difference.inDays >= 7) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks week${weeks != 1 ? 's' : ''} ago';
    } else if (difference.inDays >= 1) {
      return '${difference.inDays} day${difference.inDays != 1 ? 's' : ''} ago';
    } else if (difference.inHours >= 1) {
      return '${difference.inHours} hr${difference.inHours != 1 ? 's' : ''} ago';
    } else if (difference.inMinutes >= 1) {
      return '${difference.inMinutes} min${difference.inMinutes != 1 ? 's' : ''} ago';
    } else {
      return 'now';
    }
  }

  static String getOrdinal(int number) {
    if (number % 100 >= 11 && number % 100 <= 13) {
      return "${number}th";
    }
    switch (number % 10) {
      case 1:
        return "${number}st";
      case 2:
        return "${number}nd";
      case 3:
        return "${number}rd";
      default:
        return "${number}th";
    }
  }

  static String formatNumber(int num) {
    if (num < 1000) {
      return num.toString();
    } else if (num < 1000000) {
      return '+${(num / 1000).toStringAsFixed(0)}K';
    } else if (num < 1000000000) {
      return '+${(num / 1000000).toStringAsFixed(0)}M';
    } else {
      return '+${(num / 1000000000).toStringAsFixed(0)}B';
    }
  }

  static String _iosWearableDescription(String name){
    if(name == kAppleHealth) return 'Apple Health combines activity data from your phone and any other connected sources.';
    if(name == kAppleWatch) {
      return '''Connect Shift to Apple Health to see activity data from Apple Watch in Shift.
    \nApple Health syncs and combines activity data from your Apple Watch and your phone.''';
    }
    if(name == kPhone) return 'Connect Shift to this Iphone to see activity data from Iphone in Shift.';

    if(name == kGarmin){
      return '''To sync activity data from your Garmin device:\n
1. Connect Shift to Apple Health\n2. Sync Garmin data with Apple Health via Garmin App\n
Once connected, Shift will show steps from Apple Health - which combines activity data from your synced devices and your phone.
    ''';
    }
    if(name == kFitbit){
      return '''To sync activity data from your Fitbit:\n
1. Connect Shift to Apple Health\n2. Sync Fitbit data with Apple Health\n
You'll need to use a 3rd party app like Sync Solver or Power Sync to sync Fitbit steps to Apple Health (and Shift) since Fitbit doesn't sync with Apple Health directly.
    ''';
    }

    if(name == kWithings){
      return '''To sync activity data from your Withings device:\n
1. Connect Shift to Apple Health\n2. Sync your Withings data with Apple Health via Withings app\n
Once connected, Shift will show steps from Apple Health - which combines activity data from your synced devices and your phone.
    ''';
    }

    if(name == kXiaomi){
      return '''To sync activity data from your Xiaomi device:\n
1. Connect Shift to Apple Health\n2. Sync your Xiaomi data with Apple Health via Xiaomi app\n
Once connected, Shift will show steps from Apple Health - which combines activity data from your synced devices and your phone.
    ''';
    }

    return '''To sync activity data from your wearable device:\n
1. Connect Shift to Apple Health\n2. Sync your wearable with Apple Health\n
Apple Health should combine activity data from your device and Iphone's built-in fitness tracker without duplication.\n
Note: Shift from your device will show up here once the data has synced with Apple Health.
    ''';
  }

  static String _androidWearableDescription(String name){
    if(name == kGoogleFitService) return 'Google Fit Service combines activity data from your phone and any other connected sources.';

    if(name == kPhone) return 'Connect Shift to this Phone to see activity data from your Android in Shift.';

    if(name == kSamsungHealth){
      return '''To sync activity data from your Samsung Health:\n
1. Connect Shift to Google Fit Service\n2. Sync your Samsung Health data with Google Fit Service via Samsung Health app\n
Once connected, Shift will show steps from Google Fit Service - which combines activity data from your synced data and your phone.
    ''';
    }

    if(name == kGarmin){
      return '''To sync activity data from your Garmin device:\n
1. Connect Shift to Google Fit Service\n2. Sync Garmin data with Google Fit Service via Garmin App\n
Once connected, Shift will show steps from Google Fit Service - which combines activity data from your synced devices and your phone.
    ''';
    }
    if(name == kFitbit){
      return '''To sync activity data from your Fitbit:\n
1. Connect Shift to Google Fit Service\n2. Sync Fitbit data with Google Fit Service via Google Health Connect\n
    ''';
    }

    if(name == kWithings){
      return '''To sync activity data from your Withings device:\n
1. Connect Shift to Google Fit Service\n2. Sync your Withings data with Google Fit Service via Withings app\n
Once connected, Shift will show steps from Google Fit Service - which combines activity data from your synced devices and your phone.
    ''';
    }

    if(name == kXiaomi){
      return '''To sync activity data from your Xiaomi device:\n
1. Connect Shift to Google Fit Service\n2. Sync your Xiaomi data with Google Fit Service via Xiaomi app\n
Once connected, Shift will show steps from Google Fit Service - which combines activity data from your synced devices and your phone.
    ''';
    }

    return '''To sync activity data from your wearable device:\n
1. Connect Shift to Google Fit Service\n2. Sync your wearable with Google Fit Service\n
Google Fit Service should combine activity data from your device and Phone's built-in fitness tracker without duplication.\n
Note: Shift from your device will show up here once the data has synced with Google Fit Service.
    ''';
  }

  static String getWearableDescription(DeviceModel device){
    return isIOS? _iosWearableDescription(device.name.toLowerCase()) : _androidWearableDescription(device.name.toLowerCase());
  }

  static String formatNumberToK(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(number % 1000 == 0 ? 0 : 1)}K';
    }
    return number.toString();
  }

  static bool isChallengeClosed(String closeDate){
    if(closeDate.isEmpty) return false;
    final date = DateTime.parse(closeDate);
    final now = DateTime.now();
    final dateOnly = DateTime(date.year, date.month, date.day);
    final nowOnly = DateTime(now.year, now.month, now.day);

    return nowOnly.isAfter(dateOnly);
  }

  static String formatWithCommas(int number) {
    final formatter = NumberFormat('#,##0');
    return formatter.format(number);
  }


}