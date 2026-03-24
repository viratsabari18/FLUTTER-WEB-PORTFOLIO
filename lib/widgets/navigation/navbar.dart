import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/portfolio_model.dart';
import '../../theme/app_theme.dart';
import '../common/glass_container.dart';

class Navbar extends StatefulWidget {
  final String activeSection;
  final Function(String) onNavTap;
  final PortfolioData portfolioData;

  const Navbar({
    Key? key,
    required this.activeSection,
    required this.onNavTap,
    required this.portfolioData,
  }) : super(key: key);

  @override
  _NavbarState createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> with SingleTickerProviderStateMixin {
  bool _isScrolled = false;
  bool _showEmailPopup = false;
  bool _copied = false;
  late AnimationController _popupController;

  final List<Map<String, String>> _navLinks = [
    {'id': 'home', 'label': 'Home'},
    {'id': 'about', 'label': 'About'},
    {'id': 'projects', 'label': 'Projects'},
    {'id': 'skills', 'label': 'Skills'},
    {'id': 'experience', 'label': 'Experience'},
    {'id': 'contact', 'label': 'Contact'},
  ];

  @override
  void initState() {
    super.initState();
    _popupController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupScrollListener();
    });
  }

  void _setupScrollListener() {
    final scrollController = PrimaryScrollController.of(context);
    if (scrollController != null) {
      scrollController.addListener(() {
        setState(() {
          _isScrolled = scrollController.position.pixels > 50;
        });
      });
    }
  }

  @override
  void dispose() {
    _popupController.dispose();
    super.dispose();
  }

  Future<void> _copyEmailToClipboard() async {
    await Clipboard.setData(ClipboardData(text: widget.portfolioData.personalInfo.email));
    setState(() {
      _copied = true;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _copied = false;
        });
      }
    });
  }

  void _showEmailMagic() {
    setState(() {
      _showEmailPopup = true;
    });
    _popupController.forward();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showEmailPopup = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      color: _isScrolled ? AppTheme.primaryColor.withOpacity(0.95) : Colors.transparent,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 32,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          border: _isScrolled
              ? Border(bottom: BorderSide(color: Colors.white.withOpacity(0.1)))
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLogo(),
            if (!isMobile) _buildNavLinks(),
            _buildSocialButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.onNavTap('home'),
        child: Row(
          children: [
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 500),
              builder: (context, value, child) {
                return Transform.rotate(
                  angle: 0.1 * value,
                  child: const Icon(
                    Icons.code,
                    color: AppTheme.accentBlue,
                    size: 24,
                  ),
                );
              },
            ),
            const SizedBox(width: 8),
            const Text(
              'SABARINATHAN',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavLinks() {
    return Row(
      children: _navLinks.map((link) {
        final isActive = widget.activeSection == link['id'];
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => widget.onNavTap(link['id']!),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Stack(
                children: [
                  Text(
                    link['label']!,
                    style: TextStyle(
                      color: isActive ? Colors.white : AppTheme.textSecondary,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  if (isActive)
                    Positioned(
                      bottom: -4,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 2,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppTheme.accentBlue, AppTheme.accentCyan],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      children: [
        _buildSocialIcon(
          Icons.link,
          'LinkedIn',
          () => _launchURL('https://www.linkedin.com/in/${widget.portfolioData.personalInfo.linkedin}'),
        ),
        const SizedBox(width: 8),
        _buildSocialIcon(
          Icons.code,
          'GitHub',
          () => _launchURL('https://github.com/${widget.portfolioData.personalInfo.github}'),
        ),
        const SizedBox(width: 8),
        Stack(
          children: [
            _buildSocialIcon(
              Icons.email,
              'Email',
              _showEmailMagic,
            ),
            if (_showEmailPopup) _buildEmailPopup(),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, String label, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildEmailPopup() {
    return Positioned(
      top: 50,
      right: 0,
      child: FadeTransition(
        opacity: _popupController,
        child: ScaleTransition(
          scale: _popupController,
          child: GlassContainer(
            padding: const EdgeInsets.all(20),
            width: 280,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.accentBlue, AppTheme.accentCyan],
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: const Icon(Icons.email, color: Colors.white),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Let's Connect!",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.portfolioData.personalInfo.email,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            color: AppTheme.accentCyan,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: _copyEmailToClipboard,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            child: Icon(
                              _copied ? Icons.check : Icons.copy,
                              size: 16,
                              color: _copied ? Colors.green : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => _launchURL('https://mail.google.com'),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.red, Colors.orange],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          'Open Gmail',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _launchURL(String url) {
    // Use url_launcher package
    print('Launching URL: $url');
  }
}
