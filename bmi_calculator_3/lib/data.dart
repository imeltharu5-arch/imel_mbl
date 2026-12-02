import "package:flutter/material.dart";


int heightValue = 175;
  int weightVal = 65;
  int ageVal = 35;
  int gender = 0;
  double bmi = 0.0;

  BoxDecoration boxDecor(double radius, Color boxColor) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      color: boxColor,
    );
  }