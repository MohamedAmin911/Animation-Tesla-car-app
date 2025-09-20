import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tesla_car_app/constrains.dart';

class TempBtn extends StatelessWidget {
  const TempBtn({
    super.key,
    required this.icon,
    this.isActive = true,
    required this.onTap,
    required this.text,
    required this.color,
  });
  final String icon, text;
  final bool isActive;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            // curve: Curves.easeInOutBack,
            height: isActive ? 76 : 50,
            width: isActive ? 76 : 50,
            child: SvgPicture.asset(
              icon,
              color: isActive ? color : Colors.white38,
            ),
          ),
        ),
        SizedBox(height: defaultPadding / 2),

        AnimatedDefaultTextStyle(
          duration: Duration(milliseconds: 200),
          style: TextStyle(
            color: isActive ? color : Colors.white38,
            fontSize: 16,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
          child: Text(text.toUpperCase()),
        ),
      ],
    );
  }
}
