import 'package:flutter/material.dart';
import 'package:tesla_car_app/constrains.dart';

class TyreInfoCard extends StatelessWidget {
  const TyreInfoCard({
    super.key,
    required this.isBottomTyre,
    required this.pressure,
    required this.temp,
    required this.isLowPressure,
  });
  final bool isBottomTyre;
  final bool isLowPressure;
  final double pressure;
  final int temp;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color:
            isLowPressure
                ? const Color.fromARGB(25, 255, 83, 103)
                : const Color.fromARGB(25, 83, 249, 255),
        border: Border.all(
          color: isLowPressure ? redColor : primaryColor,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(10),
      ),

      child:
          !isBottomTyre
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text: pressure.toString(),
                      style: TextStyle(
                        color: isLowPressure ? redColor : primaryColor,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: " psi",
                          style: TextStyle(
                            color: isLowPressure ? redColor : primaryColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "$temp\u00B0C",
                    style: TextStyle(
                      color: isLowPressure ? redColor : primaryColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Spacer(),
                  isLowPressure ? LowPressureText() : Container(),
                ],
              )
              : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isLowPressure ? LowPressureText() : Container(),
                  const Spacer(),
                  Text.rich(
                    TextSpan(
                      text: pressure.toString(),
                      style: TextStyle(
                        color: isLowPressure ? redColor : primaryColor,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: " psi",
                          style: TextStyle(
                            color: isLowPressure ? redColor : primaryColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "$temp\u00B0C",
                    style: TextStyle(
                      color: isLowPressure ? redColor : primaryColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
    );
  }
}

class LowPressureText extends StatelessWidget {
  const LowPressureText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "LOW",
          style: TextStyle(
            color: redColor,
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "PRESSURE",
          style: TextStyle(
            color: redColor,
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
