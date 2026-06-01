import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/app_state.dart';
import 'package:flutter_application_1/core/constants.dart';
import 'package:flutter_application_1/core/theme.dart';
import 'package:flutter_application_1/models/course.dart';
import 'package:flutter_application_1/models/quiz.dart';
import 'package:flutter_application_1/view/widgets/glass_card.dart';

class QuizScreen extends StatefulWidget {
  final Course course;
  final AppState state;

  const QuizScreen({
    super.key,
    required this.course,
    required this.state,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<QuizQuestion> questions = [];
  int currentQuestionIndex = 0;
  int selectedOptionIndex = -1;
  bool isAnswerSubmitted = false;
  int correctAnswersCount = 0;
  bool isQuizCompleted = false;

  @override
  void initState() {
    super.initState();
    // Load matching questions
    final List<Map<String, dynamic>> rawQuestions =
        AppConstants.mockQuizzes[widget.course.quizId] ?? [];
    questions = rawQuestions.map((q) => QuizQuestion.fromMap(q)).toList();
  }

  void selectOption(int index) {
    if (isAnswerSubmitted) return;
    setState(() {
      selectedOptionIndex = index;
    });
  }

  void submitAnswer() {
    if (selectedOptionIndex == -1 || isAnswerSubmitted) return;
    
    final currentQuestion = questions[currentQuestionIndex];
    final isCorrect = selectedOptionIndex == currentQuestion.correctIndex;
    
    setState(() {
      isAnswerSubmitted = true;
      if (isCorrect) {
        correctAnswersCount++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedOptionIndex = -1;
        isAnswerSubmitted = false;
      });
    } else {
      // Quiz completed!
      setState(() {
        isQuizCompleted = true;
      });
      // Save results to global state
      final double finalScorePercentage = (correctAnswersCount / questions.length) * 100;
      widget.state.recordQuizSubmission(widget.course.id, finalScorePercentage);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.course.title)),
        body: const Center(child: Text("No questions available for this module.")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.course.title} Quiz"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: isQuizCompleted ? _buildResultsView() : _buildQuizView(),
    );
  }

