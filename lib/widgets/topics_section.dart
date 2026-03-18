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
    final isDesktop = screenWidth > 900;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : 24,
        vertical: 80,
      ),
      color: const Color(0xFF0A0A0A),
      child: Column(
        children: [
          Text(
            'CURRICULUM',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF8B5CF6),
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Topics We Cover',
            style: GoogleFonts.poppins(
              fontSize: isDesktop ? 48 : 32,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Comprehensive learning paths tailored for success',
            style: GoogleFonts.poppins(
              fontSize: 18,
              color: Colors.white.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 50),
          // Tab Bar
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(6),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withValues(alpha: 0.6),
              labelStyle: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              tabs: TopicsConstants.tabLabels
                  .map((label) => Tab(text: label))
                  .toList(),
            ),
          ),
          const SizedBox(height: 50),
          // Tab Content
          SizedBox(
            height: isDesktop ? 400 : 500,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTopicContent(0, isDesktop),
                _buildTopicContent(1, isDesktop),
                _buildTopicContent(2, isDesktop),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicContent(int index, bool isDesktop) {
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
            child: _buildTopicsList(topics, category),
          ),
          const SizedBox(width: 32),
          // Right side - Image
          Expanded(
            flex: 1,
            child: _buildCategoryImage(imageUrl, category),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          _buildCategoryImage(imageUrl, category, height: 200),
          const SizedBox(height: 32),
          Expanded(child: _buildTopicsList(topics, category)),
        ],
      );
    }
  }

  Widget _buildTopicsList(List<String> topics, String category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category,
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: topics.map((topic) => _buildTopicItem(topic)).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopicItem(String topic) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              ),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            topic,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryImage(String imageUrl, String category,
      {double? height}) {
    return Container(
      height: height ?? double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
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
        borderRadius: BorderRadius.circular(20),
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
                          size: 64,
                          color: const Color(0xFF8B5CF6),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          category,
                          style: GoogleFonts.poppins(
                            fontSize: 24,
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
              bottom: 24,
              left: 24,
              child: Text(
                category,
                style: GoogleFonts.poppins(
                  fontSize: 24,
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
