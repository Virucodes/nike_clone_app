import 'package:flutter/material.dart';

class BottomCropper extends CustomClipper<Rect> {
  final double cropHeight;

  BottomCropper(this.cropHeight);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(0, 0, size.width, size.height - cropHeight);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Rect> oldClipper) {
    return true; // Reclip when parameters change
  }
}
