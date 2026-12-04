import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/colors.dart';

/// Premium bottom highlights strip placed just above the scrolling lab tests ticker.
class ClinicHighlightsBar extends StatefulWidget {
  const ClinicHighlightsBar({super.key});

  @override
  State<ClinicHighlightsBar> createState() => _ClinicHighlightsBarState();
}

class _ClinicHighlightsBarState extends State<ClinicHighlightsBar> {
  static const _items = [
    (Icons.verified_user_rounded, 'Trusted', 'Healthcare'),
    (Icons.support_agent_rounded, '24/7', 'Support'),
    (Icons.biotech_rounded, 'Advanced', 'Diagnostics'),
    (Icons.local_pharmacy_rounded, 'Complete', 'Pharmacy'),
    (Icons.favorite_rounded, 'Better Health', 'Brighter Tomorrow'),
  ];

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 900;

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.white, Color(0xFFF4FAF6)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120F172A),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: isCompact
                ? SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        for (int i = 0; i < _items.length; i++) ...[
                          _buildHighlightItem(_items[i]),
                          if (i < _items.length - 1) _buildDivider(12),
                        ],
                      ],
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        for (int i = 0; i < _items.length; i++) ...[
                          _buildHighlightItem(_items[i]),
                          if (i < _items.length - 1) _buildDivider(6),
                        ],
                      ],
                    ),
                  ),
          ),
          if (!isCompact) _buildPriorityBanner(),
        ],
      ),
    );
  }

  Widget _buildDivider(double horizontalMargin) {
    return Container(
      width: 1,
      height: 28,
      margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
      color: AppColors.borderLight,
    );
  }

  Widget _buildHighlightItem((IconData, String, String) item) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.clinicEmerald, AppColors.primaryGreenDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryGreenDark.withValues(alpha: 0.25),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(item.$1, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              item.$2,
              style: GoogleFonts.robotoSlab(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: AppColors.clinicEmerald,
                height: 1.15,
              ),
            ),
            Text(
              item.$3,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
                height: 1.15,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPriorityBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.clinicEmerald, AppColors.clinicTeal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.health_and_safety_rounded,
            color: AppColors.primaryGreenLight,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'Your Health is Our Priority',
            style: GoogleFonts.robotoSlab(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
