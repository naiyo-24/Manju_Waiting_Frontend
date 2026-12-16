import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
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

  DoctorModel? get currentDoctor =>
      doctors.isEmpty ? null : doctors[currentDoctorIndex % doctors.length];

  LabTestModel? get currentLabTest =>
      labTests.isEmpty ? null : labTests[currentLabTestIndex % labTests.length];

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
  static String get _rootUrl {
    final envUrl = (dotenv.env['BASE_URL'] ?? '').trim().replaceAll(
      RegExp(r'/+$'),
      '',
    );
    return envUrl.isNotEmpty
        ? envUrl
        : 'https://manjuadminbackend.manjumedicalstores.com';
  }

  static String get _baseUrl => '$_rootUrl/api/indoor';

  @override
  OutdoorState build() {
    return OutdoorState(
      clinicPhone: '+919433127260',
      clinicWebsite: 'manjumedicalstores.com',
      currentDoctorIndex: 0,
      currentLabTestIndex: 0,
      currentStepIndex: 1,
      isAutoRotating: true,
      isBengali: false,
      isLabTestBengali: false,
      lastSyncedAt: DateTime.now(),
      doctors: const [],
      categories: const [],
      labTests: const [],
      bookingSteps: const [
        BookingStepModel(
          stepNumber: 1,
          title: 'Visit Website',
          description: 'Open manjumedicalstores.com on your phone or browser',
        ),
        BookingStepModel(
          stepNumber: 2,
          title: 'Choose Doctor & Slot',
          description: 'Select your specialist doctor and preferred time slot',
        ),
        BookingStepModel(
          stepNumber: 3,
          title: 'Confirm & Visit',
          description: 'Receive instant booking confirmation & visit clinic',
        ),
      ],
    );
  }

  void nextDoctor() {
    if (state.doctors.isEmpty) return;
    if (!state.isBengali) {
      state = state.copyWith(isBengali: true);
    } else {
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
    if (state.labTests.isEmpty) return;
    if (!state.isLabTestBengali) {
      state = state.copyWith(isLabTestBengali: true);
    } else {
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

  Future<String?> _fetchAdminToken() async {
    try {
      final email = (dotenv.env['ADMIN_EMAIL'] ?? '').trim();
      final password = (dotenv.env['ADMIN_PASSWORD'] ?? '').trim();
      if (email.isEmpty || password.isEmpty) return null;

      final response = await http
          .post(
            Uri.parse('$_rootUrl/api/auth/admin-login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email': email, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return (data['access_token'] ?? data['token'])?.toString();
      }
    } catch (e) {
      // Proceed without token if admin-login fails.
      // ignore: avoid_print
      print('_fetchAdminToken error: $e');
    }
    return null;
  }

  /// Fetches doctors, categories, and lab tests from the backend API.
  Future<void> refreshDoctorsFromBackend() async {
    try {
      final token = await _fetchAdminToken();
      final headers = <String, String>{
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      final responses = await Future.wait([
        http
            .get(Uri.parse('$_baseUrl/doctors'), headers: headers)
            .timeout(const Duration(seconds: 10)),
        http
            .get(Uri.parse('$_baseUrl/categories'), headers: headers)
            .timeout(const Duration(seconds: 10)),
        http
            .get(Uri.parse('$_baseUrl/lab-tests'), headers: headers)
            .timeout(const Duration(seconds: 10)),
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

      final safeDoctorIndex = fetchedDoctors != null && fetchedDoctors.isNotEmpty
          ? state.currentDoctorIndex % fetchedDoctors.length
          : 0;
      final safeLabIndex = fetchedLabTests != null && fetchedLabTests.isNotEmpty
          ? state.currentLabTestIndex % fetchedLabTests.length
          : 0;

      state = state.copyWith(
        doctors: fetchedDoctors,
        categories: fetchedCategories,
        labTests: fetchedLabTests,
        currentDoctorIndex: safeDoctorIndex,
        currentLabTestIndex: safeLabIndex,
        lastSyncedAt: DateTime.now(),
      );
    } catch (e, st) {
      // Keep existing data on screen if network fails so TV display never breaks.
      // ignore: avoid_print
      print('refreshDoctorsFromBackend error: $e\n$st');
    }
  }
}
