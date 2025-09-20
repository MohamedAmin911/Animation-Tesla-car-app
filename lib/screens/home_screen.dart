import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tesla_car_app/constrains.dart';
import 'package:tesla_car_app/home_controller.dart';
import 'package:tesla_car_app/models/tyrePsi.dart';
import 'package:tesla_car_app/screens/components/bottom_nav.dart';
import 'package:tesla_car_app/screens/components/locks.dart';
import 'package:tesla_car_app/screens/components/temp_details.dart';
import 'package:tesla_car_app/screens/components/tyre_info_card.dart';
import 'package:tesla_car_app/screens/components/tyres.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final HomeController _controller = HomeController();
  late AnimationController _tempAnimationController;
  late AnimationController _tyreAnimationController;
  late Animation<double> _animateCarShift;
  late Animation<double> _showTempInfo;
  late Animation<double> _showGlow;
  late Animation<double> _tyreAnimation1;
  late Animation<double> _tyreAnimation2;
  late Animation<double> _tyreAnimation3;
  late Animation<double> _tyreAnimation4;
  late List<Animation<double>> _tyreAnimations;
  void initAnimationController() {
    _tempAnimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    _animateCarShift = CurvedAnimation(
      parent: _tempAnimationController,
      curve: Interval(0.2, 0.4),
    );

    _showTempInfo = CurvedAnimation(
      parent: _tempAnimationController,
      curve: Interval(0.45, 0.65),
    );

    _showGlow = CurvedAnimation(
      parent: _tempAnimationController,
      curve: Interval(0.7, 1),
    );
  }

  void initTyreAnimationController() {
    _tyreAnimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200),
    );

    _tyreAnimation1 = CurvedAnimation(
      parent: _tyreAnimationController,
      curve: Interval(0.34, 0.5),
    );
    _tyreAnimation2 = CurvedAnimation(
      parent: _tyreAnimationController,
      curve: Interval(0.5, 0.66),
    );
    _tyreAnimation3 = CurvedAnimation(
      parent: _tyreAnimationController,
      curve: Interval(0.66, 0.82),
    );
    _tyreAnimation4 = CurvedAnimation(
      parent: _tyreAnimationController,
      curve: Interval(0.82, 1),
    );
  }

  @override
  void initState() {
    initAnimationController();
    initTyreAnimationController();
    _tyreAnimations = [
      _tyreAnimation1,
      _tyreAnimation2,
      _tyreAnimation3,
      _tyreAnimation4,
    ];
    super.initState();
  }

  @override
  void dispose() {
    _tempAnimationController.dispose();
    _tyreAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _controller,
        _tyreAnimationController,
        _tempAnimationController,
      ]),
      builder: (context, snapshot) {
        return Scaffold(
          //------BOTTOM NAV BAR-------
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: BottomNav(
                onItemTapped: (index) {
                  if (index == 2) {
                    _tempAnimationController.forward();
                  } else if (_controller.selectedNavTab == 2 && index != 2) {
                    _tempAnimationController.reverse(from: 0.4);
                  }
                  if (index == 3) {
                    _tyreAnimationController.forward();
                  } else if (_controller.selectedNavTab == 3 && index != 3) {
                    _tyreAnimationController.reverse();
                  }
                  _controller.onTapChange(index);
                  _controller.toggleTyre();
                },
                selectedIndex: _controller.selectedNavTab,
              ),
            ),
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    //------CAR---------
                    SizedBox(
                      height: constraints.maxHeight,
                      width: constraints.maxWidth,
                    ),
                    Positioned(
                      height: constraints.maxHeight,
                      width: constraints.maxWidth,

                      left: constraints.maxWidth / 2 * _animateCarShift.value,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: constraints.maxHeight * 0.1,
                        ),
                        child: SvgPicture.asset(
                          "assets/icons/Car.svg",
                          width: double.infinity,
                        ),
                      ),
                    ),

                    //------LOCKS-------
                    ...locks(constraints, _controller),

                    //------BATTERY---------
                    AnimatedOpacity(
                      duration: defaultDuration,
                      opacity: _controller.selectedNavTab == 1 ? 1 : 0,
                      child: SvgPicture.asset(
                        "assets/icons/Battery.svg",
                        width: constraints.maxWidth * 0.45,
                      ),
                    ),
                    //top text
                    AnimatedPositioned(
                      top:
                          _controller.selectedNavTab == 1
                              ? constraints.maxHeight * 0.01
                              : -100,
                      duration: defaultDuration,
                      child: Column(
                        children: [
                          Text(
                            "220 mi",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "62%",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    //bottom text
                    AnimatedPositioned(
                      bottom:
                          _controller.selectedNavTab == 1
                              ? constraints.maxHeight * 0.01
                              : -100,
                      duration: defaultDuration,
                      child: Column(
                        children: [
                          Text(
                            "CHARGING",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "18 min remaining",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),

                    //------TEMPERATURE---------
                    //temp info
                    Positioned(
                      height: constraints.maxHeight,
                      width: constraints.maxWidth,
                      top: 60 * (1 - _showTempInfo.value),

                      child: Opacity(
                        opacity: _showTempInfo.value,
                        child: TempDetails(controller: _controller),
                      ),
                    ),
                    //temp glow
                    Positioned(
                      right: -180 * (1 - _showGlow.value),
                      child: AnimatedSwitcher(
                        duration: defaultDuration,
                        child:
                            _controller.isCoolActive
                                ? Image.asset(
                                  "assets/images/Cool_glow_2.png",
                                  width: 200,
                                )
                                : _controller.isHeatActive
                                ? Image.asset(
                                  "assets/images/Hot_glow_4.png",
                                  width: 200,
                                )
                                : Container(),
                      ),
                    ),

                    //------Tyres---------
                    ...tyres(constraints, _controller),
                    _controller.isShowTyre
                        ? GridView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: defaultPadding,
                                mainAxisSpacing: defaultPadding,
                                childAspectRatio:
                                    constraints.maxWidth /
                                    constraints.maxHeight,
                              ),
                          itemCount: demoPsiList.length,
                          itemBuilder: (context, index) {
                            final tyre = demoPsiList[index];
                            return ScaleTransition(
                              scale: _tyreAnimations[index],
                              child: TyreInfoCard(
                                isBottomTyre: index > 1,
                                pressure: tyre.psi,
                                temp: tyre.temp,
                                isLowPressure: tyre.isLowPressure,
                              ),
                            );
                          },
                        )
                        : Container(),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
