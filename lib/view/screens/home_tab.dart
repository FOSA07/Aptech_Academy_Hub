import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/app_state.dart';
import 'package:flutter_application_1/core/theme.dart';
import 'package:flutter_application_1/models/post.dart';
import 'package:flutter_application_1/view/widgets/custom_charts.dart';
import 'package:flutter_application_1/view/widgets/glass_card.dart';

class HomeTab extends StatelessWidget {
  final AppState state;

  const HomeTab({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header Profile Banner
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome Back,",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    Text(
                      "Alex Mercer",
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("ApTech Student Profile Profile v1.0.0"),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppTheme.accentGradient,
                    ),
                    child: const CircleAvatar(
                      radius: 24,
                      backgroundColor: AppTheme.primaryDark,
                      child: Text(
                        "AM",
                        style: TextStyle(
                          color: AppTheme.accentAmber,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 2. Metrics Frosted Panel (Visual highlight)
            GlassCard(
              padding: const EdgeInsets.all(20),
              color: Colors.blueGrey,
              opacity: 0.08,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Curriculum Progress",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Keep pushing! You've made significant progress this week across development and custom graphic modules.",
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppTheme.accentAmber.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.flash_on, size: 14, color: AppTheme.accentAmber),
                              SizedBox(width: 4),
                              Text(
                                "3 Day Streak!",
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.accentAmber,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedCircularChart(progress: state.overallProgress),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 3. Grid Statistics & Painter Graph
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.emoji_events, color: AppTheme.accentAmber, size: 20),
                              SizedBox(width: 8),
                              Text(
                                "Quizzes",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: AppTheme.textSecondary),
                              )
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${state.quizzesTaken}",
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary),
                          ),
                          const SizedBox(height: 4),
                          const Text("Completed successfully", style: TextStyle(fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.analytics, color: AppTheme.accentGreen, size: 20),
                              SizedBox(width: 8),
                              Text(
                                "Avg. Grade",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: AppTheme.textSecondary),
                              )
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${state.quizAverage.toStringAsFixed(0)}%",
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary),
                          ),
                          const SizedBox(height: 4),
                          const Text("Assessment score", style: TextStyle(fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 4. Custom Activity Painter Chart
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: WeeklyActivityChart(weeklyScores: const [1.5, 4.0, 2.2, 5.5, 3.0, 0.5, 0.0]),
              ),
            ),
            const SizedBox(height: 20),

            // 5. Asynchronous Study Focus Lab Section
            Card(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E1E2F), Color(0xFF131324)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: Colors.white10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.hourglass_empty, color: Colors.blueAccent, size: 22),
                            SizedBox(width: 10),
                            Text(
                              "Focus Study Timer",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                            )
                          ],
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: state.isStudyTimerActive ? AppTheme.accentGreen : Colors.redAccent,
                            boxShadow: [
                              BoxShadow(
                                color: state.isStudyTimerActive
                                    ? AppTheme.accentGreen.withOpacity(0.5)
                                    : Colors.redAccent.withOpacity(0.5),
                                blurRadius: 4,
                                spreadRadius: 1,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.formattedStudyTime,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 2.0,
                      ),
                    ),
                    const Text(
                      "Simulate a productive focus session using real-time Timer events.",
                      style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: state.isStudyTimerActive
                              ? state.pauseStudyTimer
                              : state.startStudyTimer,
                          icon: Icon(
                            state.isStudyTimerActive ? Icons.pause : Icons.play_arrow,
                            size: 18,
                            color: Colors.black,
                          ),
                          label: Text(state.isStudyTimerActive ? "Pause" : "Start"),
                        ),
                        const SizedBox(width: 16),
                        OutlinedButton.icon(
                          onPressed: state.resetStudyTimer,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppTheme.borderColor),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.refresh, size: 18, color: Colors.white70),
                          label: const Text(
                            "Reset",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 6. Real-time Reactive Forums via StreamBuilder (Pedagogically essential!)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Community Board",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      "Simulates WebSockets via stream events",
                      style: TextStyle(fontSize: 11, color: AppTheme.accentAmber.withOpacity(0.8)),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => _showAddPostDialog(context),
                  icon: const Icon(Icons.add_comment, color: AppTheme.accentAmber),
                  tooltip: "Write Post",
                ),
              ],
            ),
            const SizedBox(height: 10),

            StreamBuilder<List<Post>>(
              stream: state.postsStream,
              initialData: state.posts,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text("Error loading posts feed"));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: CircularProgressIndicator(color: AppTheme.accentAmber),
                    ),
                  );
                }

                final displayList = snapshot.data!;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: displayList.length,
                  itemBuilder: (context, index) {
                    final post = displayList[index];
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        color: AppTheme.cardDark.withOpacity(0.6),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundColor: AppTheme.accentAmber.withOpacity(0.15),
                                    child: Text(
                                      post.avatarChar,
                                      style: const TextStyle(
                                          color: AppTheme.accentAmber,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          post.author,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                            color: AppTheme.textPrimary,
                                          ),
                                        ),
                                        Text(
                                          post.timeString,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: AppTheme.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      post.tag,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                post.content,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppTheme.textPrimary,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Divider(height: 1, color: Colors.white10),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap: () => state.likePost(post.id),
                                    child: Row(
                                      children: [
                                        Icon(
                                          post.isLiked ? Icons.favorite : Icons.favorite_border,
                                          size: 16,
                                          color: post.isLiked ? Colors.redAccent : AppTheme.textSecondary,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          "${post.likes} likes",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: post.isLiked ? Colors.redAccent : AppTheme.textSecondary,
                                            fontWeight: post.isLiked ? FontWeight.bold : FontWeight.normal,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Compose dynamic post sheet
  void _showAddPostDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController postController = TextEditingController();
    String selectedTag = "Tips & Tricks";
    final tags = ["Tips & Tricks", "QA", "Showcase", "Idea"];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 20,
                right: 20,
                top: 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Write Community Post",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close, color: Colors.white70),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: "Your Name",
                        prefixIcon: Icon(Icons.person, color: Colors.white55),
                      ),
                      style: const TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: postController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: "What's on your mind?",
                        alignLabelWithHint: true,
                        prefixIcon: Padding(
                          padding: EdgeInsets.only(bottom: 40.0),
                          child: Icon(Icons.edit_note, color: Colors.white55),
                        ),
                      ),
                      style: const TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Select Category Tag",
                      style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: tags.map((t) {
                        final isSelected = selectedTag == t;
                        return ChoiceChip(
                          label: Text(t),
                          selected: isSelected,
                          onSelected: (val) {
                            if (val) {
                              setModalState(() {
                                selectedTag = t;
                              });
                            }
                          },
                          selectedColor: AppTheme.accentAmber,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.black : Colors.white70,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                          backgroundColor: AppTheme.cardDark,
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          if (nameController.text.trim().isEmpty || postController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please fill all fields"),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            return;
                          }
                          state.submitNewPost(
                            nameController.text.trim(),
                            postController.text.trim(),
                            selectedTag,
                          );
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Post published successfully!"),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: const Text("Publish Post"),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
