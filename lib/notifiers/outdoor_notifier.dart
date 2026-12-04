import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/clinic_service_model.dart';
import '../models/doctor_model.dart';

/// Immutable state for the Outdoor display screen.
class OutdoorState {
  final List<DoctorModel> doctors;
  final int currentDoctorIndex;
  final int currentLabTestIndex;
  final List<ClinicCategoryModel> categories;
  final List<LabTestModel> labTests;
  final List<BookingStepModel> bookingSteps;
  final int currentStepIndex;
  final String clinicPhone;
  final String clinicWebsite;
  final bool isAutoRotating;
  final bool isBengali;
  final bool isLabTestBengali;
  final DateTime lastSyncedAt;

  const OutdoorState({
    required this.doctors,
    required this.currentDoctorIndex,
    required this.currentLabTestIndex,
    required this.categories,
    required this.labTests,
    required this.bookingSteps,
    required this.currentStepIndex,
    required this.clinicPhone,
    required this.clinicWebsite,
    required this.isAutoRotating,
    required this.isBengali,
    required this.isLabTestBengali,
    required this.lastSyncedAt,
  });

  DoctorModel get currentDoctor => doctors[currentDoctorIndex];
  LabTestModel get currentLabTest => labTests[currentLabTestIndex];
  BookingStepModel get currentStep => bookingSteps[currentStepIndex];

