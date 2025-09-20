import 'package:flutter/material.dart';
import 'package:tesla_car_app/constrains.dart';
import 'package:tesla_car_app/home_controller.dart';
import 'package:tesla_car_app/screens/components/temp_btn.dart';

class TempDetails extends StatelessWidget {
  const TempDetails({super.key, required HomeController controller})
    : _controller = controller;

  final HomeController _controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: defaultPadding, top: defaultPadding),
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 120,
              child: Row(
                children: [
                  TempBtn(
                    icon: "assets/icons/coolShape.svg",
                    onTap: _controller.toggleCool,
                    text: "cool",
                    isActive: _controller.isCoolActive,
                    color: primaryColor,
                  ),
                  SizedBox(width: defaultPadding),
                  TempBtn(
                    icon: "assets/icons/heatShape.svg",
                    onTap: _controller.toggleHeat,
                    text: "heat",
                    isActive: _controller.isHeatActive,
                    color: redColor,
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 120),
              child: Column(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      _controller.incTemp();
                    },
                    icon: Icon(Icons.arrow_drop_up_rounded, size: 80),
                  ),
                  Text(
                    "${_controller.temp}\u00B0C",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 86,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      _controller.decTemp();
                    },
                    icon: Icon(Icons.arrow_drop_down_rounded, size: 80),
                  ),
                ],
              ),
            ),

            Text(
              "CURRENT TEMPERATURE",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.white,
                fontSize: 16,
              ),
            ),

            SizedBox(height: defaultPadding),
            Row(
              children: [
                Column(
                  children: [
                    Text(
                      "inside".toUpperCase(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "20\u00B0C",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: defaultPadding),
                Column(
                  children: [
                    Text(
                      "outside".toUpperCase(),
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "30\u00B0C",
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
