import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isLoading = false;
  String? _responseMessage;
  bool _isSuccess = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendEmail() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _responseMessage = null;
    });

    try {
      // Call the JavaScript sendEmail function
      final result = await _sendEmailJS(
        _nameController.text,
        _emailController.text,
        _messageController.text,
      );

      setState(() {
        _isLoading = false;
        if (result) {
          _isSuccess = true;
          _responseMessage = 'Thank you, ${_nameController.text}! Your message has been sent successfully.';
          _nameController.clear();
          _emailController.clear();
          _messageController.clear();
        } else {
          _isSuccess = false;
          _responseMessage = 'Oops! Something went wrong. Please try again later.';
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _isSuccess = false;
        _responseMessage = 'Oops! Something went wrong. Please try again later.';
      });
    }
  }

  Future<bool> _sendEmailJS(String name, String email, String message) async {
    try {
      final params = <String, String>{
        'from_name': name,
        'from_email': email,
        'message': message,
      }.jsify();

      final emailjs = globalContext.getProperty('emailjs'.toJS);
      if (emailjs == null) {
        return false;
      }

      final sendMethod = (emailjs as JSObject).getProperty('send'.toJS);
      if (sendMethod == null) {
        return false;
      }

      final promise = (sendMethod as JSFunction).callAsFunction(
        emailjs,
        'service_fz4tuwo'.toJS,
        'template_bfqmk4l'.toJS,
        params,
      );
      
      if (promise != null) {
        await (promise as JSPromise).toDart;
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('EmailJS error: $e');
      return false;
    }
  }

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'contact@codingclasses.com',
      queryParameters: {
        'subject': 'Inquiry from Website',
      },
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600 && screenWidth <= 900;
    final isSmallMobile = screenWidth <= 360;

    // Responsive values
    final horizontalPadding = isDesktop ? 80.0 : (isTablet ? 40.0 : (isSmallMobile ? 16.0 : 24.0));
    final verticalPadding = isSmallMobile ? 48.0 : 80.0;
    final titleFontSize = isDesktop ? 48.0 : (isTablet ? 40.0 : (isSmallMobile ? 24.0 : 32.0));
    final subtitleFontSize = isSmallMobile ? 14.0 : 18.0;
    final labelFontSize = isSmallMobile ? 11.0 : 14.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A0A0A),
            Color(0xFF111111),
          ],
        ),
      ),
      child: Column(
        children: [
          Text(
            'GET IN TOUCH',
            style: GoogleFonts.poppins(
              fontSize: labelFontSize,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF8B5CF6),
              letterSpacing: 3,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isSmallMobile ? 12 : 16),
          Text(
            'Contact Us',
            style: GoogleFonts.poppins(
              fontSize: titleFontSize,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isSmallMobile ? 12 : 16),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isSmallMobile ? 8 : 0),
            child: Text(
              'Have questions? We\'d love to hear from you.',
              style: GoogleFonts.poppins(
                fontSize: subtitleFontSize,
                color: Colors.white.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: isSmallMobile ? 32 : 60),
          isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildContactInfo(isSmallMobile, isTablet)),
                    SizedBox(width: isTablet ? 40 : 60),
                    Expanded(child: _buildContactForm(isSmallMobile, isTablet)),
                  ],
                )
              : Column(
                  children: [
                    _buildContactInfo(isSmallMobile, isTablet),
                    SizedBox(height: isSmallMobile ? 24 : 40),
                    _buildContactForm(isSmallMobile, isTablet),
                  ],
                ),
          SizedBox(height: isSmallMobile ? 48 : 80),
          _buildFooter(isSmallMobile),
        ],
      ),
    );
  }

  Widget _buildContactInfo(bool isSmallMobile, bool isTablet) {
    final headingFontSize = isSmallMobile ? 18.0 : 24.0;
    final descFontSize = isSmallMobile ? 14.0 : 16.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Information',
          style: GoogleFonts.poppins(
            fontSize: headingFontSize,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        SizedBox(height: isSmallMobile ? 12 : 16),
        Text(
          'Reach out to us and we\'ll get back to you.',
          style: GoogleFonts.poppins(
            fontSize: descFontSize,
            color: Colors.white.withValues(alpha: 0.6),
            height: 1.6,
          ),
        ),
        SizedBox(height: isSmallMobile ? 24 : 40),
        _buildContactItem(
          icon: Icons.email_outlined,
          title: 'Email',
          value: 'contact@codingclasses.com',
          onTap: _launchEmail,
          isSmallMobile: isSmallMobile,
        ),
        SizedBox(height: isSmallMobile ? 16 : 24),
        _buildPhoneWithWhatsApp(isSmallMobile),
        SizedBox(height: isSmallMobile ? 16 : 24),
        _buildContactItem(
          icon: Icons.computer_outlined,
          title: 'Mode',
          value: 'Online',
          onTap: null,
          isSmallMobile: isSmallMobile,
        ),
      ],
    );
  }

  Widget _buildPhoneWithWhatsApp(bool isSmallMobile) {
    final iconContainerSize = isSmallMobile ? 44.0 : 52.0;
    final iconSize = isSmallMobile ? 20.0 : 24.0;
    final titleFontSize = isSmallMobile ? 12.0 : 14.0;
    final valueFontSize = isSmallMobile ? 14.0 : 16.0;
    final whatsappIconSize = isSmallMobile ? 20.0 : 24.0;
    final whatsappPadding = isSmallMobile ? 10.0 : 12.0;

    return Row(
      children: [
        Container(
          width: iconContainerSize,
          height: iconContainerSize,
          padding: EdgeInsets.all(isSmallMobile ? 10 : 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF6366F1).withValues(alpha: 0.2),
                const Color(0xFF8B5CF6).withValues(alpha: 0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.phone_outlined,
            color: const Color(0xFF8B5CF6),
            size: iconSize,
          ),
        ),
        SizedBox(width: isSmallMobile ? 12 : 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Phone',
                style: GoogleFonts.poppins(
                  fontSize: titleFontSize,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              Text(
                '+91 8793752673',
                style: GoogleFonts.poppins(
                  fontSize: valueFontSize,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        SizedBox(width: isSmallMobile ? 8 : 16),
        InkWell(
          onTap: () async {
            final Uri whatsappUri = Uri.parse('https://wa.me/918793752673');
            if (await canLaunchUrl(whatsappUri)) {
              await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.all(whatsappPadding),
            decoration: BoxDecoration(
              color: const Color(0xFF25D366),
              borderRadius: BorderRadius.circular(12),
            ),
            child: FaIcon(
              FontAwesomeIcons.whatsapp,
              color: Colors.white,
              size: whatsappIconSize,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
    required bool isSmallMobile,
  }) {
    final iconContainerSize = isSmallMobile ? 44.0 : 52.0;
    final iconSize = isSmallMobile ? 20.0 : 24.0;
    final titleFontSize = isSmallMobile ? 12.0 : 14.0;
    final valueFontSize = isSmallMobile ? 14.0 : 16.0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          Container(
            width: iconContainerSize,
            height: iconContainerSize,
            padding: EdgeInsets.all(isSmallMobile ? 10 : 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6366F1).withValues(alpha: 0.2),
                  const Color(0xFF8B5CF6).withValues(alpha: 0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF8B5CF6),
              size: iconSize,
            ),
          ),
          SizedBox(width: isSmallMobile ? 12 : 16),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: titleFontSize,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: valueFontSize,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactForm(bool isSmallMobile, bool isTablet) {
    final formPadding = isSmallMobile ? 16.0 : 32.0;
    final headingFontSize = isSmallMobile ? 18.0 : 24.0;

    return Container(
      padding: EdgeInsets.all(formPadding),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(isSmallMobile ? 16 : 20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send us a message',
              style: GoogleFonts.poppins(
                fontSize: headingFontSize,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(height: isSmallMobile ? 16 : 24),
            _buildTextField(
              controller: _nameController,
              label: 'Your Name',
              hint: '',
              icon: Icons.person_outline,
              isSmallMobile: isSmallMobile,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            SizedBox(height: isSmallMobile ? 12 : 20),
            _buildTextField(
              controller: _emailController,
              label: 'Email Address',
              hint: '',
              icon: Icons.email_outlined,
              isSmallMobile: isSmallMobile,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            SizedBox(height: isSmallMobile ? 12 : 20),
            _buildTextField(
              controller: _messageController,
              label: 'Message',
              hint: '',
              icon: Icons.message_outlined,
              maxLines: isSmallMobile ? 3 : 4,
              isSmallMobile: isSmallMobile,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your message';
                }
                return null;
              },
            ),
            SizedBox(height: isSmallMobile ? 16 : 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _sendEmail,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: isSmallMobile ? 14 : 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  disabledBackgroundColor: const Color(0xFF6366F1).withValues(alpha: 0.5),
                ),
                child: _isLoading
                    ? SizedBox(
                        height: isSmallMobile ? 16 : 20,
                        width: isSmallMobile ? 16 : 20,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        'Send Message',
                        style: GoogleFonts.poppins(
                          fontSize: isSmallMobile ? 14 : 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
            if (_responseMessage != null) ...[
              SizedBox(height: isSmallMobile ? 12 : 16),
              Text(
                _responseMessage!,
                style: GoogleFonts.poppins(
                  fontSize: isSmallMobile ? 12 : 14,
                  color: _isSuccess ? Colors.green : Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    required bool isSmallMobile,
    String? Function(String?)? validator,
  }) {
    final labelFontSize = isSmallMobile ? 12.0 : 14.0;
    final inputFontSize = isSmallMobile ? 14.0 : 16.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: labelFontSize,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
        SizedBox(height: isSmallMobile ? 6 : 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: inputFontSize,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(
              color: Colors.white.withValues(alpha: 0.3),
            ),
            prefixIcon: maxLines == 1
                ? Icon(
                    icon,
                    color: Colors.white.withValues(alpha: 0.5),
                    size: isSmallMobile ? 20 : 24,
                  )
                : null,
            filled: true,
            fillColor: const Color(0xFF0A0A0A),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFF6366F1),
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.red,
              ),
            ),
            contentPadding: EdgeInsets.all(isSmallMobile ? 12 : 16),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(bool isSmallMobile) {
    return Column(
      children: [
        Divider(
          color: Colors.white.withValues(alpha: 0.1),
        ),
        SizedBox(height: isSmallMobile ? 16 : 24),
        Text(
          'Knowledge For All',
          style: GoogleFonts.poppins(
            fontSize: isSmallMobile ? 14 : 16,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF8B5CF6),
          ),
        ),
      ],
    );
  }
}