  OutdoorState copyWith({
    List<DoctorModel>? doctors,
    List<ClinicCategoryModel>? categories,
    List<LabTestModel>? labTests,
    int? currentDoctorIndex,
    int? currentLabTestIndex,
    int? currentStepIndex,
    bool? isAutoRotating,
    bool? isBengali,
    bool? isLabTestBengali,
    DateTime? lastSyncedAt,
  }) {
    return OutdoorState(
      doctors: doctors ?? this.doctors,
      currentDoctorIndex: currentDoctorIndex ?? this.currentDoctorIndex,
      currentLabTestIndex: currentLabTestIndex ?? this.currentLabTestIndex,
      categories: categories ?? this.categories,
      labTests: labTests ?? this.labTests,
      bookingSteps: bookingSteps,
      currentStepIndex: currentStepIndex ?? this.currentStepIndex,
      clinicPhone: clinicPhone,
      clinicWebsite: clinicWebsite,
      isAutoRotating: isAutoRotating ?? this.isAutoRotating,
      isBengali: isBengali ?? this.isBengali,
      isLabTestBengali: isLabTestBengali ?? this.isLabTestBengali,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }
}

/// Business logic notifier for the Outdoor screen.
class OutdoorNotifier extends Notifier<OutdoorState> {
  @override
  OutdoorState build() {
    return OutdoorState(
      clinicPhone: '+919433127260',
      clinicWebsite: 'manjumedicalstores.com',
      currentDoctorIndex: 0,
      currentLabTestIndex: 0,
      currentStepIndex: 1, // Step-2 highlighted by default as in reference
      isAutoRotating: true,
      isBengali: false,
      isLabTestBengali: false,
      lastSyncedAt: DateTime.now(),
      doctors: [
        DoctorModel(
          id: 'doc-1',
          name: 'ডাঃ অদিতি কানুনগো',
          specialty: 'স্ত্রী রোগ বিশেষজ্ঞ ও কৃত্রিম প্রজনন বিশেষজ্ঞ',
          qualifications: [
            'এম.এস. (প্রসূতি ও স্ত্রী রোগ)',
            'আইভিএফ বিশেষজ্ঞতা',
          ],
          experienceBadge: '২০+ বছরের অভিজ্ঞ',
          scheduleDay: 'শনিবার',
          scheduleTime: 'বিকেল ৪টে থেকে',
          address: 'রতনপুর, সিঙ্গুর, হুগলি, পশ্চিমবঙ্গ - ৭১২৪০৯',
          nameEn: 'Dr. Aditi Kanungo',
          specialtyEn: 'Gynecologist & Infertility Specialist',
          qualificationsEn: [
            'M.S. (Obstetrics & Gynecology)',
            'IVF & Fertility Specialist',
          ],
          experienceBadgeEn: '20+ Years Experience',
          scheduleDayEn: 'Saturday',
          scheduleTimeEn: 'From 4:00 PM onward',
          addressEn: 'Ratanpur, Singur, Hooghly, West Bengal - 712409',
        ),
        DoctorModel(
          id: 'doc-2',
          name: 'ডাঃ সুমন চট্টোপাধ্যায়',
          specialty: 'জেনারেল মেডিসিন ও হৃদরোগ বিশেষজ্ঞ',
          qualifications: [
            'এম.বি.বি.এস, এম.ডি. (মেডিসিন)',
            'ডি.এম. (কার্ডিওলজি)',
          ],
          experienceBadge: '১৫+ বছরের অভিজ্ঞ',
          scheduleDay: 'সোম ও বুধ',
          scheduleTime: 'সকাল ১০টা থেকে',
          address: 'রতনপুর, সিঙ্গুর, হুগলি, পশ্চিমবঙ্গ - ৭১২৪০৯',
          nameEn: 'Dr. Suman Chatterjee',
          specialtyEn: 'General Medicine & Heart Specialist',
          qualificationsEn: [
            'MBBS, MD (General Medicine)',
            'DM (Cardiology)',
          ],
          experienceBadgeEn: '15+ Years Experience',
          scheduleDayEn: 'Mon & Wed',
          scheduleTimeEn: 'From 10:00 AM onward',
          addressEn: 'Ratanpur, Singur, Hooghly, West Bengal - 712409',
        ),
        DoctorModel(
          id: 'doc-3',
          name: 'ডাঃ অনন্যা সেনগুপ্ত',
          specialty: 'শিশু ও নবজাতক রোগ বিশেষজ্ঞ',
          qualifications: [
            'এম.বি.বি.এস, এম.ডি. (পেডিয়াট্রিক্স)',
            'ফেলোশিপ ইন নিওনেটোলজি',
          ],
          experienceBadge: '১২+ বছরের অভিজ্ঞ',
          scheduleDay: 'রবিবার',
          scheduleTime: 'সকাল ১১টা থেকে',
          address: 'রতনপুর, সিঙ্গুর, হুগলি, পশ্চিমবঙ্গ - ৭১২৪০৯',
          nameEn: 'Dr. Ananya Sengupta',
          specialtyEn: 'Pediatrician & Neonatology Specialist',
          qualificationsEn: [
            'MBBS, MD (Pediatrics)',
            'Fellowship in Neonatology',
          ],
          experienceBadgeEn: '12+ Years Experience',
          scheduleDayEn: 'Sunday',
          scheduleTimeEn: 'From 11:00 AM onward',
          addressEn: 'Ratanpur, Singur, Hooghly, West Bengal - 712409',
        ),
      ],
      categories: [
        ClinicCategoryModel(id: '1', title: 'EMERGENCY CARE', icon: Icons.local_hospital_rounded),
        ClinicCategoryModel(id: '2', title: 'GENERAL MEDICINE', icon: Icons.medical_services_rounded),
        ClinicCategoryModel(id: '3', title: 'PEDIATRICS', icon: Icons.child_care_rounded),
        ClinicCategoryModel(id: '4', title: 'CARDIOLOGY', icon: Icons.favorite_rounded),
        ClinicCategoryModel(id: '5', title: 'ORTHOPEDICS', icon: Icons.accessibility_new_rounded),
        ClinicCategoryModel(id: '6', title: 'DERMATOLOGY', icon: Icons.face_retouching_natural_rounded),
        ClinicCategoryModel(id: '7', title: 'DIAGNOSTIC LAB', icon: Icons.biotech_rounded),
        ClinicCategoryModel(id: '8', title: 'PHARMACY', icon: Icons.local_pharmacy_rounded),
      ],
      labTests: [
        LabTestModel(
          id: '1',
          name: 'লিপিড প্রোফাইল (Lipid Profile)',
          nameEn: 'Lipid Profile',
          description: 'কোলেস্টেরল এবং ট্রাইগ্লিসারাইডের মাত্রা পরীক্ষা করে হৃদরোগের ঝুঁকি নির্ণয় করে।',
          descriptionEn: 'Measures cholesterol and triglyceride levels to assess heart health.',
          icon: Icons.water_drop_rounded,
        ),
        LabTestModel(
          id: '2',
          name: 'লিভার ফাংশন টেস্ট (LFT)',
          nameEn: 'Liver Function Test (LFT)',
          description: 'লিভারের এনজাইম এবং বিলিরুবিন পরীক্ষা করে লিভারের সুস্থতা যাচাই করে।',
          descriptionEn: 'Checks liver enzymes, proteins, and bilirubin to evaluate liver health.',
          icon: Icons.science_rounded,
        ),
        LabTestModel(
          id: '3',
          name: 'কিডনি ফাংশন টেস্ট (KFT)',
          nameEn: 'Kidney Function Test (KFT)',
          description: 'ক্রিয়েটিনিন ও ইউরিয়ার মাত্রা পরীক্ষা করে কিডনির কার্যকারিতা নির্ণয় করে।',
          descriptionEn: 'Evaluates creatinine and urea levels to monitor kidney performance.',
          icon: Icons.health_and_safety_rounded,
        ),
        LabTestModel(
          id: '4',
          name: 'থাইরয়েড প্রোফাইল (T3, T4, TSH)',
          nameEn: 'Thyroid Profile (T3, T4, TSH)',
          description: 'থাইরয়েড হরমোনের ভারসাম্য পরীক্ষা করে মেটাবলিজম ও হরমোনজনিত সমস্যা শনাক্ত করে।',
          descriptionEn: 'Checks thyroid hormone balance to detect hypothyroidism or hyperthyroidism.',
          icon: Icons.monitor_heart_rounded,
        ),
        LabTestModel(
          id: '5',
          name: 'ব্লাড সুগার (Fasting & PP)',
          nameEn: 'Blood Sugar (Fasting & PP)',
          description: 'খালি পেটে এবং খাবারের পর রক্তে শর্করার মাত্রা নির্ণয় করে ডায়াবেটিস পরীক্ষা করে।',
          descriptionEn: 'Measures fasting and post-meal blood glucose levels for diabetes screening.',
          icon: Icons.bloodtype_rounded,
        ),
        LabTestModel(
          id: '6',
          name: 'HbA1c (গ্লাইকেটেড হিমোগ্লোবিন)',
          nameEn: 'HbA1c (Glycated Hemoglobin)',
          description: 'গত ৩ মাসের গড় রক্তে শর্করার মাত্রা পরিমাপ করে দীর্ঘমেয়াদী ডায়াবেটিস নিয়ন্ত্রণ দেখায়।',
          descriptionEn: 'Shows average blood sugar levels over the past 3 months.',
          icon: Icons.analytics_rounded,
        ),
      ],
      bookingSteps: [
        BookingStepModel(
          stepNumber: 1,
          title: 'Step- 1',
          description: 'অ্যাপটি ওপেন করে আপনার মোবাইল নম্বর দিয়ে লগইন করুন।',
        ),
        BookingStepModel(
          stepNumber: 2,
          title: 'Step- 2',
          description: 'সার্চ বারে আপনার ডাক্তারের নাম লিখে খুঁজুন, তারপর "Book Appointment" বাটনে ট্যাপ করুন।',
        ),
        BookingStepModel(
          stepNumber: 3,
          title: 'Step- 3',
          description: 'পছন্দের তারিখ ও সময় বেছে নিয়ে আপনার অ্যাপয়েন্টমেন্ট কনফার্ম করুন।',
        ),
      ],
    );
  }

