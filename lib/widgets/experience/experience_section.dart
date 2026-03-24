import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/portfolio_model.dart';
import '../../theme/app_theme.dart';
import '../common/glass_container.dart';
import '../common/gradient_text.dart';

class ExperienceSection extends StatelessWidget {
  final List<Experience> experiences;

  const ExperienceSection({
    Key? key,
    required this.experiences,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 32,
        vertical: 40,
      ),
      child: Column(
        children: [
          GradientText(
            'Professional Journey',
            fontSize: 36,
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 48),
          isMobile ? _buildMobileTimeline() : _buildDesktopTimeline(),
        ],
      ),
    );
  }

  Widget _buildDesktopTimeline() {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 2,
              height: 800,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.accentBlue, AppTheme.accentCyan],
                ),
              ),
            ),
          ),
          Column(
            children: List.generate(experiences.length, (index) {
              return _buildTimelineItem(experiences[index], index);
            }),
          ),
          _buildNextOpportunity(),
        ],
      ),
    );
  }

  Widget _buildMobileTimeline() {
    return Column(
      children: List.generate(experiences.length, (index) {
        return _buildMobileTimelineItem(experiences[index], index);
      }),
    ).animate().fadeIn(duration: 600.ms);
  }

  Widget _buildTimelineItem(Experience exp, int index) {
    final isLeft = index % 2 == 0;
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          if (isLeft) Expanded(child: _buildExperienceCard(exp, true)),
          if (isLeft) const SizedBox(width: 20),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.accentBlue, AppTheme.accentCyan],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.work, color: Colors.white, size: 20),
          ),
          if (!isLeft) const SizedBox(width: 20),
          if (!isLeft) Expanded(child: _buildExperienceCard(exp, false)),
        ],
      ),
    ).animate().fadeIn(delay: (index * 200).ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildMobileTimelineItem(Experience exp, int index) {
    return Container(
      margin: const EdgeInsets.only(left: 24, bottom: 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 2,
            height: 200,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.accentBlue, AppTheme.accentCyan],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(child: _buildExperienceCard(exp, true)),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(Experience exp, bool isLeft) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exp.position,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      exp.company,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.accentBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.accentBlue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.accentBlue.withOpacity(0.3)),
                ),
                child: Text(
                  exp.period,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.accentBlue,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...exp.points.map((point) => _buildBulletPoint(point)),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String point) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(top: 6),
            decoration: const BoxDecoration(
              color: AppTheme.accentCyan,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              point,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextOpportunity() {
    return Container(
      margin: const EdgeInsets.only(top: 40),
      child: Row(
        children: [
          Expanded(
            child: GlassContainer(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(
                    Icons.question_mark,
                    size: 48,
                    color: Colors.green,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Next Opportunity',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ready for new challenges and exciting projects',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        // Scroll to contact section
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.green, Colors.greenAccent],
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          "Let's Connect",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Container(),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0);
  }
}
