import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tesla_car_app/constrains.dart';

class LockWidget extends StatelessWidget {
  const LockWidget({super.key, required this.onTap, required this.isLocked});

  final bool isLocked;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedSwitcher(
        switchInCurve: Curves.easeInOutBack,
        transitionBuilder:
            (child, animation) =>
                ScaleTransition(scale: animation, child: child),
        duration: defaultDuration,
        child:
            isLocked
                ? SvgPicture.asset(
                  "assets/icons/door_unlock.svg",
                  key: ValueKey("unlock"),
                )
                : SvgPicture.asset(
                  "assets/icons/door_lock.svg",
                  key: ValueKey("lock"),
                ),
      ),
    );
  }
}