  Widget _buildQuizView() {
    final currentQuestion = questions[currentQuestionIndex];
    final progressValue = (currentQuestionIndex + 1) / questions.length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Progress Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Question ${currentQuestionIndex + 1} of ${questions.length}",
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "${((correctAnswersCount / questions.length) * 100).toStringAsFixed(0)}% Correct",
                style: const TextStyle(
                  color: AppTheme.accentGreen,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progressValue,
              backgroundColor: AppTheme.borderColor.withOpacity(0.3),
              valueColor: AlwaysStoppedAnimation<Color>(widget.course.color),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 24),

          // 2. Question Panel Card
          GlassCard(
            blur: 10,
            opacity: 0.05,
            padding: const EdgeInsets.all(20),
            borderColor: widget.course.color.withOpacity(0.3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentQuestion.question,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 3. Option Buttons
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: currentQuestion.options.length,
              itemBuilder: (context, index) {
                final optionText = currentQuestion.options[index];
                final isSelected = selectedOptionIndex == index;
                
                // Color formatting based on evaluation states
                Color tileBorderColor = AppTheme.borderColor;
                Color tileBgColor = AppTheme.cardDark;
                Widget? trailingIcon;

                if (isAnswerSubmitted) {
                  if (index == currentQuestion.correctIndex) {
                    // Correct Option
                    tileBorderColor = AppTheme.accentGreen;
                    tileBgColor = AppTheme.accentGreen.withOpacity(0.12);
                    trailingIcon = const Icon(Icons.check_circle, color: AppTheme.accentGreen);
                  } else if (isSelected) {
                    // Selected Incorrect Option
                    tileBorderColor = Colors.redAccent;
                    tileBgColor = Colors.redAccent.withOpacity(0.12);
                    trailingIcon = const Icon(Icons.cancel, color: Colors.redAccent);
                  }
                } else if (isSelected) {
                  // User actively selected, not yet submitted
                  tileBorderColor = widget.course.color;
                  tileBgColor = widget.course.color.withOpacity(0.08);
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: GestureDetector(
                    onTap: () => selectOption(index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: tileBgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: tileBorderColor, width: isSelected || (isAnswerSubmitted && index == currentQuestion.correctIndex) ? 1.5 : 0.8),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected || (isAnswerSubmitted && index == currentQuestion.correctIndex) ? Colors.transparent : Colors.white30,
                              ),
                              color: isSelected
                                  ? (isAnswerSubmitted && index != currentQuestion.correctIndex ? Colors.redAccent : widget.course.color)
                                  : (isAnswerSubmitted && index == currentQuestion.correctIndex ? AppTheme.accentGreen : Colors.transparent),
                            ),
                            child: Center(
                              child: Text(
                                String.fromCharCode(65 + index), // A, B, C, D
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected || (isAnswerSubmitted && index == currentQuestion.correctIndex) ? Colors.black : Colors.white70,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              optionText,
                              style: TextStyle(
                                fontSize: 13,
                                color: isSelected || (isAnswerSubmitted && index == currentQuestion.correctIndex) ? Colors.white : AppTheme.textSecondary,
                                fontWeight: isSelected || (isAnswerSubmitted && index == currentQuestion.correctIndex) ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ),
                          if (trailingIcon != null) trailingIcon,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 4. Educational Explanation block
          if (isAnswerSubmitted) ...[
            GlassCard(
              blur: 5,
              opacity: 0.05,
              color: AppTheme.accentAmber,
              borderColor: AppTheme.accentAmber.withOpacity(0.2),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.lightbulb, color: AppTheme.accentAmber, size: 18),
                      SizedBox(width: 8),
                      Text(
                        "ApTech Learning Bite",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.accentAmber,
                          fontSize: 13,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    currentQuestion.explanation,
                    style: const TextStyle(fontSize: 12, color: AppTheme.textPrimary, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // 5. Submit or Next Actions
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: selectedOptionIndex == -1
                  ? null
                  : (isAnswerSubmitted ? nextQuestion : submitAnswer),
              style: ElevatedButton.styleFrom(
                backgroundColor: isAnswerSubmitted ? widget.course.color : AppTheme.accentAmber,
              ),
              child: Text(
                isAnswerSubmitted
                    ? (currentQuestionIndex == questions.length - 1 ? "Finish Assessment" : "Next Question")
                    : "Check Answer",
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildResultsView() {
    final double percentage = (correctAnswersCount / questions.length) * 100;
    final bool isPassed = percentage >= 70;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isPassed ? AppTheme.accentGreen.withOpacity(0.1) : Colors.redAccent.withOpacity(0.1),
                border: Border.all(
                  color: isPassed ? AppTheme.accentGreen : Colors.redAccent,
                  width: 2,
                ),
              ),
              child: Icon(
                isPassed ? Icons.workspace_premium : Icons.sentiment_very_dissatisfied,
                size: 72,
                color: isPassed ? AppTheme.accentGreen : Colors.redAccent,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              isPassed ? "Congratulations!" : "Keep Studying!",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isPassed
                  ? "You successfully passed the ${widget.course.title} assessment!"
                  : "We recommend reviewing the layout units and trying again.",
              style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Column(
                children: [
                  const Text(
                    "FINAL SCORE",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textSecondary,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "${percentage.toStringAsFixed(0)}%",
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: isPassed ? AppTheme.accentGreen : Colors.redAccent,
                    ),
                  ),
                  const Divider(color: Colors.white10, height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Correct Answers:", style: TextStyle(fontSize: 13)),
                      Text(
                        "$correctAnswersCount / ${questions.length}",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Status:", style: TextStyle(fontSize: 13)),
                      Text(
                        isPassed ? "PASSED" : "FAILED",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isPassed ? AppTheme.accentGreen : Colors.redAccent,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Return to Academy"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
