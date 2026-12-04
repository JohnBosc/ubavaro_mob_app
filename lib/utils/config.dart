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
  // ── Responsive vertical spacers ──────────────────────────────
  static Widget spaceSmall(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return SizedBox(height: h * 0.012); // ~10px on a 800px-tall phone
  }

  static Widget spaceMedium(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return SizedBox(height: h * 0.024); // ~20px
  }

  static Widget spaceBig(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return SizedBox(height: h * 0.048); // ~40px
  }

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
