import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../cards/departments_card.dart';
import '../../cards/doctor_showcase_card.dart';
import '../../cards/lab_tests_card.dart';
import '../../core/theme/colors.dart';
import '../../providers/outdoor_provider.dart';
import '../../widgets/clinic_header_bar.dart';
import '../../widgets/clinic_highlights_bar.dart';
import '../../widgets/clinic_intro_loader.dart';
import '../../widgets/marquee_ticker_bar.dart';

/// Main Outdoor digital signage screen for Manju Medical Stores & Digital Clinic.
class OutdoorScreen extends ConsumerStatefulWidget {
  const OutdoorScreen({super.key});

  @override
  ConsumerState<OutdoorScreen> createState() => _OutdoorScreenState();
}

class _OutdoorScreenState extends ConsumerState<OutdoorScreen> {
  Timer? _rotationTimer;
  Timer? _backendSyncTimer;
  Timer? _introTimer;
  Timer? _sidePanelLanguageTimer;
  bool _showIntro = true;
  bool _isSidePanelBengali = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref.read(outdoorProvider.notifier).refreshDoctorsFromBackend();
    });

    _introTimer = Timer(const Duration(seconds: 6), () {
      if (!mounted) return;
      setState(() => _showIntro = false);
    });

    _rotationTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (!mounted) return;
      final state = ref.read(outdoorProvider);
      if (state.isAutoRotating) {
        final notifier = ref.read(outdoorProvider.notifier);
        final completedFullCycle = state.doctors.isNotEmpty &&
            state.isBengali &&
            state.currentDoctorIndex == state.doctors.length - 1;
        notifier.nextDoctor();
        notifier.nextLabTest();
        if (completedFullCycle) {
          notifier.refreshDoctorsFromBackend();
          _introTimer?.cancel();
          setState(() => _showIntro = true);
          _introTimer = Timer(const Duration(seconds: 6), () {
            if (!mounted) return;
            setState(() => _showIntro = false);
          });
        }
      }
    });

    // Silently refresh doctor data from backend every 5 minutes without interrupting TV visuals.
    _backendSyncTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      if (!mounted) return;
      ref.read(outdoorProvider.notifier).refreshDoctorsFromBackend();
    });

    // Alternate side panels between English (1 min) and Bengali (1 min).
    _sidePanelLanguageTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (!mounted) return;
      setState(() => _isSidePanelBengali = !_isSidePanelBengali);
    });
  }

  @override
  void dispose() {
    _introTimer?.cancel();
    _rotationTimer?.cancel();
    _backendSyncTimer?.cancel();
    _sidePanelLanguageTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(outdoorProvider);
    final notifier = ref.read(outdoorProvider.notifier);

    final categoryItems = state.categories
        .map(
          (c) => TickerItem(
            label: _isSidePanelBengali ? c.title : c.titleEn,
            icon: c.icon,
          ),
        )
        .toList();

    final labTestItems = state.labTests.isNotEmpty
        ? state.labTests
            .map(
              (t) => TickerItem(
                label: _isSidePanelBengali ? t.name : t.nameEn,
                icon: t.icon,
              ),
            )
            .toList()
        : (_isSidePanelBengali
                ? const [
                    'সম্পূর্ণ রক্ত পরীক্ষা',
                    'মূত্র পরীক্ষা',
                    'ডায়াবেটিস ও সুগার পরীক্ষা',
                    'থাইরয়েড পরীক্ষা',
                    'হরমোন পরীক্ষা',
                    'কিডনি ফাংশান পরীক্ষা',
                    'লিভার ফাংশান পরীক্ষা',
                    'হার্ট / কার্ডিয়াক পরীক্ষা',
                  ]
                : const [
                    'Complete Blood Tests',
                    'Urinalysis Tests',
                    'Diabetes & Sugar tests',
                    'Thyroid Tests',
                    'Hormone Tests',
                    'Kidney Function Tests',
                    'Liver Function Tests',
                    'Cardiac Tests',
                  ])
            .map((label) => TickerItem(label: label, icon: Icons.biotech_rounded))
            .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFEAF5EC),
      body: SafeArea(
        child: Column(
          children: [
            ClinicHeaderBar(
              phone: state.clinicPhone,
              onPhoneTap: () {},
            ),
            MarqueeTickerBar(
              items: categoryItems,
              pillColor: AppColors.primaryGreen,
              backgroundColor: Colors.white,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 800),
                  switchInCurve: Curves.easeInOutCubic,
                  switchOutCurve: Curves.easeInOutCubic,
                  transitionBuilder: (child, animation) {
                    final scale = Tween<double>(begin: 0.97, end: 1.0)
                        .animate(animation);
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(scale: scale, child: child),
                    );
                  },
                  child: (_showIntro || state.currentDoctor == null)
                      ? const ClinicIntroLoader(key: ValueKey('intro'))
                      : KeyedSubtree(
                          key: const ValueKey('main'),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final doctor = state.currentDoctor;
                              if (doctor == null) {
                                return const ClinicIntroLoader(
                                  key: ValueKey('intro-fallback'),
                                );
                              }
                              if (constraints.maxWidth >= 900) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 2,
                            child: DepartmentsCard(
                              categories: state.categories,
                              isBengali: _isSidePanelBengali,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 5,
                            child: DoctorShowcaseCard(
                              doctor: doctor,
                              isBengali: state.isBengali,
                              totalDoctors: state.doctors.length,
                              currentIndex: state.currentDoctorIndex,
                              onSelectDoctor: notifier.selectDoctor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: LabTestsCard(
                              labTests: state.labTests,
                              labTest: state.currentLabTest,
                              isBengali: _isSidePanelBengali,
                              totalLabTests: state.labTests.length,
                              currentIndex: state.currentLabTestIndex,
                              onSelectLabTest: notifier.selectLabTest,
                              website: state.clinicWebsite,
                              onVisitTap: () {},
                            ),
                          ),
                        ],
                      );
                    }

                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 280,
                            child: DepartmentsCard(
                              categories: state.categories,
                              isBengali: _isSidePanelBengali,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 440,
                            child: DoctorShowcaseCard(
                              doctor: doctor,
                              isBengali: state.isBengali,
                              totalDoctors: state.doctors.length,
                              currentIndex: state.currentDoctorIndex,
                              onSelectDoctor: notifier.selectDoctor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 320,
                            child: LabTestsCard(
                              labTests: state.labTests,
                              labTest: state.currentLabTest,
                              isBengali: _isSidePanelBengali,
                              totalLabTests: state.labTests.length,
                              currentIndex: state.currentLabTestIndex,
                              onSelectLabTest: notifier.selectLabTest,
                              website: state.clinicWebsite,
                              onVisitTap: () {},
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            ),
            ),
            const ClinicHighlightsBar(),
            MarqueeTickerBar(
              items: labTestItems,
              pillColor: AppColors.accentMagenta,
              backgroundColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
