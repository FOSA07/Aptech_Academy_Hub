class AppConstants {
  // Mock Course data
  static const List<Map<String, dynamic>> mockCourses = [
    {
      "id": "c1",
      "title": "Flutter Basics & Layouts",
      "description": "Master the widgets that build the interface! Learn Row, Column, Container, and constraints.",
      "category": "Development",
      "level": "Beginner",
      "duration": "4 hrs",
      "colorHex": "3B82F6", // Blue
      "syllabus": [
        "Introduction to Widgets (Stateless vs Stateful)",
        "Deep Dive into Container & BoxConstraints",
        "Arranging children with Rows and Columns",
        "Flexible vs Expanded widgets",
        "Practical Challenge: Build a Profile Card Layout"
      ],
      "quizId": "q1",
    },
    {
      "id": "c2",
      "title": "Custom Painters & Drawing",
      "description": "Unlock infinite drawing freedom. Learn how to draw shapes, arcs, paths, and gorgeous animations on a Canvas.",
      "category": "Design & UI",
      "level": "Advanced",
      "duration": "6 hrs",
      "colorHex": "F59E0B", // Amber
      "syllabus": [
        "How the Flutter Rendering Pipeline works",
        "Understanding Paint and Canvas classes",
        "Drawing circles, rounded rects, and lines",
        "Creating custom geometric paths",
        "Building a dynamic data visualization graph"
      ],
      "quizId": "q2",
    },
    {
      "id": "c3",
      "title": "Clean State Management",
      "description": "Architect clean applications. Learn ChangeNotifier, ValueNotifier, and proper data flowing patterns.",
      "category": "Development",
      "level": "Intermediate",
      "duration": "5 hrs",
      "colorHex": "10B981", // Emerald Green
      "syllabus": [
        "The problem with setState in large projects",
        "Understanding ChangeNotifier and ListenableBuilder",
        "InheritedWidgets and how to build custom providers",
        "Architecting clean separation of view and logic",
        "Caching and Local Database sync patterns"
      ],
      "quizId": "q3",
    }
  ];

  // Mock Quiz data
  static const Map<String, List<Map<String, dynamic>>> mockQuizzes = {
    "q1": [
      {
        "question": "Which widget is best suited to expand a child in a Row to fill the remaining horizontal space?",
        "options": [
          "Container",
          "Expanded",
          "SizedBox",
          "Wrap"
        ],
        "correctIndex": 1,
        "explanation": "The 'Expanded' widget extends the child of a Row, Column, or Flex to occupy all remaining space along the main axis."
      },
      {
        "question": "What is the primary difference between Stateless and Stateful widgets?",
        "options": [
          "Stateless widgets are faster",
          "Stateful widgets can dynamically rebuild when internal state changes",
          "Stateless widgets can be customized, stateful cannot",
          "Stateful widgets must use a Local Database"
        ],
        "correctIndex": 1,
        "explanation": "Stateful widgets keep a persistent 'State' object that allows them to rebuild in response to state mutations triggered via setState()."
      },
      {
        "question": "What happens when a child violates its parent's constraints in Flutter?",
        "options": [
          "The app crashes with an exception",
          "Constraints are forced to go down, sizes go up, parent sets position",
          "The parent ignores the child size entirely",
          "An orange/black yellow stripe overflow error is displayed"
        ],
        "correctIndex": 1,
        "explanation": "In Flutter, 'Constraints go down, Sizes go up, Parent sets position'. A child must satisfy the constraints passed by its parent."
      }
    ],
    "q2": [
      {
        "question": "Which method of CustomPainter MUST be overridden to define custom rendering commands?",
        "options": [
          "build()",
          "paint(Canvas canvas, Size size)",
          "drawCanvas(Paint paint)",
          "updatePath(Path path)"
        ],
        "correctIndex": 1,
        "explanation": "The 'paint' method is called by Flutter's rendering system whenever the custom painter needs to draw on the screen."
      },
      {
        "question": "What does the shouldRepaint method in CustomPainter return, and why?",
        "options": [
          "A Widget, to rebuild children",
          "A Boolean, to check if the drawing needs to be updated",
          "A double, specifying drawing frame rate",
          "A Paint object, specifying colors"
        ],
        "correctIndex": 1,
        "explanation": "shouldRepaint returns a boolean. Returning false optimizes performance by telling Flutter it does not need to recalculate the paint canvas."
      }
    ],
    "q3": [
      {
        "question": "Why is ChangeNotifier preferred over vanilla setState in scalable Flutter apps?",
        "options": [
          "It is completely written in C++",
          "It decouples business logic from UI widgets, allowing local widget rebuilds",
          "It automates API requests and network caching",
          "It deletes unused variables automatically"
        ],
        "correctIndex": 1,
        "explanation": "ChangeNotifier allows you to extract state and logic into separate controller classes. UI elements can listen to it and rebuild without rebuilding the entire screen."
      },
      {
        "question": "Which builder widget listens to a Listenable/ChangeNotifier and rebuilds only when notified?",
        "options": [
          "StreamBuilder",
          "ListenableBuilder",
          "FutureBuilder",
          "LayoutBuilder"
        ],
        "correctIndex": 1,
        "explanation": "ListenableBuilder (introduced to replace AnimatedBuilder in modern Flutter) takes a Listenable (like ChangeNotifier) and runs its builder whenever listeners are notified."
      }
    ]
  };

  // Mock initial community posts
  static const List<Map<String, dynamic>> mockPosts = [
    {
      "id": "p1",
      "author": "Dr. Sarah Adams",
      "avatarChar": "S",
      "tag": "Tips & Tricks",
      "content": "Tip for students: When using ListView.builder, remember to provide an estimated 'itemExtent' or use prototypeItem if all items are uniform. It improves scroll rendering performance significantly!",
      "likes": 24,
      "timeString": "10 mins ago",
    },
    {
      "id": "p2",
      "author": "Dev Alex (ApTech)",
      "avatarChar": "A",
      "tag": "Showcase",
      "content": "Just completed drawing a complex circular radar chart using CustomPainter! Students, check out the Sandbox tab in the app to play around with implicit animations in real-time.",
      "likes": 42,
      "timeString": "1 hr ago",
    },
    {
      "id": "p3",
      "author": "Prof. Marcus Cole",
      "avatarChar": "M",
      "tag": "QA",
      "content": "Why does Flutter use declarative UI instead of imperative? In declarative UI, the UI is a function of state: UI = f(State). To change the UI, you change the State. No more manual updates!",
      "likes": 18,
      "timeString": "3 hrs ago",
    }
  ];

  // Community Feed templates for simulated stream additions
  static const List<Map<String, dynamic>> simulatedNewPosts = [
    {
      "id": "sp1",
      "author": "Flutter Master Bot",
      "avatarChar": "F",
      "tag": "Trivia",
      "content": "Did you know? Flutter's rendering engine (impeller) compiles shaders ahead of time to eliminate jank (stuttering frames) during animations. Modern UI tech is amazing!",
      "likes": 9,
      "timeString": "Just now",
    },
    {
      "id": "sp2",
      "author": "Jane Foster (Alumni)",
      "avatarChar": "J",
      "tag": "Career",
      "content": "Hi juniors! I graduated ApTech last year and now code Flutter daily at my new job. Focus on understanding Constraints and state management, they are used everywhere!",
      "likes": 15,
      "timeString": "Just now",
    },
    {
      "id": "sp3",
      "author": "Idea Lab ApTech",
      "avatarChar": "I",
      "tag": "Hackathon",
      "content": "Announcing the ApTech Summer Code Sprint! The focus will be on custom animations and state-driven dashboards. Register inside the Student Hub today!",
      "likes": 31,
      "timeString": "Just now",
    }
  ];
}
