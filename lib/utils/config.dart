//set constant config here
import 'package:flutter/material.dart';

class Config {
  static MediaQueryData? mediaQueryData;
  static double? screenWidth;
  static double? screenHeight;

  //width and height initialization
  void init(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    screenWidth = mediaQueryData!.size.width;
    screenHeight = mediaQueryData!.size.height;
  }

  static double? get widthSize {
    return screenWidth;
  }

  static double? get heightSize {
    return screenHeight;
  }

  //define spacing height
  static const spaceSmall = SizedBox(height: 25);
  static final spaceMedium = SizedBox(height: screenHeight! * 0.05);
  static final spaceBig = SizedBox(height: screenHeight! * 0.08);

  //textform field border
  static const OutlinedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(8)),
  );

  static const focusBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(8)),
    borderSide: BorderSide(color: Colors.teal),
  );
  static const errorBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(8)),
    borderSide: BorderSide(color: Colors.red),
  );

  static const primaryColor = Colors.teal;
}

String capitalizeFirstAndLastWord(String input) {
  final words = input.trim().split(RegExp(r'\s+'));
  if (words.isEmpty) return input;
  if (words.length == 1) {
    final w = words.first;
    return w.isEmpty ? w : w[0].toUpperCase() + w.substring(1).toLowerCase();
  }
  // First word: capitalize first letter
  final first = words.first;
  words[0] = first.isEmpty
      ? first
      : first[0].toUpperCase() + first.substring(1).toLowerCase();
  // Last word: capitalize first letter
  final last = words.last;
  words[words.length - 1] = last.isEmpty
      ? last
      : last[0].toUpperCase() + last.substring(1).toLowerCase();
  return words.join(' ');
}