  void nextDoctor() {
    if (!state.isBengali) {
      // Show the same doctor in Bengali next.
      state = state.copyWith(isBengali: true);
    } else {
      // Move to the next doctor in English.
      final nextIndex = (state.currentDoctorIndex + 1) % state.doctors.length;
      state = state.copyWith(currentDoctorIndex: nextIndex, isBengali: false);
    }
  }

  void selectDoctor(int index) {
    if (index >= 0 && index < state.doctors.length) {
      state = state.copyWith(currentDoctorIndex: index, isBengali: false);
    }
  }

  void nextLabTest() {
    if (!state.isLabTestBengali) {
      // Show the same lab test in Bengali next.
      state = state.copyWith(isLabTestBengali: true);
    } else {
      // Move to the next lab test in English.
      final nextIndex = (state.currentLabTestIndex + 1) % state.labTests.length;
      state = state.copyWith(
        currentLabTestIndex: nextIndex,
        isLabTestBengali: false,
      );
    }
  }

  void selectLabTest(int index) {
    if (index >= 0 && index < state.labTests.length) {
      state = state.copyWith(
        currentLabTestIndex: index,
        isLabTestBengali: false,
      );
    }
  }

  void nextStep() {
    final nextIndex = (state.currentStepIndex + 1) % state.bookingSteps.length;
    state = state.copyWith(currentStepIndex: nextIndex);
  }

