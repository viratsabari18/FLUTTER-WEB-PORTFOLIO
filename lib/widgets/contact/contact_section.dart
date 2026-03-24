import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/portfolio_model.dart';
import '../../theme/app_theme.dart';
import '../../services/email/email_service.dart';
import '../../services/firebase/firebase_service.dart';
import '../common/glass_container.dart';
import '../common/gradient_text.dart';

class ContactSection extends StatefulWidget {
  final PersonalInfo personalInfo;

  const ContactSection({
    Key? key,
    required this.personalInfo,
  }) : super(key: key);

  @override
  _ContactSectionState createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isSubmitting = false;
  String? _submitStatus;

  final EmailService _emailService = EmailService();
  final FirebaseService _firebaseService = FirebaseService();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
      _submitStatus = null;
    });

    try {
      // Save to Firebase
      await _firebaseService.saveMessage(
        name: _nameController.text,
        email: _emailController.text,
        message: _messageController.text,
      );

      // Send email notification
      final emailResult = await _emailService.sendEmailNotification(
        name: _nameController.text,
        email: _emailController.text,
        message: _messageController.text,
      );

      if (emailResult['success'] == true) {
        setState(() {
          _submitStatus = 'success';
        });
        _nameController.clear();
        _emailController.clear();
        _messageController.clear();
      } else {
        setState(() {
          _submitStatus = 'error';
        });
      }
    } catch (e) {
      setState(() {
        _submitStatus = 'error';
      });
    } finally {
      setState(() {
        _isSubmitting = false;
      });
      
      Future.delayed(const Duration(seconds: 4), () {
        if (mounted) {
          setState(() {
            _submitStatus = null;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 32,
        vertical: 40,
      ),
      child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildContactInfo()),
        const SizedBox(width: 48),
        Expanded(child: _buildContactForm()),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildContactInfo(),
        const SizedBox(height: 48),
        _buildContactForm(),
      ],
    );
  }

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GradientText(
          "Let's Work Together",
          fontSize: 36,
        ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.5, end: 0),
        const SizedBox(height: 24),
        Text(
          "I'm always interested in new opportunities and exciting projects. Whether you have a question or just want to say hi, I'll get back to you!",
          style: const TextStyle(
            fontSize: 16,
            color: AppTheme.textSecondary,
            height: 1.6,
          ),
        ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.5, end: 0),
        const SizedBox(height: 32),
        _buildContactMethods().animate().fadeIn(delay: 300.ms),
        const SizedBox(height: 32),
        _buildSocialLinks().animate().fadeIn(delay: 400.ms),
      ],
    );
  }

  Widget _buildContactMethods() {
    final methods = [
      {'icon': Icons.email, 'label': 'Email', 'value': widget.personalInfo.email, 'isLink': true},
      {'icon': Icons.phone, 'label': 'Phone', 'value': widget.personalInfo.phone, 'isLink': true},
      {'icon': Icons.location_on, 'label': 'Location', 'value': widget.personalInfo.address, 'isLink': false},
    ];

    return Column(
      children: methods.map((method) => _buildContactMethod(method)).toList(),
    );
  }

  Widget _buildContactMethod(Map<String, dynamic> method) {
    return MouseRegion(
      cursor: method['isLink'] ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: method['isLink'] ? () => _launchContact(method['label'], method['value']) : null,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.cardBg.withOpacity(0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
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
                child: Icon(method['icon'], color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      method['label'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    Text(
                      method['value'],
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              if (method['isLink'])
                const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinks() {
    return Row(
      children: [
        _buildSocialIcon(
          Icons.link,
          'LinkedIn',
          'https://www.linkedin.com/in/${widget.personalInfo.linkedin}',
        ),
        const SizedBox(width: 16),
        _buildSocialIcon(
          Icons.code,
          'GitHub',
          'https://github.com/${widget.personalInfo.github}',
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, String label, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchURL(url),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }

  Widget _buildContactForm() {
    return GlassContainer(
      padding: const EdgeInsets.all(32),
      borderRadius: BorderRadius.circular(24),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            if (_submitStatus != null)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _submitStatus == 'success'
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _submitStatus == 'success'
                        ? Colors.green.withOpacity(0.3)
                        : Colors.red.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _submitStatus == 'success'
                          ? Icons.check_circle
                          : Icons.error,
                      color: _submitStatus == 'success' ? Colors.green : Colors.red,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _submitStatus == 'success'
                            ? 'Message Sent Successfully! I\'ll respond within 24 hours'
                            : 'Delivery Failed. Please try again or email directly',
                        style: TextStyle(
                          color: _submitStatus == 'success' ? Colors.green : Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            _buildTextField(
              controller: _nameController,
              label: 'Your Name',
              icon: Icons.person,
              validator: (value) => value?.isEmpty ?? true ? 'Please enter your name' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _emailController,
              label: 'Email Address',
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value?.isEmpty ?? true) return 'Please enter your email';
                if (!value!.contains('@')) return 'Please enter a valid email';
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _messageController,
              label: 'Your Message',
              icon: Icons.message,
              maxLines: 5,
              validator: (value) => value?.isEmpty ?? true ? 'Please enter your message' : null,
            ),
            const SizedBox(height: 24),
            _buildSubmitButton(),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.5, end: 0);
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int? maxLines,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines ?? 1,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppTheme.textSecondary),
        prefixIcon: Icon(icon, color: AppTheme.accentBlue),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.accentBlue),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildSubmitButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _isSubmitting ? null : _handleSubmit,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.accentBlue, AppTheme.accentCyan],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: _isSubmitting
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : const Text(
                  'Send Message',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
        ),
      ),
    );
  }

  void _launchContact(String type, String value) {
    // Handle launching email or phone
    print('Launch type: $type, value: $value');
  }

  void _launchURL(String url) {
    // Use url_launcher package
    print('Launch URL: $url');
  }
}
