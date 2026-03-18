import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/topics_constants.dart';

class TopicsSection extends StatefulWidget {
  const TopicsSection({super.key});

  @override
  State<TopicsSection> createState() => _TopicsSectionState();
}

class _TopicsSectionState extends State<TopicsSection>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<String> _getTopicsForIndex(int index) {
    switch (index) {
      case 0:
        return TopicsConstants.codingTopics;
      case 1:
        return TopicsConstants.mathsTopics;
      case 2:
        return TopicsConstants.dataAnalysisTopics;
      default:
        return [];
    }
  }

  String _getCategoryForIndex(int index) {
    return TopicsConstants.tabLabels[index];
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDesktop = screenWidth > 900;
    final isTablet = screenWidth > 600 && screenWidth <= 900;
    final isSmallMobile = screenWidth <= 360;

    // Responsive values
    final horizontalPadding = isDesktop ? 80.0 : (isTablet ? 40.0 : (isSmallMobile ? 16.0 : 24.0));
    final verticalPadding = isSmallMobile ? 48.0 : 80.0;
    final titleFontSize = isDesktop ? 48.0 : (isTablet ? 40.0 : (isSmallMobile ? 24.0 : 32.0));
    final subtitleFontSize = isSmallMobile ? 14.0 : 18.0;
    final labelFontSize = isSmallMobile ? 11.0 : 14.0;
    final tabFontSize = isSmallMobile ? 12.0 : (isTablet ? 15.0 : 16.0);
    
    // Calculate content height based on screen size
    final contentHeight = isDesktop 
        ? (screenHeight * 0.5).clamp(300.0, 400.0)
        : (isTablet ? 450.0 : (isSmallMobile ? 380.0 : 450.0));

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      color: const Color(0xFF0A0A0A),
      child: Column(
        children: [
          Text(
            'CURRICULUM',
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
            'Topics We Cover',
            style: GoogleFonts.poppins(
              fontSize: titleFontSize,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isSmallMobile ? 12 : 16),
          Text(
            'Comprehensive learning paths tailored for success',
            style: GoogleFonts.poppins(
              fontSize: subtitleFontSize,
              color: Colors.white.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isSmallMobile ? 32 : 50),
          // Tab Bar
          Container(
            constraints: BoxConstraints(maxWidth: isDesktop ? 500 : double.infinity),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(isSmallMobile ? 12 : 16),
            ),
            padding: EdgeInsets.all(isSmallMobile ? 4 : 6),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(isSmallMobile ? 8 : 12),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withValues(alpha: 0.6),
              labelStyle: GoogleFonts.poppins(
                fontSize: tabFontSize,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: GoogleFonts.poppins(
                fontSize: tabFontSize,
                fontWeight: FontWeight.w500,
              ),
              labelPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 4 : 8,
              ),
              tabs: TopicsConstants.tabLabels
                  .map((label) => Tab(
                        text: label,
                        height: isSmallMobile ? 36 : 46,
                      ))
                  .toList(),
            ),
          ),
          SizedBox(height: isSmallMobile ? 32 : 50),
          // Tab Content
          SizedBox(
            height: contentHeight,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTopicContent(0, isDesktop, isTablet, isSmallMobile, screenWidth),
                _buildTopicContent(1, isDesktop, isTablet, isSmallMobile, screenWidth),
                _buildTopicContent(2, isDesktop, isTablet, isSmallMobile, screenWidth),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicContent(int index, bool isDesktop, bool isTablet, bool isSmallMobile, double screenWidth) {
    final topics = _getTopicsForIndex(index);
    final category = _getCategoryForIndex(index);
    final imageUrl = TopicsConstants.categoryImages[category] ?? '';

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left side - Topics list
          Expanded(
            flex: 1,
            child: _buildTopicsList(topics, category, isSmallMobile, isTablet),
          ),
          SizedBox(width: (screenWidth * 0.02).clamp(16.0, 32.0)),
          // Right side - Image
          Expanded(
            flex: 1,
            child: _buildCategoryImage(imageUrl, category, isSmallMobile),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          _buildCategoryImage(
            imageUrl, 
            category, 
            isSmallMobile,
            height: isSmallMobile ? 140 : (isTablet ? 220 : 180),
          ),
          SizedBox(height: isSmallMobile ? 16 : 32),
          Expanded(child: _buildTopicsList(topics, category, isSmallMobile, isTablet)),
        ],
      );
    }
  }

  Widget _buildTopicsList(List<String> topics, String category, bool isSmallMobile, bool isTablet) {
    final categoryFontSize = isSmallMobile ? 20.0 : (isTablet ? 26.0 : 28.0);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category,
          style: GoogleFonts.poppins(
            fontSize: categoryFontSize,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        SizedBox(height: isSmallMobile ? 12 : 24),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: topics.map((topic) => _buildTopicItem(topic, isSmallMobile, isTablet)).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopicItem(String topic, bool isSmallMobile, bool isTablet) {
    final fontSize = isSmallMobile ? 14.0 : (isTablet ? 17.0 : 18.0);
    final dotSize = isSmallMobile ? 6.0 : 8.0;
    final verticalPadding = isSmallMobile ? 4.0 : 8.0;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: Row(
        children: [
          Container(
            width: dotSize,
            height: dotSize,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              ),
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: isSmallMobile ? 10 : 16),
          Flexible(
            child: Text(
              topic,
              style: GoogleFonts.poppins(
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.85),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryImage(String imageUrl, String category, bool isSmallMobile, {double? height}) {
    final borderRadius = isSmallMobile ? 12.0 : 20.0;
    final labelFontSize = isSmallMobile ? 18.0 : 24.0;
    final labelPadding = isSmallMobile ? 16.0 : 24.0;

    return Container(
      height: height ?? double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withValues(alpha: 0.2),
            blurRadius: 30,
            spreadRadius: -5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF1A1A1A),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _getIconForCategory(category),
                          size: isSmallMobile ? 48 : 64,
                          color: const Color(0xFF8B5CF6),
                        ),
                        SizedBox(height: isSmallMobile ? 8 : 16),
                        Text(
                          category,
                          style: GoogleFonts.poppins(
                            fontSize: isSmallMobile ? 18 : 24,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: const Color(0xFF1A1A1A),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF8B5CF6),
                    ),
                  ),
                );
              },
            ),
            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color(0xFF0A0A0A).withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            // Category label at bottom
            Positioned(
              bottom: labelPadding,
              left: labelPadding,
              child: Text(
                category,
                style: GoogleFonts.poppins(
                  fontSize: labelFontSize,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Coding':
        return Icons.code;
      case 'Maths':
        return Icons.calculate;
      case 'Data Analysis':
        return Icons.analytics;
      default:
        return Icons.school;
    }
  }
}
