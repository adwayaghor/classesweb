import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600 && screenWidth <= 900;
    final isSmallMobile = screenWidth <= 360;

    return SizedBox(
      width: double.infinity,
      child: isDesktop
          ? _buildDesktopLayout(context, screenWidth, screenHeight)
          : _buildMobileLayout(context, screenWidth, isTablet, isSmallMobile),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, double screenWidth, double screenHeight) {
    // Responsive font sizes based on screen width
    final titleFontSize = (screenWidth * 0.05).clamp(48.0, 80.0);
    final subtitleFontSize = (screenWidth * 0.015).clamp(16.0, 24.0);
    final descFontSize = (screenWidth * 0.012).clamp(14.0, 20.0);
    final topicFontSize = (screenWidth * 0.012).clamp(16.0, 20.0);

    return SizedBox(
      height: screenHeight,
      child: Row(
        children: [
          // Left side - Gradient with tagline (65%)
          Expanded(
            flex: 65,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF6366F1),
                    Color(0xFF8B5CF6),
                    Color(0xFFA855F7),
                  ],
                ),
              ),
              child: Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: (screenWidth * 0.04).clamp(24.0, 48.0),
                      vertical: 48.0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Coding Classes',
                          style: GoogleFonts.poppins(
                            fontSize: subtitleFontSize,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: 0.9),
                            letterSpacing: 2,
                          ),
                        ),
                        SizedBox(height: (screenHeight * 0.02).clamp(12.0, 20.0)),
                        Text(
                          'Knowledge\nFor All',
                          style: GoogleFonts.poppins(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                        SizedBox(height: (screenHeight * 0.03).clamp(16.0, 30.0)),
                        Text(
                          'Empowering students with the skills\nto shape tomorrow\'s world.',
                          style: GoogleFonts.poppins(
                            fontSize: descFontSize,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.85),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Right side - Gradient with topics (35%)
          Expanded(
            flex: 35,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF1A1A2E),
                    Color(0xFF16213E),
                    Color(0xFF0F3460),
                  ],
                ),
              ),
              child: Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: (screenWidth * 0.03).clamp(16.0, 48.0),
                      vertical: 48.0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTopicItem('Math', Icons.calculate_outlined, topicFontSize),
                        _buildTopicItem('Computer Science', Icons.computer_outlined, topicFontSize),
                        _buildTopicItem('Coding & AI', Icons.code_outlined, topicFontSize),
                        _buildTopicItem('Data Analysis', Icons.analytics_outlined, topicFontSize),
                        _buildTopicItem('Science & Engineering', Icons.science_outlined, topicFontSize),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, double screenWidth, bool isTablet, bool isSmallMobile) {
    // Responsive font sizes for mobile
    final titleFontSize = isSmallMobile ? 36.0 : (isTablet ? 56.0 : 48.0);
    final subtitleFontSize = isSmallMobile ? 14.0 : (isTablet ? 20.0 : 18.0);
    final descFontSize = isSmallMobile ? 14.0 : (isTablet ? 18.0 : 16.0);
    final topicFontSize = isSmallMobile ? 16.0 : (isTablet ? 20.0 : 18.0);
    final horizontalPadding = isSmallMobile ? 16.0 : (isTablet ? 40.0 : 24.0);

    return Column(
      children: [
        // Top - Gradient with tagline
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: isSmallMobile ? 40 : 60,
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF6366F1),
                Color(0xFF8B5CF6),
                Color(0xFFA855F7),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Coding Classes',
                style: GoogleFonts.poppins(
                  fontSize: subtitleFontSize,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.9),
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: isSmallMobile ? 12 : 20),
              Text(
                'Knowledge\nFor All',
                style: GoogleFonts.poppins(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.1,
                ),
              ),
              SizedBox(height: isSmallMobile ? 12 : 20),
              Text(
                'Empowering students with the skills\nto shape tomorrow\'s world.',
                style: GoogleFonts.poppins(
                  fontSize: descFontSize,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.85),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        // Bottom - Gradient with topics
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1A1A2E),
                Color(0xFF16213E),
                Color(0xFF0F3460),
              ],
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: isSmallMobile ? 24 : 40,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopicItem('Math', Icons.calculate_outlined, topicFontSize),
              _buildTopicItem('Computer Science', Icons.computer_outlined, topicFontSize),
              _buildTopicItem('Coding & AI', Icons.code_outlined, topicFontSize),
              _buildTopicItem('Data Analysis', Icons.analytics_outlined, topicFontSize),
              _buildTopicItem('Science & Engineering', Icons.science_outlined, topicFontSize),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTopicItem(String topic, IconData icon, double fontSize) {
    final iconSize = (fontSize * 1.2).clamp(20.0, 28.0);
    final padding = (fontSize * 0.6).clamp(8.0, 12.0);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: padding),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(padding),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF8B5CF6),
              size: iconSize,
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              topic,
              style: GoogleFonts.poppins(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
