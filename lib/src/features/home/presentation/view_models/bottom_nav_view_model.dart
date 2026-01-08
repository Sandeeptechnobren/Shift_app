
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomNavViewModel extends ChangeNotifier{
  int _selectedNavTab = 0;
  int _workoutOnboardingPage = 0;
  final _workoutPageController = PageController();

  int get getSelectedNavTab => _selectedNavTab;

  set selectNavTab(int index){
    _selectedNavTab = index;
    notifyListeners();
  }

  set selectNavTabWithOutNotify(int index){
    _selectedNavTab = index;
  }

  PageController get getWorkoutPageController => _workoutPageController;
  int get getWorkoutOnboardingPage => _workoutOnboardingPage;

  void navigateWorkoutOnboardingPage(){
    _workoutPageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  void setWorkoutOnboardingPage(int index, [bool navigate = true]){
    _workoutOnboardingPage = index;
    notifyListeners();
    if(navigate) navigateWorkoutOnboardingPage();
  }

  @override
  void dispose() {
    _workoutPageController.dispose();
    super.dispose();
  }
}