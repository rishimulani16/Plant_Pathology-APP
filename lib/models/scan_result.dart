import 'dart:io';
import 'package:flutter/material.dart';

class ScanResult {
  final String id;
  final File image;
  final String diseaseName;
  final double confidence;
  final String description;
  final DateTime date;

  ScanResult({
    required this.id,
    required this.image,
    required this.diseaseName,
    required this.confidence,
    required this.description,
    required this.date,
  });

  // Get color based on disease type
  Color get diseaseColor {
    switch (diseaseName.toLowerCase()) {
      case 'healthy':
        return const Color(0xFF4ECDC4); // Cyan/Teal
      case 'rust':
        return const Color(0xFFEF5350); // Red
      case 'scrub':
        return const Color(0xFFFF9E80); // Orange
      case 'multiple':
        return const Color(0xFFEC407A); // Pink
      default:
        return const Color(0xFF9E9E9E); // Gray
    }
  }
}
