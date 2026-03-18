/// Topics and subtopics data for the curriculum section.
/// Edit this file to update the topics without changing the UI code.

class TopicsConstants {
  /// Coding subtopics - displayed as a list
  static const List<String> codingTopics = [
    'C++ Basics',
    'Object-Oriented Programming',
    'Data Structures & Algorithms',
    'Python Programming',
    'Web Development',
    'Mobile App Development',
    'Version Control (Git)',
  ];

  /// Maths subtopics - displayed as a list
  static const List<String> mathsTopics = [
    'Algebra',
    'Calculus',
    'Statistics',
    'Linear Algebra',
    'Discrete Mathematics',
    'Number Theory',
    'Probability',
  ];

  /// Data Analysis subtopics - displayed as a list
  static const List<String> dataAnalysisTopics = [
    'Excel & Spreadsheets',
    'SQL & Databases',
    'Data Visualization',
    'Python for Data Science',
    'Business Intelligence',
    'Statistical Analysis',
    'Machine Learning Basics',
  ];

  /// Tab labels for the topic categories
  static const List<String> tabLabels = [
    'Coding',
    'Maths',
    'Data Analysis',
  ];

  /// Placeholder image URLs for each category
  /// Replace these with your actual image URLs or asset paths
  static const Map<String, String> categoryImages = {
    'Coding': 'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=600',
    'Maths': 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=600',
    'Data Analysis': 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=600',
  };
}

/// Schedule data for the class schedule table.
/// Edit this to update the schedule without changing the UI code.
class ScheduleConstants {
  static const List<Map<String, String>> scheduleData = [
    {
      'date': 'March 23, 2026',
      'time': '7:00 PM',
      'topic': 'Getting Started with Coding - 1',
    },
    {
      'date': 'March 25, 2026',
      'time': '7:00 PM',
      'topic': 'Getting Started with Coding - 2',
    },
    {
      'date': 'TBA',
      'time': '--',
      'topic': 'TBA',
    },
    {
      'date': 'TBA',
      'time': '--',
      'topic': 'TBA',
    },
    {
      'date': 'TBA',
      'time': '--',
      'topic': 'TBA',
    },
    {
      'date': 'TBA',
      'time': '--',
      'topic': 'TBA',
    },
  ];
}
