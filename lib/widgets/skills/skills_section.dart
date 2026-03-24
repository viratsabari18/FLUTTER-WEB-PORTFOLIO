import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../common/glass_container.dart';
import '../common/gradient_text.dart';

class SkillsSection extends StatelessWidget {
  final List<String> skills;
  final List<String> tools;

  const SkillsSection({
    Key? key,
    required this.skills,
    required this.tools,
  }) : super(key: key);

  final Map<String, IconData> skillIcons = const {
    'Flutter': Icons.mobile_friendly,
    'Go': Icons.settings,
    'React': Icons.code,
    'Svelte': Icons.bolt,
    'TypeScript': Icons.file_copy,
    'JavaScript': Icons.javascript,
    'Node.js': Icons.storage,
    'REST API': Icons.cloud_queue,
    'GraphQL': Icons.account_tree,
    'SQL': Icons.storage,
    'Dart': Icons.code,
  };

  final Map<String, IconData> toolIcons = const {
    'Postman/Bruno': Icons.rocket_launch,
    'Hasura': Icons.bolt,
    'TablePlus': Icons.table_chart,
    'PostgreSQL': Icons.storage,
    'Keyclock': Icons.vpn_key,
    'Firebase': Icons.fireplace,
  };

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
            'Skills & Technologies',
            fontSize: 36,
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 48),
          if (!isMobile)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildSkillsGrid(skills, 'Core Technologies', skillIcons)),
                const SizedBox(width: 48),
                Expanded(child: _buildSkillsGrid(tools, 'Development Tools', toolIcons)),
              ],
            )
          else
            Column(
              children: [
                _buildSkillsGrid(skills, 'Core Technologies', skillIcons),
                const SizedBox(height: 48),
                _buildSkillsGrid(tools, 'Development Tools', toolIcons),
              ],
            ),
          const SizedBox(height: 48),
          _buildExpertiseAreas(context),
        ],
      ),
    );
  }

  Widget _buildSkillsGrid(List<String> items, String title, Map<String, IconData> icons) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        GridView.count(
          shrinkWrap: true,
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.2,
          children: List.generate(items.length, (index) {
            return _buildSkillCard(items[index], icons[items[index]] ?? Icons.code, index);
          }),
        ),
      ],
    );
  }

  Widget _buildSkillCard(String skill, IconData icon, int index) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GlassContainer(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.accentBlue, AppTheme.accentCyan],
                ),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              skill,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 100).ms).scale(duration: 400.ms, begin: const Offset(0.9, 0.9), end: const Offset(1, 1));
  }

  Widget _buildExpertiseAreas(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    
    final areas = [
      {
        'name': 'Mobile Development',
        'icon': Icons.mobile_friendly,
        'description': 'Building cross-platform mobile applications with Flutter and React Native',
      },
      {
        'name': 'Frontend Development',
        'icon': Icons.desktop_windows,
        'description': 'Creating responsive web applications using React, Svelte and TypeScript',
      },
      {
        'name': 'Backend Integration',
        'icon': Icons.storage,
        'description': 'Designing and integrating APIs with GraphQL, REST and databases',
      },
    ];

    return Column(
      children: [
        GradientText(
          'Expertise Areas',
          fontSize: 28,
        ),
        const SizedBox(height: 32),
        GridView.count(
          shrinkWrap: true,
          crossAxisCount: isMobile ? 1 : 3,
          mainAxisSpacing: 24,
          crossAxisSpacing: 24,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.3,
          children: List.generate(areas.length, (index) {
            return _buildExpertiseCard(areas[index], index);
          }),
        ),
      ],
    );
  }

  Widget _buildExpertiseCard(Map<String, dynamic> area, int index) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.accentBlue, AppTheme.accentCyan],
              ),
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: Icon(
              area['icon'] as IconData,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            area['name'] as String,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            area['description'] as String,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ).animate().fadeIn(delay: (index * 200).ms).slideY(begin: 0.2, end: 0);
  }
}
