import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Data model representing a doctor displayed on the Outdoor screen in both English and Bengali.
class DoctorModel {
  final String id;

  // Bengali fields
  final String name;
  final String specialty;
  final List<String> qualifications;
  final String experienceBadge;
  final String scheduleDay;
  final String scheduleTime;
  final String address;

  // English fields
  final String nameEn;
  final String specialtyEn;
  final List<String> qualificationsEn;
  final String experienceBadgeEn;
  final String scheduleDayEn;
  final String scheduleTimeEn;
  final String addressEn;

  final String? imageUrl;
  final String? diseaseImageUrl;

  const DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.qualifications,
    required this.experienceBadge,
    required this.scheduleDay,
    required this.scheduleTime,
    required this.address,
    required this.nameEn,
    required this.specialtyEn,
    required this.qualificationsEn,
    required this.experienceBadgeEn,
    required this.scheduleDayEn,
    required this.scheduleTimeEn,
    required this.addressEn,
    this.imageUrl,
    this.diseaseImageUrl,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    final name = (json['name'] ?? '').toString();
    final specialty = (json['specialty'] ?? '').toString();
    final qualifications = (json['qualifications'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList();
    final experienceBadge = (json['experienceBadge'] ?? '').toString();
    final scheduleDay = (json['scheduleDay'] ?? '').toString();
    final scheduleTime = (json['scheduleTime'] ?? '').toString();
    final address = (json['address'] ?? '').toString();

    return DoctorModel(
      id: (json['id'] ?? '').toString(),
      name: name,
      specialty: specialty,
      qualifications: qualifications,
      experienceBadge: experienceBadge,
      scheduleDay: scheduleDay,
      scheduleTime: scheduleTime,
      address: address,
      nameEn: (json['nameEn'] ?? name).toString(),
      specialtyEn: (json['specialtyEn'] ?? specialty).toString(),
      qualificationsEn:
          (json['qualificationsEn'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          qualifications,
      experienceBadgeEn: (json['experienceBadgeEn'] ?? experienceBadge).toString(),
      scheduleDayEn: (json['scheduleDayEn'] ?? scheduleDay).toString(),
      scheduleTimeEn: (json['scheduleTimeEn'] ?? scheduleTime).toString(),
      addressEn: (json['addressEn'] ?? address).toString(),
      imageUrl: _resolveMediaUrl(json['imageUrl']),
      diseaseImageUrl: _resolveMediaUrl(json['diseaseImageUrl']),
    );
  }

  static String? _resolveMediaUrl(dynamic raw) {
    final value = raw?.toString().trim();
    if (value == null || value.isEmpty) return null;
    if (value.startsWith('http://') || value.startsWith('https://')) {
      return value;
    }
    final envUrl = (dotenv.env['BASE_URL'] ?? '').trim().replaceAll(
      RegExp(r'/+$'),
      '',
    );
    final baseUrl = envUrl.isNotEmpty
        ? envUrl
        : 'https://manjuadminbackend.manjumedicalstores.com';
    final path = value.startsWith('/') ? value : '/$value';
    return '$baseUrl$path';
  }
}
