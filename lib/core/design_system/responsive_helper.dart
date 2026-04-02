
import 'package:flutter/material.dart';

class Responsive {
  final double screenWidth;
  final double screenHeight;

  late double scaleWidth;
  late double scaleHeight;
  late double scaleFont;

  Responsive(BuildContext context)
      : screenWidth = MediaQuery.of(context).size.width,
        screenHeight = MediaQuery.of(context).size.height {
    
    scaleWidth = screenWidth / 390;
    scaleHeight = screenHeight / 844;

    scaleFont = ((scaleWidth + scaleHeight) / 2)
        .clamp(0.8, 1.5); 

    // تعديل للوضع Landscape (horizontal) → نصغر شويه بدل ما نكبر
    if (screenWidth > screenHeight) {
      scaleWidth *= 0.85; // أصغر 15%
      scaleHeight *= 0.85;
      scaleFont *= 0.9;
    }
  }

  double w(double width) {
    double value = width * scaleWidth;
    if (value < width * 0.7) value = width * 0.7;
    if (value > width * 1.5) value = width * 1.5;
    return value;
  }

  double h(double height) {
    double value = height * scaleHeight;
    if (value < height * 0.7) value = height * 0.7;
    if (value > height * 1.5) value = height * 1.5;
    return value;
  }

  double sp(double fontSize) {
    double value = fontSize * scaleFont;
    if (value < fontSize * 0.7) value = fontSize * 0.7;
    if (value > fontSize * 1.5) value = fontSize * 1.5;
    return value;
  }
}














// import 'package:flutter/material.dart';

// class Responsive {
//   final double screenWidth;
//   final double screenHeight;

//   late double scaleWidth;
//   late double scaleHeight;
//   late double scaleFont;

//   Responsive(BuildContext context)
//       : screenWidth = MediaQuery.of(context).size.width,
//         screenHeight = MediaQuery.of(context).size.height {
    
//     scaleWidth = screenWidth / 390;
//     scaleHeight = screenHeight / 844;

//     scaleFont = ((scaleWidth + scaleHeight) / 2)
//         .clamp(0.8, 1.5); 

//     if (screenWidth > screenHeight) {
//       scaleWidth *= 1.2;
//       scaleHeight *= 1.2;
//       scaleFont *= 1.2;
//     }
//   }

//   double w(double width) {
//     double value = width * scaleWidth;
//     if (value < width * 0.7) value = width * 0.7;
//     if (value > width * 1.5) value = width * 1.5;
//     return value;
//   }

//   double h(double height) {
//     double value = height * scaleHeight;
//     if (value < height * 0.7) value = height * 0.7;
//     if (value > height * 1.5) value = height * 1.5;
//     return value;
//   }

//   double sp(double fontSize) {
//     double value = fontSize * scaleFont;
//     if (value < fontSize * 0.7) value = fontSize * 0.7;
//     if (value > fontSize * 1.5) value = fontSize * 1.5;
//     return value;
//   }
// }







