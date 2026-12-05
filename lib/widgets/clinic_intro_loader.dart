import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/colors.dart';

/// Full-detail clinic intro screen with staggered fade-in animations for every component.
class ClinicIntroLoader extends StatefulWidget {
  const ClinicIntroLoader({super.key});

  @override
  State<ClinicIntroLoader> createState() => _ClinicIntroLoaderState();
}

class _ClinicIntroLoaderState extends State<ClinicIntroLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _socialFade;
  late final Animation<double> _logoFade;
  static const String _clinicTitle = 'Manju Digital Clinic';
  late final Animation<int> _titleTypeCount;
  late final Animation<double> _taglineFade;
  late final Animation<double> _contactFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    _socialFade = _stagger(0.0, 0.35);
    _logoFade = _stagger(0.15, 0.55);
    _titleTypeCount = IntTween(begin: 0, end: _clinicTitle.length).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.28, 0.72, curve: Curves.linear),
      ),
    );
    _taglineFade = _stagger(0.40, 0.95);
    _contactFade = _stagger(0.65, 1.00);
    _controller.forward();
  }

  Animation<double> _stagger(double begin, double end) {
    return CurvedAnimation(
      parent: _controller,
      curve: Interval(begin, end, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage('assets/images/doctor_bg.jpg'),
          fit: BoxFit.cover,
        ),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120F172A),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = (constraints.maxWidth / 1100).clamp(0.75, 1.8);
          return SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.center,
              child: SizedBox(
                width: constraints.maxWidth,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      right: 0,
                      child: _animatedPart(_socialFade, _buildSocialHandles()),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                        const SizedBox(height: 8),
          ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1.0).animate(_logoFade),
            child: _animatedPart(
              _logoFade,
              Image.asset(
                'assets/images/manju_logo.png',
                height: 230 * scale,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: 14 * scale),
          AnimatedBuilder(
            animation: _titleTypeCount,
            builder: (context, _) {
              final typedText = _clinicTitle.substring(0, _titleTypeCount.value);
              return Text(
                typedText,
                textAlign: TextAlign.center,
                style: GoogleFonts.robotoSlab(
                  fontSize: 48 * scale,
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkCharcoal,
                  letterSpacing: 0.5,
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          ScaleTransition(
            scale: Tween<double>(begin: 0.75, end: 1.0).animate(_taglineFade),
            child: FadeTransition(
              opacity: _taglineFade,
              child: const Text(
                'YOUR HEALTH, OUR PRIORITY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 4.0,
                ),
              ),
            ),
          ),
          const Spacer(),
          _animatedPart(_contactFade, _buildContactRow()),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _animatedPart(Animation<double> animation, Widget child) {
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(animation);
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(position: slide, child: child),
    );
  }

  Widget _buildSocialHandles() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildInstagramIcon(),
            const SizedBox(width: 10),
            const Text(
              '@manju_medical.official',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        _buildSocialItem(
          Icons.facebook_rounded,
          const Color(0xFF1877F2),
          '@Manju.ms',
        ),
      ],
    );
  }

  Widget _buildInstagramIcon() {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFF58529),
            Color(0xFFDD2A7B),
            Color(0xFF8134AF),
            Color(0xFF515BD4),
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
      ),
      padding: const EdgeInsets.all(4.5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.white, width: 1.8),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.6),
              ),
            ),
            const Positioned(
              top: 1.5,
              right: 1.5,
              child: CircleAvatar(
                radius: 1.2,
                backgroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialItem(IconData icon, Color color, String handle) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(width: 10),
        Text(
          handle,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildContactRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        spacing: 24,
        runSpacing: 10,
        children: [
          _buildContactItem(
            Icons.call_rounded,
            '+91 87774 70822\n+91 84209 42282',
          ),
          _buildContactItem(
            Icons.email_rounded,
            'manjumedicalstores@gmail.com',
          ),
          _buildContactItem(
            Icons.language_rounded,
            'https://manjumedicalstores.com/',
          ),
          _buildContactItem(
            Icons.location_on_rounded,
            'Ratanpur, Singur, Hooghly, WB 712409\nBeraberi, Singur, Hooghly, WB 712407',
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.darkCharcoal, size: 24),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
