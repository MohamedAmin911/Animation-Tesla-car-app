import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tesla_car_app/home_controller.dart';

List<Widget> tyres(BoxConstraints constraints, HomeController controller) {
  {
    return [
      //top left
      Positioned(
        left: constraints.maxWidth * 0.2,
        top: constraints.maxHeight * 0.22,
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 600),
          opacity: controller.selectedNavTab == 3 ? 1 : 0,
          child: SvgPicture.asset("assets/icons/FL_Tyre.svg"),
        ),
      ),
      //top right
      Positioned(
        right: constraints.maxWidth * 0.2,
        top: constraints.maxHeight * 0.22,
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 600),
          opacity: controller.selectedNavTab == 3 ? 1 : 0,
          child: SvgPicture.asset("assets/icons/FL_Tyre.svg"),
        ),
      ),
      //bottom left
      Positioned(
        left: constraints.maxWidth * 0.2,
        bottom: constraints.maxHeight * 0.22,
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 600),
          opacity: controller.selectedNavTab == 3 ? 1 : 0,
          child: SvgPicture.asset("assets/icons/FL_Tyre.svg"),
        ),
      ),
      //bottom right
      Positioned(
        right: constraints.maxWidth * 0.2,
        bottom: constraints.maxHeight * 0.22,
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 600),
          opacity: controller.selectedNavTab == 3 ? 1 : 0,
          child: SvgPicture.asset("assets/icons/FL_Tyre.svg"),
        ),
      ),
    ];
  }
}
