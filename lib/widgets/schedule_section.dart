import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/topics_constants.dart';

class ScheduleSection extends StatelessWidget {
  const ScheduleSection({super.key});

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
            'UPCOMING CLASSES',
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
            'Class Schedule',
            style: GoogleFonts.poppins(
              fontSize: titleFontSize,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isSmallMobile ? 12 : 16),
          Text(
            'Join us for our upcoming sessions',
            style: GoogleFonts.poppins(
              fontSize: subtitleFontSize,
              color: Colors.white.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isSmallMobile ? 32 : 60),
          _buildScheduleTable(context, isDesktop, isTablet, isSmallMobile, screenWidth),
        ],
      ),
    );
  }

  Widget _buildScheduleTable(BuildContext context, bool isDesktop, bool isTablet, bool isSmallMobile, double screenWidth) {
    final tablePadding = isDesktop ? 32.0 : (isSmallMobile ? 8.0 : 16.0);
    final headerFontSize = isDesktop ? 16.0 : (isSmallMobile ? 11.0 : 14.0);
    final maxTableHeight = isSmallMobile ? 300.0 : 400.0;

    return Container(
      constraints: BoxConstraints(maxWidth: isDesktop ? 900 : double.infinity),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(isSmallMobile ? 12 : 16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isSmallMobile ? 12 : 16),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxTableHeight),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Table Header
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    ),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: tablePadding,
                    vertical: isSmallMobile ? 12 : 16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: isDesktop ? 2 : 3,
                        child: Text(
                          'Date',
                          style: GoogleFonts.poppins(
                            fontSize: headerFontSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: isDesktop ? 1 : 2,
                        child: Text(
                          'Time',
                          style: GoogleFonts.poppins(
                            fontSize: headerFontSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          'Topic',
                          style: GoogleFonts.poppins(
                            fontSize: headerFontSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Table Rows
                ...ScheduleConstants.scheduleData.asMap().entries.map((entry) {
                  final index = entry.key;
                  final schedule = entry.value;
                  final isFirst = index == 0;
                  return _buildTableRow(
                    date: schedule['date']!,
                    time: schedule['time']!,
                    topic: schedule['topic']!,
                    isFirst: isFirst,
                    isDesktop: isDesktop,
                    isSmallMobile: isSmallMobile,
                    tablePadding: tablePadding,
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTableRow({
    required String date,
    required String time,
    required String topic,
    required bool isFirst,
    required bool isDesktop,
    required bool isSmallMobile,
    required double tablePadding,
  }) {
    final fontSize = isDesktop ? 15.0 : (isSmallMobile ? 11.0 : 13.0);
    final iconSize = isSmallMobile ? 12.0 : 16.0;

    return Container(
      decoration: BoxDecoration(
        color: isFirst
            ? const Color(0xFF6366F1).withValues(alpha: 0.1)
            : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withValues(alpha: 0.05),
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: tablePadding,
        vertical: isSmallMobile ? 12 : 20,
      ),
      child: Row(
        children: [
          Expanded(
            flex: isDesktop ? 2 : 3,
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: isFirst
                      ? const Color(0xFF8B5CF6)
                      : Colors.white.withValues(alpha: 0.5),
                  size: iconSize,
                ),
                SizedBox(width: isSmallMobile ? 4 : 8),
                Flexible(
                  child: Text(
                    date,
                    style: GoogleFonts.poppins(
                      fontSize: fontSize,
                      fontWeight: isFirst ? FontWeight.w600 : FontWeight.w400,
                      color: isFirst
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.7),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: isDesktop ? 1 : 2,
            child: Row(
              children: [
                Icon(
                  Icons.access_time_outlined,
                  color: isFirst
                      ? const Color(0xFF8B5CF6)
                      : Colors.white.withValues(alpha: 0.5),
                  size: iconSize,
                ),
                SizedBox(width: isSmallMobile ? 4 : 8),
                Flexible(
                  child: Text(
                    time,
                    style: GoogleFonts.poppins(
                      fontSize: fontSize,
                      fontWeight: isFirst ? FontWeight.w600 : FontWeight.w400,
                      color: isFirst
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.7),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                if (isFirst)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallMobile ? 4 : 8,
                      vertical: isSmallMobile ? 2 : 4,
                    ),
                    margin: EdgeInsets.only(right: isSmallMobile ? 4 : 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'NEXT',
                      style: GoogleFonts.poppins(
                        fontSize: isSmallMobile ? 8 : 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                Flexible(
                  child: Text(
                    topic,
                    style: GoogleFonts.poppins(
                      fontSize: fontSize,
                      fontWeight: isFirst ? FontWeight.w600 : FontWeight.w400,
                      color: isFirst
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.7),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
