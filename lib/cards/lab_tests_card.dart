import 'dart:async';
import 'package:flutter/material.dart';
import '../core/theme/colors.dart';
import '../models/clinic_service_model.dart';

/// Right-side card displaying the list of diagnostic lab tests
/// with infinite vertical auto-scrolling in English and Bengali.
class LabTestsCard extends StatefulWidget {
  final List<LabTestModel> labTests;
  final LabTestModel? labTest;
  final bool isBengali;
  final int totalLabTests;
  final int currentIndex;
  final ValueChanged<int> onSelectLabTest;
  final String website;
  final VoidCallback? onVisitTap;

  const LabTestsCard({
    super.key,
    required this.labTests,
    required this.labTest,
    required this.isBengali,
    required this.totalLabTests,
    required this.currentIndex,
    required this.onSelectLabTest,
    required this.website,
    this.onVisitTap,
  });

  @override
  State<LabTestsCard> createState() => _LabTestsCardState();
}

class _LabTestsCardState extends State<LabTestsCard> {
  final ScrollController _scrollController = ScrollController();
  Timer? _scrollTimer;

  static const List<String> _labTestsEn = [
    'Complete Blood Tests',
    'Urinalysis Tests',
    'Diabetes & Sugar tests',
    'Thyroid Tests',
    'Hormone Tests',
    'Kidney Function Tests',
    'Liver Function Tests',
    'Cardiac Tests',
    'Infection Profile',
    'Pregnancy & Fertility',
    'Vitamin & Minerals',
    'Allergy Tests',
    'Cancer or Tumor Markers',
    'Microbiology & Culture',
    'Pathology or Cytology',
    'Radiology & Digital X-ray',
    'Profiles & Packages',
  ];

  static const List<String> _labTestsBn = [
    'সম্পূর্ণ রক্ত পরীক্ষা',
    'মূত্র পরীক্ষা',
    'ডায়াবেটিস ও সুগার পরীক্ষা',
    'থাইরয়েড পরীক্ষা',
    'হরমোন পরীক্ষা',
    'কিডনি ফাংশান পরীক্ষা',
    'লিভার ফাংশান পরীক্ষা',
    'হার্ট / কার্ডিয়াক পরীক্ষা',
    'সংক্রমণ / ইনফেকশান পরীক্ষা',
    'গর্ভধারণ ও প্রজনন পরীক্ষা',
    'ভিটামিন ও পুষ্টি পরীক্ষা',
    'অ্যালার্জি পরীক্ষা',
    'ক্যান্সার বা টিউমার মার্কার',
    'মাইক্রোবায়োলজি ও কালচার',
    'প্যাথলজি বা সাইটোলজি',
    'রেডিওলজি ও ডিজিটাল এক্স-রে',
    'প্রোফাইল ও প্যাকেজ',
  ];

  @override
  void initState() {
    super.initState();
    _scrollTimer = Timer.periodic(const Duration(milliseconds: 30), (_) {
      if (!_scrollController.hasClients) return;
      final nextOffset = _scrollController.offset + 0.6;
      if (nextOffset >= _scrollController.position.maxScrollExtent - 100) {
        _scrollController.jumpTo(0);
      } else {
        _scrollController.jumpTo(nextOffset);
      }
    });
  }

  @override
  void dispose() {
    _scrollTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final backendItems = widget.labTests
        .map((t) => (widget.isBengali ? t.name : t.nameEn).trim())
        .where((name) => name.isNotEmpty)
        .toList();
    final items = backendItems.isNotEmpty
        ? backendItems
        : (widget.isBengali ? _labTestsBn : _labTestsEn);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final scale = (screenWidth / 960).clamp(0.85, 2.2);

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFDF2F7),
            Color(0xFFF7E6EE),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: AppColors.primaryGreen.withValues(alpha: 0.15),
          width: 1.5,
        ),
      ),
      padding: EdgeInsets.all(12 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              vertical: 8 * scale,
              horizontal: 12 * scale,
            ),
            decoration: BoxDecoration(
              color: AppColors.accentMagenta,
              borderRadius: BorderRadius.circular(10),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.isBengali ? 'আমাদের ল্যাব টেস্টস' : 'OUR LAB TESTS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18 * scale,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          SizedBox(height: 8 * scale),
          Text(
            widget.isBengali
                ? 'এটি একটি ক্লিনিক্যাল ডায়াগনস্টিক সেন্টার, যেখানে বিভিন্ন ধরনের মেডিক্যাল ল্যাব টেস্ট ও প্রাথমিক ডায়াগনস্টিক পরিষেবা প্রদান করা হয়।\nযার মধ্যে রয়েছে:'
                : 'This is a clinical diagnostic centre offering a wide range of medical lab tests and basic diagnostics, including:',
            style: TextStyle(
              fontSize: 11 * scale,
              color: AppColors.textSecondary,
              height: 1.3,
            ),
          ),
          SizedBox(height: 8 * scale),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                final label = items[index % items.length];
                return Padding(
                  padding: EdgeInsets.only(bottom: 6 * scale),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 2 * scale),
                        child: Icon(
                          Icons.check_rounded,
                          color: AppColors.primaryGreen,
                          size: 17 * scale,
                        ),
                      ),
                      SizedBox(width: 8 * scale),
                      Expanded(
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 13 * scale,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                            height: 1.25,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
