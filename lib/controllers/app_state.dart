import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants.dart';
import 'package:flutter_application_1/models/course.dart';
import 'package:flutter_application_1/models/post.dart';
import 'package:flutter_application_1/models/quiz.dart';

class AppState extends ChangeNotifier {
  // Courses State
  final List<Course> _courses = [];
  List<Course> get courses => _courses;

  // Posts State
  final List<Post> _posts = [];
  List<Post> get posts => _posts;

  // Community Stream: Periodically emits new posts to demonstrate StreamBuilder
  final StreamController<List<Post>> _postsStreamController = StreamController<List<Post>>.broadcast();
  Stream<List<Post>> get postsStream => _postsStreamController.stream;
  Timer? _streamSimulatorTimer;
  int _simulatedPostIndex = 0;

  // Study Timer State
  Timer? _studyTimer;
  int _studySeconds = 0;
  bool _isStudyTimerActive = false;
  
  int get studySeconds => _studySeconds;
  bool get isStudyTimerActive => _isStudyTimerActive;

  String get formattedStudyTime {
    final minutes = (_studySeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_studySeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  // Student Profile Metrics
  double _overallProgress = 0.35; // Initial overall progress
  int _quizzesTaken = 1;
  double _quizAverage = 85.0; // 85% average

  double get overallProgress => _overallProgress;
  int get quizzesTaken => _quizzesTaken;
  double get quizAverage => _quizAverage;

  // -------------------------------------------------------------
  // SANDBOX LAB STATE (Container Playground)
  // -------------------------------------------------------------
  double sandboxWidth = 160.0;
  double sandboxHeight = 160.0;
  double sandboxPadding = 16.0;
  double sandboxBorderRadius = 16.0;
  double sandboxElevation = 4.0;
  Color sandboxColor = const Color(0xFF3B82F6); // Flutter Blue
  bool sandboxIsGlowing = false;
  double sandboxBorderWidth = 1.0;

  void updateContainerSandbox({
    double? width,
    double? height,
    double? padding,
    double? borderRadius,
    double? elevation,
    Color? color,
    bool? isGlowing,
    double? borderWidth,
  }) {
    if (width != null) sandboxWidth = width;
    if (height != null) sandboxHeight = height;
    if (padding != null) sandboxPadding = padding;
    if (borderRadius != null) sandboxBorderRadius = borderRadius;
    if (elevation != null) sandboxElevation = elevation;
    if (color != null) sandboxColor = color;
    if (isGlowing != null) sandboxIsGlowing = isGlowing;
    if (borderWidth != null) sandboxBorderWidth = borderWidth;
    notifyListeners();
  }

  // Generates clean readable Flutter code snippet for copying
  String get generatedContainerCode {
    final String colorStr = "Color(0x${sandboxColor.value.toRadixString(16).toUpperCase()})";
    return '''AnimatedContainer(
  duration: const Duration(milliseconds: 300),
  width: ${sandboxWidth.toStringAsFixed(1)},
  height: ${sandboxHeight.toStringAsFixed(1)},
  padding: const EdgeInsets.all(${sandboxPadding.toStringAsFixed(1)}),
  decoration: BoxDecoration(
    color: $colorStr,
    borderRadius: BorderRadius.circular(${sandboxBorderRadius.toStringAsFixed(1)}),
    border: Border.all(
      color: Colors.white24,
      width: ${sandboxBorderWidth.toStringAsFixed(1)},
    ),
    boxShadow: [
      BoxShadow(
        color: ${sandboxIsGlowing ? "Color(0x80${sandboxColor.value.toRadixString(16).substring(2, 8).toUpperCase()})" : "Colors.black45"},
        blurRadius: ${sandboxIsGlowing ? (sandboxElevation * 4).toStringAsFixed(1) : sandboxElevation.toStringAsFixed(1)},
        spreadRadius: ${sandboxIsGlowing ? "2.0" : "0.0"},
        offset: Offset(0, ${sandboxElevation.toStringAsFixed(1)}),
      ),
    ],
  ),
  child: const Center(
    child: Text('Sandbox!'),
  ),
)''';
  }

  // -------------------------------------------------------------
  // SANDBOX LAB STATE (Animation Playground)
  // -------------------------------------------------------------
  double animationScale = 1.0;
  double animationRotation = 0.0; // In turns
  int animationDurationMs = 500;
  Curve animationCurve = Curves.easeInOut;
  String curveName = 'easeInOut';

  void updateAnimationSandbox({
    double? scale,
    double? rotation,
    int? durationMs,
    Curve? curve,
    String? name,
  }) {
    if (scale != null) animationScale = scale;
    if (rotation != null) animationRotation = rotation;
    if (durationMs != null) animationDurationMs = durationMs;
    if (curve != null) animationCurve = curve;
    if (name != null) curveName = name;
    notifyListeners();
  }

  // Initialize
  AppState() {
    // Load courses
    for (var element in AppConstants.mockCourses) {
      _courses.add(Course.fromMap(element));
    }
    // Set mock base progress
    _courses[0].progress = 0.8;
    _courses[1].progress = 0.2;

    // Load base posts
    for (var element in AppConstants.mockPosts) {
      _posts.add(Post.fromMap(element));
    }
    
    // Emit baseline posts
    _postsStreamController.add(List.from(_posts));

    // Start background simulation timer for community feeds (Simulate new posts arrival)
    _startSimulatedPostArrivals();
  }

  // -------------------------------------------------------------
  // ASYNC COMMUNITY STREAM METHODS
  // -------------------------------------------------------------
  void _startSimulatedPostArrivals() {
    // Every 45 seconds, inject a simulated post to show stream builder updates dynamically
    _streamSimulatorTimer = Timer.periodic(const Duration(seconds: 45), (timer) {
      if (_simulatedPostIndex < AppConstants.simulatedNewPosts.length) {
        final newPostData = AppConstants.simulatedNewPosts[_simulatedPostIndex];
        final newPost = Post.fromMap(newPostData);
        _posts.insert(0, newPost); // Insert at the top of list
        _postsStreamController.add(List.from(_posts));
        _simulatedPostIndex++;
        notifyListeners();
      } else {
        // Restart simulator for infinite live feel
        _simulatedPostIndex = 0;
      }
    });
  }

  void likePost(String postId) {
    final postIndex = _posts.indexWhere((p) => p.id == postId);
    if (postIndex != -1) {
      _posts[postIndex].toggleLike();
      _postsStreamController.add(List.from(_posts));
      notifyListeners();
    }
  }

  void submitNewPost(String author, String content, String tag) {
    final newPost = Post(
      id: "user_${DateTime.now().millisecondsSinceEpoch}",
      author: author,
      avatarChar: author.isNotEmpty ? author[0].toUpperCase() : 'U',
      tag: tag,
      content: content,
      likes: 0,
      timeString: "Just now",
    );
    _posts.insert(0, newPost);
    _postsStreamController.add(List.from(_posts));
    notifyListeners();
  }

  // -------------------------------------------------------------
  // STUDY TIMER CONTROL
  // -------------------------------------------------------------
  void startStudyTimer() {
    if (_isStudyTimerActive) return;
    _isStudyTimerActive = true;
    _studyTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _studySeconds++;
      notifyListeners();
    });
    notifyListeners();
  }