  void toggleAutoRotate() {
    state = state.copyWith(isAutoRotating: !state.isAutoRotating);
  }

  /// Silently refreshes doctors, categories, and lab tests from 3 separate APIs every 5 minutes.
  static const String _baseUrl = 'https://api.manjumedicalstores.com/api/outdoor';

  Future<void> refreshDoctorsFromBackend() async {
    try {
      final responses = await Future.wait([
        http.get(Uri.parse('$_baseUrl/doctors')).timeout(const Duration(seconds: 10)),
        http.get(Uri.parse('$_baseUrl/categories')).timeout(const Duration(seconds: 10)),
        http.get(Uri.parse('$_baseUrl/lab-tests')).timeout(const Duration(seconds: 10)),
      ]);

      List<DoctorModel>? fetchedDoctors;
      List<ClinicCategoryModel>? fetchedCategories;
      List<LabTestModel>? fetchedLabTests;

      if (responses[0].statusCode == 200) {
        final raw = jsonDecode(responses[0].body) as List<dynamic>;
        if (raw.isNotEmpty) {
          fetchedDoctors = raw
              .map((e) => DoctorModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }

      if (responses[1].statusCode == 200) {
        final raw = jsonDecode(responses[1].body) as List<dynamic>;
        if (raw.isNotEmpty) {
          fetchedCategories = raw
              .map((e) => ClinicCategoryModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }

      if (responses[2].statusCode == 200) {
        final raw = jsonDecode(responses[2].body) as List<dynamic>;
        if (raw.isNotEmpty) {
          fetchedLabTests = raw
              .map((e) => LabTestModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }

      final safeDoctorIndex = fetchedDoctors != null
          ? state.currentDoctorIndex % fetchedDoctors.length
          : state.currentDoctorIndex;
      final safeLabIndex = fetchedLabTests != null
          ? state.currentLabTestIndex % fetchedLabTests.length
          : state.currentLabTestIndex;

      state = state.copyWith(
        doctors: fetchedDoctors,
        categories: fetchedCategories,
        labTests: fetchedLabTests,
        currentDoctorIndex: safeDoctorIndex,
        currentLabTestIndex: safeLabIndex,
        lastSyncedAt: DateTime.now(),
      );
    } catch (_) {
      // Keep existing data on screen if network fails so TV display never breaks.
    }
  }
}
