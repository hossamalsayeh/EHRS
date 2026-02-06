import 'package:flutter/material.dart';

class VitalSignModel {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;

  const VitalSignModel({
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });
}
