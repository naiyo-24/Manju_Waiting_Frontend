import 'package:flutter/material.dart';

/// Represents a clinic department/category in the top marquee bar.
class ClinicCategoryModel {
  final String id;
  final String title;
  final String titleEn;
  final IconData icon;

  const ClinicCategoryModel({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.icon,
  });

  factory ClinicCategoryModel.fromJson(Map<String, dynamic> json) {
    final title = (json['title'] ?? '').toString();
    return ClinicCategoryModel(
      id: (json['id'] ?? '').toString(),
      title: title,
      titleEn: (json['titleEn'] ?? title).toString(),
      icon: Icons.local_hospital_rounded,
    );
  }
}

/// Represents a diagnostic lab test in the showcase and bottom marquee bar.
class LabTestModel {
  final String id;
  final String name;
  final String nameEn;
  final String description;
  final String descriptionEn;
  final String? imageUrl;
  final IconData icon;

  const LabTestModel({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.description,
    required this.descriptionEn,
    this.imageUrl,
    required this.icon,
  });

  factory LabTestModel.fromJson(Map<String, dynamic> json) {
    final name = (json['name'] ?? '').toString();
    final description = (json['description'] ?? '').toString();
    return LabTestModel(
      id: (json['id'] ?? '').toString(),
      name: name,
      nameEn: (json['nameEn'] ?? name).toString(),
      description: description,
      descriptionEn: (json['descriptionEn'] ?? description).toString(),
      imageUrl: json['imageUrl']?.toString(),
      icon: Icons.biotech_rounded,
    );
  }
}

/// Represents a step in the "How to Book Appointment" guide.
class BookingStepModel {
  final int stepNumber;
  final String title;
  final String description;

  const BookingStepModel({
    required this.stepNumber,
    required this.title,
    required this.description,
  });
}
