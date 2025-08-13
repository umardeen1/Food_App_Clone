import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UiHelper {
  static get color => null;

  static CustomImage({required String img}) {
    return Image.asset("assets/images/$img");
  }

  static CustomText({
    required String text,
    required double fontsize,
    required Color color,
    required FontWeight fontweight,
    String? fontfamily,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontsize,
        fontWeight: fontweight,
        fontFamily: fontfamily ?? "Regular",
        color: color,
      ),
    );
  }
}
