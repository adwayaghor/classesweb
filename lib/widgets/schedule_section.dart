import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/topics_constants.dart';

class ScheduleSection extends StatelessWidget {
  const ScheduleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : 24,
        vertical: 80,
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
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF8B5CF6),
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Class Schedule',
            style: GoogleFonts.poppins(
              fontSize: isDesktop ? 48 : 32,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Join us for our upcoming sessions',
            style: GoogleFonts.poppins(
              fontSize: 18,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 60),
          _buildScheduleTable(isDesktop),
        ],
      ),
    );
  }

  Widget _buildScheduleTable(bool isDesktop) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 900),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 400),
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
                    horizontal: isDesktop ? 32 : 16,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: isDesktop ? 2 : 3,
                        child: Text(
                          'Date',
                          style: GoogleFonts.poppins(
                            fontSize: isDesktop ? 16 : 14,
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
                            fontSize: isDesktop ? 16 : 14,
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
                            fontSize: isDesktop ? 16 : 14,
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
  }) {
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
        horizontal: isDesktop ? 32 : 16,
        vertical: 20,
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
                  size: 16,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    date,
                    style: GoogleFonts.poppins(
                      fontSize: isDesktop ? 15 : 13,
                      fontWeight: isFirst ? FontWeight.w600 : FontWeight.w400,
                      color: isFirst
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.7),
                    ),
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
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  time,
                  style: GoogleFonts.poppins(
                    fontSize: isDesktop ? 15 : 13,
                    fontWeight: isFirst ? FontWeight.w600 : FontWeight.w400,
                    color: isFirst
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.7),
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'NEXT',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                Flexible(
                  child: Text(
                    topic,
                    style: GoogleFonts.poppins(
                      fontSize: isDesktop ? 15 : 13,
                      fontWeight: isFirst ? FontWeight.w600 : FontWeight.w400,
                      color: isFirst
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.7),
                    ),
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
