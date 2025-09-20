import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  bool isRightDoorLoceked = false;
  bool isLeftDoorLoceked = false;
  bool isTrunkLoceked = false;
  bool isHoodLoceked = false;
  int selectedNavTab = 0;
  bool isCoolActive = true;
  bool isHeatActive = false;
  bool isShowTyre = false;
  int temp = 29;
  void toggleTyre() {
    if (selectedNavTab == 3) {
      isShowTyre = true;
      notifyListeners();
    } else {
      isShowTyre = false;
      notifyListeners();
    }
  }

  void incTemp() {
    temp++;
    notifyListeners();
  }

  void decTemp() {
    temp--;
    notifyListeners();
  }

  void toggleCool() {
    isCoolActive = !isCoolActive;
    isCoolActive ? isHeatActive = false : null;
    notifyListeners();
  }

  void toggleHeat() {
    isHeatActive = !isHeatActive;
    isHeatActive ? isCoolActive = false : null;
    notifyListeners();
  }

  void onTapChange(int index) {
    selectedNavTab = index;
    notifyListeners();
  }

  void updateRightDoorLock() {
    isRightDoorLoceked = !isRightDoorLoceked;
    notifyListeners();
  }

  void updateLeftDoorLock() {
    isLeftDoorLoceked = !isLeftDoorLoceked;
    notifyListeners();
  }

  void updateTrunkLock() {
    isTrunkLoceked = !isTrunkLoceked;
    notifyListeners();
  }

  void updateHoodLock() {
    isHoodLoceked = !isHoodLoceked;
    notifyListeners();
  }
}