  void pauseStudyTimer() {
    _studyTimer?.cancel();
    _isStudyTimerActive = false;
    notifyListeners();
  }

  void resetStudyTimer() {
    _studyTimer?.cancel();
    _studySeconds = 0;
    _isStudyTimerActive = false;
    notifyListeners();
  }

  // -------------------------------------------------------------
  // COURSE PROGRESS METHODS
  // -------------------------------------------------------------
  void updateCourseProgress(String courseId, double change) {
    final courseIndex = _courses.indexWhere((c) => c.id == courseId);
    if (courseIndex != -1) {
      final double newProgress = (_courses[courseIndex].progress + change).clamp(0.0, 1.0);
      _courses[courseIndex].progress = newProgress;
      
      // Re-calculate overall aggregate progress
      double total = 0.0;
      for (var c in _courses) {
        total += c.progress;
      }
      _overallProgress = total / _courses.length;
      notifyListeners();
    }
  }

  // -------------------------------------------------------------
  // QUIZ SCORE MUTATIONS
  // -------------------------------------------------------------
  void recordQuizSubmission(String courseId, double scorePercentage) {
    // Update course completion progress to 100% when its corresponding quiz is taken successfully
    updateCourseProgress(courseId, 1.0);

    // Update aggregate metrics
    double currentSum = _quizAverage * _quizzesTaken;
    _quizzesTaken++;
    _quizAverage = (currentSum + scorePercentage) / _quizzesTaken;

    notifyListeners();
  }

  @override
  void dispose() {
    _studyTimer?.cancel();
    _streamSimulatorTimer?.cancel();
    _postsStreamController.close();
    super.dispose();
  }
}
