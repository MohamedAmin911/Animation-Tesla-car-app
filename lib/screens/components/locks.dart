import 'package:flutter/material.dart';
import 'package:tesla_car_app/constrains.dart';
import 'package:tesla_car_app/home_controller.dart';
import 'package:tesla_car_app/screens/components/lock_widget.dart';

List<Widget> locks(BoxConstraints constraints, HomeController controller) {
  return [
    //right door
    AnimatedPositioned(
      duration: defaultDuration,
      right:
          controller.selectedNavTab == 0
              ? constraints.maxWidth * 0.03
              : constraints.maxWidth / 2,
      child: AnimatedOpacity(
        duration: defaultDuration,
        opacity: controller.selectedNavTab == 0 ? 1 : 0,
        child: LockWidget(
          isLocked: controller.isRightDoorLoceked,
          onTap: controller.updateRightDoorLock,
        ),
      ),
    ),
    //left door
    AnimatedPositioned(
      duration: defaultDuration,
      left:
          controller.selectedNavTab == 0
              ? constraints.maxWidth * 0.03
              : constraints.maxWidth / 2,
      child: AnimatedOpacity(
        duration: defaultDuration,
        opacity: controller.selectedNavTab == 0 ? 1 : 0,
        child: LockWidget(
          isLocked: controller.isLeftDoorLoceked,
          onTap: controller.updateLeftDoorLock,
        ),
      ),
    ),
    //trunk
    AnimatedPositioned(
      duration: defaultDuration,
      bottom:
          controller.selectedNavTab == 0
              ? constraints.maxHeight * 0.2
              : constraints.maxHeight / 2,
      child: AnimatedOpacity(
        duration: defaultDuration,
        opacity: controller.selectedNavTab == 0 ? 1 : 0,
        child: LockWidget(
          isLocked: controller.isTrunkLoceked,
          onTap: controller.updateTrunkLock,
        ),
      ),
    ),
    //hood
    AnimatedPositioned(
      duration: defaultDuration,
      top:
          controller.selectedNavTab == 0
              ? constraints.maxHeight * 0.15
              : constraints.maxHeight / 2,
      child: AnimatedOpacity(
        duration: defaultDuration,
        opacity: controller.selectedNavTab == 0 ? 1 : 0,
        child: LockWidget(
          isLocked: controller.isHoodLoceked,
          onTap: controller.updateHoodLock,
        ),
      ),
    ),
  ];
}
