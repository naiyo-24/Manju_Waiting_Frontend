import 'package:flutter/material.dart';
import '../core/theme/colors.dart';
import '../models/clinic_service_model.dart';

/// Premium right-top card showing step-by-step appointment booking instructions.
class BookingGuideCard extends StatefulWidget {
  final BookingStepModel step;
  final VoidCallback onNextStep;

  const BookingGuideCard({
    super.key,
    required this.step,
    required this.onNextStep,
  });

  @override
  State<BookingGuideCard> createState() => _BookingGuideCardState();
}

class _BookingGuideCardState extends State<BookingGuideCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140F172A),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          _buildPhoneMockup(),
          const SizedBox(width: 18),
          Expanded(child: _buildInstructions()),
        ],
      ),
    );
  }

  Widget _buildPhoneMockup() {
    return Container(
      width: 116,
      decoration: BoxDecoration(
        color: AppColors.darkCharcoal,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFF334155), width: 3),
        boxShadow: const [
          BoxShadow(
            color: Color(0x260F172A),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(6),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(7),
        child: Column(
          children: [
            // Dynamic Island notch
            Container(
              width: 36,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.darkCharcoal,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const Spacer(),
            Container(
              height: 20,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.accentMagenta, width: 1),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 4),
                  Icon(Icons.search, size: 10, color: AppColors.accentMagenta),
                  SizedBox(width: 3),
                  Text(
                    'Search doctor',
                    style: TextStyle(fontSize: 7, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildMiniDoctorRow(isHighlighted: true),
            const SizedBox(height: 6),
            _buildMiniDoctorRow(isHighlighted: false),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniDoctorRow({required bool isHighlighted}) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isHighlighted ? AppColors.accentMagenta : AppColors.borderLight,
          width: isHighlighted ? 1.2 : 0.8,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 7,
                backgroundColor: AppColors.primaryGreenDark,
                child: Icon(Icons.person, size: 9, color: Colors.white),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Container(
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            height: 12,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.clinicEmerald, AppColors.primaryGreenDark],
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Book Appointment',
              style: TextStyle(
                color: Colors.white,
                fontSize: 5.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accentMagenta.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'BOOKING GUIDE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: AppColors.accentMagenta,
                  letterSpacing: 0.6,
                ),
              ),
            ),
            const Text(
              'কিভাবে বুক করবেন?',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const Spacer(),
        InkWell(
          onTap: widget.onNextStep,
          borderRadius: BorderRadius.circular(10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.step.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppColors.accentMagenta,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.accentMagenta.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 14,
                  color: AppColors.accentMagenta,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.step.description,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            height: 1.4,
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
