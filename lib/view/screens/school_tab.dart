import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/app_state.dart';
import 'package:flutter_application_1/core/theme.dart';
import 'package:flutter_application_1/models/course.dart';
import 'package:flutter_application_1/view/screens/quiz_screen.dart';

class SchoolTab extends StatefulWidget {
  final AppState state;

  const SchoolTab({
    super.key,
    required this.state,
  });

  @override
  State<SchoolTab> createState() => _SchoolTabState();
}

class _SchoolTabState extends State<SchoolTab> {
  String selectedFilter = "All";
  final List<String> categories = ["All", "Development", "Design & UI"];

  @override
  Widget build(BuildContext context) {
    // Filter courses based on selected tab
    final filteredCourses = widget.state.courses.where((c) {
      if (selectedFilter == "All") return true;
      return c.category.toLowerCase().contains(selectedFilter.split(" ").first.toLowerCase());
    }).toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Title Banner
            Text(
              "ApTech Academy",
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              "Learn interactive layouts, animations, and state architecture.",
              style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 20),

            // 2. Horizontal Filter Categories
            SizedBox(
              height: 38,
              child: ListView.builder(
                scrollDirection: Alignment.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final isSelected = selectedFilter == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            selectedFilter = cat;
                          });
                        }
                      },
                      selectedColor: AppTheme.accentAmber,
                      backgroundColor: AppTheme.cardDark,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.black : Colors.white70,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      showCheckmark: false,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // 3. Courses Expansion List (Pedagogical layout)
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredCourses.length,
              itemBuilder: (context, index) {
                final Course course = filteredCourses[index];
                final isCompleted = course.progress >= 1.0;
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 4,
                  child: Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: course.color.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          index == 0
                              ? Icons.dashboard
                              : index == 1
                                  ? Icons.gesture
                                  : Icons.grain,
                          color: course.color,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        course.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      subtitle: Text(
                        "${course.level} • ${course.duration}",
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      expandedAlignment: Alignment.topLeft,
                      children: [
                        const Divider(height: 1, color: Colors.white10),
                        const SizedBox(height: 12),
                        Text(
                          course.description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.textPrimary,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Syllabus & Modules",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Mini interactive syllabus checkmark builder
                        ...List.generate(course.syllabus.length, (lessonIndex) {
                          // Simple mock logic: first few lessons are checked if progress > 0
                          final double stepRatio = 1.0 / course.syllabus.length;
                          final bool isLessonDone = course.progress >= ((lessonIndex + 1) * stepRatio);

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              children: [
                                Icon(
                                  isLessonDone ? Icons.check_circle : Icons.radio_button_unchecked,
                                  color: isLessonDone ? course.color : Colors.white24,
                                  size: 16,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    course.syllabus[lessonIndex],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isLessonDone ? AppTheme.textPrimary : AppTheme.textSecondary,
                                      fontWeight: isLessonDone ? FontWeight.w500 : FontWeight.w300,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 16),
                        // Inner Progress Bar
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: course.progress,
                                  backgroundColor: AppTheme.borderColor.withOpacity(0.3),
                                  valueColor: AlwaysStoppedAnimation<Color>(course.color),
                                  minHeight: 6,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "${(course.progress * 100).toStringAsFixed(0)}%",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: course.color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        // Start Quiz button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => QuizScreen(
                                    course: course,
                                    state: widget.state,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isCompleted ? AppTheme.accentGreen : AppTheme.accentAmber,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            icon: Icon(
                              isCompleted ? Icons.workspace_premium : Icons.play_lesson,
                              size: 16,
                              color: Colors.black,
                            ),
                            label: Text(
                              isCompleted ? "Quiz Complete - Retake" : "Take Knowledge Assessment",
                              style: const TextStyle(color: Colors.black, fontSize: 13),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // 4. Flutter Road Map timeline (Premium design widget)
            const Text(
              "ApTech Learning Roadmap",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _buildTimelineStep(
                      stepNumber: "1",
                      title: "Flutter Layout Basics",
                      subtitle: "Constraints, Containers, Columns & Rows",
                      isCompleted: widget.state.courses[0].progress >= 0.8,
                      stepColor: const Color(0xFF3B82F6),
                    ),
                    _buildTimelineDivider(isCompleted: widget.state.courses[0].progress >= 1.0),
                    _buildTimelineStep(
                      stepNumber: "2",
                      title: "Canvas & CustomPainters",
                      subtitle: "Custom coordinates, Arc Drawings, Geometry",
                      isCompleted: widget.state.courses[1].progress >= 0.2,
                      stepColor: const Color(0xFFF59E0B),
                    ),
                    _buildTimelineDivider(isCompleted: widget.state.courses[1].progress >= 1.0),
                    _buildTimelineStep(
                      stepNumber: "3",
                      title: "State Management Architecture",
                      subtitle: "Global controllers, ListenableBuilders, Streams",
                      isCompleted: widget.state.courses[2].progress >= 1.0,
                      stepColor: const Color(0xFF10B981),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineStep({
    required String stepNumber,
    required String title,
    required String subtitle,
    required bool isCompleted,
    required Color stepColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted ? stepColor : AppTheme.borderColor,
            boxShadow: isCompleted
                ? [
                    BoxShadow(
                      color: stepColor.withOpacity(0.4),
                      blurRadius: 6,
                      spreadRadius: 1,
                    )
                  ]
                : null,
          ),
          child: Center(
            child: isCompleted
                ? const Icon(Icons.check, size: 16, color: Colors.black)
                : Text(
                    stepNumber,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isCompleted ? AppTheme.textPrimary : AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineDivider({required bool isCompleted}) {
    return Container(
      width: 2,
      height: 35,
      margin: const EdgeInsets.only(left: 15, top: 4, bottom: 4),
      color: isCompleted ? AppTheme.accentGreen : AppTheme.borderColor,
    );
  }
}
