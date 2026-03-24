import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/portfolio_model.dart';
import '../../theme/app_theme.dart';
import '../common/glass_container.dart';
import '../common/gradient_text.dart';

class HeroSection extends StatelessWidget {
  final PortfolioData data;
  final VoidCallback onViewProjects;
  final VoidCallback onContact;

  const HeroSection({
    Key? key,
    required this.data,
    required this.onViewProjects,
    required this.onContact,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 32,
        vertical: isMobile ? 40 : 80,
      ),
      child: isMobile ? _buildMobileLayout(context) : _buildDesktopLayout(context),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: _buildLeftContent(context),
        ),
        const SizedBox(width: 48),
        Expanded(
          child: _buildRightContent(context),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildLeftContent(context),
        const SizedBox(height: 48),
        _buildRightContent(context),
      ],
    );
  }

  Widget _buildLeftContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GradientText(
          data.personalInfo.name.split(' ')[0],
          fontSize: 48,
        ).animate().fadeIn(duration: 800.ms).slideX(begin: -0.5, end: 0),
        const SizedBox(height: 16),
        Text(
          'Mobile App Developer',
          style: TextStyle(
            fontSize: 24,
            color: AppTheme.accentBlue,
            fontWeight: FontWeight.w500,
          ),
        ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.5, end: 0),
        const SizedBox(height: 24),
        Text(
          data.homeSummary,
          style: const TextStyle(
            fontSize: 16,
            color: AppTheme.textSecondary,
            height: 1.6,
          ),
        ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.5, end: 0),
        const SizedBox(height: 32),
        Row(
          children: [
            _buildButton(
              text: 'View Projects',
              onTap: onViewProjects,
              isGradient: true,
            ),
            const SizedBox(width: 16),
            _buildButton(
              text: 'Contact Me',
              onTap: onContact,
              isGradient: false,
            ),
            const SizedBox(width: 16),
            _buildButton(
              text: 'View Resume',
              onTap: () => _launchURL('https://drive.google.com/file/d/1xGVcjuw1V9r4H-Vjo9wzpyVrLK9pNhXK/view'),
              isGradient: false,
              icon: Icons.download,
            ),
          ],
        ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0),
      ],
    );
  }

  Widget _buildRightContent(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        height: 400,
        child: Stack(
          children: [
            _buildAnimatedDots(),
            _buildCodeAnimation(),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 300.ms).scale(duration: 800.ms, begin: const Offset(0.8, 0.8), end: const Offset(1, 1));
  }

  Widget _buildAnimatedDots() {
    return Positioned.fill(
      child: Opacity(
        opacity: 0.1,
        child: Stack(
          children: [
            _buildPulsingDot(10, 10, 4),
            _buildPulsingDot(20, 80, 3),
            _buildPulsingDot(80, 20, 5),
            _buildPulsingDot(90, 90, 2),
          ],
        ),
      ),
    );
  }

  Widget _buildPulsingDot(double left, double top, double size) {
    return Positioned(
      left: left,
      top: top,
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 1.0, end: 1.5),
        duration: const Duration(seconds: 2),
        builder: (context, value, child) {
          return Transform.scale(
            scale: value,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          );
        },
      ).animate(
        onPlay: (controller) => controller.repeat(reverse: true),
      ),
    );
  }

  Widget _buildCodeAnimation() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCodeLine('class MobileDeveloper {', Colors.blue, 0),
          const SizedBox(height: 8),
          _buildCodeLine('  Future<void> buildApp() {', Colors.cyan, 200),
          const SizedBox(height: 8),
          _buildCodeLine('    return "Amazing UX";', Colors.purple, 400),
          const SizedBox(height: 8),
          _buildCodeLine('  }', Colors.green, 600),
          const SizedBox(height: 16),
          _buildCodeLine('final skills = [', Colors.blue, 800),
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            children: data.skills.take(4).map((skill) => _buildSkillTag(skill)).toList(),
          ),
          const SizedBox(height: 8),
          _buildCodeLine('];', Colors.blue, 1000),
        ],
      ),
    );
  }

  Widget _buildCodeLine(String text, Color color, int delay) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          text,
          style: TextStyle(
            fontFamily: 'monospace',
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ],
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.5, end: 0);
  }

  Widget _buildSkillTag(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.accentBlue.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.accentBlue.withOpacity(0.3)),
      ),
      child: Text(
        skill,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontFamily: 'monospace',
        ),
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onTap,
    required bool isGradient,
    IconData? icon,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            gradient: isGradient
                ? const LinearGradient(
                    colors: [AppTheme.accentBlue, AppTheme.accentCyan],
                  )
                : null,
            border: !isGradient
                ? Border.all(color: AppTheme.accentBlue)
                : null,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: Colors.white),
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    // Add url_launcher package to launch URLs
    print('Launching: $url');
  }
}
