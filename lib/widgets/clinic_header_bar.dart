import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/colors.dart';

/// Top clinic branding header bar with live status, clinic title, and phone pill.
class ClinicHeaderBar extends StatefulWidget {
  final String phone;
  final VoidCallback? onPhoneTap;

  const ClinicHeaderBar({
    super.key,
    required this.phone,
    this.onPhoneTap,
  });

  @override
  State<ClinicHeaderBar> createState() => _ClinicHeaderBarState();
}

class _ClinicHeaderBarState extends State<ClinicHeaderBar> {
  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 820;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 14 : 24,
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFF1F8E9),
            Colors.white,
            Color(0xFFF1F8E9),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        border: Border(
          bottom: BorderSide(color: AppColors.borderLight, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!isCompact) _buildPoweredByBadge(),
          const Spacer(),
          _buildClinicTitle(isCompact),
          const Spacer(),
          _buildRightActions(isCompact),
        ],
      ),
    );
  }

  Widget _buildPoweredByBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.darkCharcoal,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white30, width: 1.5),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/naiyo24_logo.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'POWERED BY',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              Text(
                'Naiyo24 Pvt. Ltd.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClinicLogo(bool isCompact) {
    final size = isCompact ? 42.0 : 56.0;
    return Image.asset(
      'assets/images/manju_logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }

  Widget _buildClinicTitle(bool isCompact) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildClinicLogo(isCompact),
        SizedBox(width: isCompact ? 10 : 14),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Manju Medical Stores & Digital Clinic',
              textAlign: TextAlign.center,
              style: GoogleFonts.robotoSlab(
                fontSize: isCompact ? 15 : 22,
                fontWeight: FontWeight.w800,
                color: AppColors.clinicEmerald,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryGreenDark,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Digital Clinic • Your Health, Our Priority',
                  style: TextStyle(
                    fontSize: isCompact ? 10 : 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        if (!isCompact) ...[
          const SizedBox(width: 14),
          _buildClinicLogo(isCompact),
        ],
      ],
    );
  }

  Widget _buildRightActions(bool isCompact) {
    return Material(
      color: AppColors.clinicEmerald,
      borderRadius: BorderRadius.circular(28),
      elevation: 2,
      child: InkWell(
        onTap: widget.onPhoneTap,
        borderRadius: BorderRadius.circular(28),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 10 : 16,
            vertical: 9,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.call_rounded,
                color: Colors.white,
                size: 16,
              ),
              if (!isCompact) ...[
                const SizedBox(width: 8),
                Text(
                  widget.phone,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
