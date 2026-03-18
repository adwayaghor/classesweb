import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget {
  final Function(String)? onNavigate;

  const CustomAppBar({super.key, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600 && screenWidth <= 900;
    final isSmallMobile = screenWidth <= 360;

    // Responsive values
    final horizontalPadding = isDesktop ? 80.0 : (isTablet ? 40.0 : (isSmallMobile ? 12.0 : 24.0));
    final logoSize = isSmallMobile ? 20.0 : 24.0;
    final logoContainerPadding = isSmallMobile ? 6.0 : 8.0;
    final titleFontSize = isDesktop ? 22.0 : (isSmallMobile ? 14.0 : 18.0);
    final navFontSize = isSmallMobile ? 13.0 : 15.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: isSmallMobile ? 12 : 16,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side - Class name/logo
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(logoContainerPadding),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.code,
                    color: Colors.white,
                    size: logoSize,
                  ),
                ),
                SizedBox(width: isSmallMobile ? 8 : 12),
                Flexible(
                  child: Text(
                    'Coding Classes',
                    style: GoogleFonts.poppins(
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          // Right side - Navigation buttons
          isDesktop
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildNavButton('Schedule', navFontSize, onTap: () => onNavigate?.call('schedule')),
                    SizedBox(width: isTablet ? 4 : 8),
                    _buildNavButton('Topics', navFontSize, onTap: () => onNavigate?.call('topics')),
                    SizedBox(width: isTablet ? 4 : 8),
                    _buildNavButton('Contact', navFontSize, onTap: () => onNavigate?.call('contact')),
                  ],
                )
              : IconButton(
                  icon: Icon(
                    Icons.menu, 
                    color: Colors.white,
                    size: isSmallMobile ? 24 : 28,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    _showMobileMenu(context, isSmallMobile);
                  },
                ),
        ],
      ),
    );
  }

  Widget _buildNavButton(String label, double fontSize, {VoidCallback? onTap}) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
          color: Colors.white.withValues(alpha: 0.8),
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context, bool isSmallMobile) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(isSmallMobile ? 16 : 20),
        ),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(isSmallMobile ? 16 : 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildMobileMenuItem(
                'Schedule', 
                Icons.calendar_today_outlined, 
                isSmallMobile,
                () {
                  Navigator.pop(context);
                  onNavigate?.call('schedule');
                },
              ),
              _buildMobileMenuItem(
                'Topics', 
                Icons.book_outlined, 
                isSmallMobile,
                () {
                  Navigator.pop(context);
                  onNavigate?.call('topics');
                },
              ),
              _buildMobileMenuItem(
                'Contact', 
                Icons.mail_outline, 
                isSmallMobile,
                () {
                  Navigator.pop(context);
                  onNavigate?.call('contact');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileMenuItem(String label, IconData icon, bool isSmallMobile, VoidCallback onTap) {
    return ListTile(
      leading: Icon(
        icon, 
        color: const Color(0xFF8B5CF6),
        size: isSmallMobile ? 22 : 24,
      ),
      title: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: isSmallMobile ? 14 : 16,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(
        horizontal: isSmallMobile ? 8 : 16,
        vertical: isSmallMobile ? 4 : 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
