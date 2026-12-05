import 'dart:async';
import 'package:flutter/material.dart';
import '../core/theme/colors.dart';
import '../models/clinic_service_model.dart';

/// Left-side card displaying the list of clinic departments
/// with infinite vertical auto-scrolling in English and Bengali.
class DepartmentsCard extends StatefulWidget {
  final List<ClinicCategoryModel> categories;
  final bool isBengali;

  const DepartmentsCard({
    super.key,
    required this.categories,
    this.isBengali = false,
  });

  @override
  State<DepartmentsCard> createState() => _DepartmentsCardState();
}

class _DepartmentsCardState extends State<DepartmentsCard> {
  final ScrollController _scrollController = ScrollController();
  Timer? _scrollTimer;

  static const List<String> _departmentsEn = [
    'Neurology',
    'Orthopedic',
    'Cardiology',
    'Dermatology',
    'Child Specialist',
    'Hematology',
    'Urology',
    'Gastroenterology',
    'Orthohinolaryngology',
    'Pulmonology',
    'Nephrology',
    'Rheumatology',
    'Gynecology',
    'Endocrinology',
    'General Physician',
    'General Medicine',
    'Dietetics & Nutrition',
  ];

  static const List<String> _departmentsBn = [
    'স্নায়ুরোগ বিভাগ',
    'হাড় ও সন্ধি বিভাগ',
    'হৃদরোগ বিভাগ',
    'চর্মরোগ বিভাগ',
    'শিশু বিভাগ',
    'রক্তরোগ বিভাগ',
    'মূত্র বিভাগ',
    'পাচনতন্ত্র বিভাগ',
    'ইএনটি / কান-নাক-গলা বিভাগ',
    'শ্বাসতন্ত্র বিভাগ',
    'কিডনি বিভাগ',
    'জয়েন্ট ও অস্থি রোগ বিভাগ',
    'স্ত্রীরোগ বিভাগ',
    'হরমোন/ডায়াবেটিস বিভাগ',
    'জেনারেল ফিজিশিয়ান',
    'জেনারেল মেডিসিন',
    'পুষ্টি বিভাগ',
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
    final backendItems = widget.categories
        .map((c) => (widget.isBengali ? c.title : c.titleEn).trim())
        .where((title) => title.isNotEmpty)
        .toList();
    final items = backendItems.isNotEmpty
        ? backendItems
        : (widget.isBengali ? _departmentsBn : _departmentsEn);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final scale = (screenWidth / 960).clamp(0.85, 2.2);

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF2FAF3),
            Color(0xFFE6F4E8),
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
                widget.isBengali ? 'ডাক্তারদের বিভাগ' : 'DEPARTMENTS',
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
                ? 'এটি একটি আধুনিক ক্লিনিক্যাল ডায়াগনস্টিক সেন্টার, যেখানে বিভিন্ন ধরনের ল্যাবরেটরি পরীক্ষা ও প্রাথমিক ডায়াগনস্টিক পরিষেবা প্রদান করা হয়।\nএর মধ্যে রয়েছে:'
                : 'A modern clinical diagnostic centre equipped to offer a broad spectrum of laboratory tests and fundamental diagnostic solutions.\nIncluding:',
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
