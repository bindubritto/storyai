import 'package:flutter/material.dart';
import '../widgets/dotted_pattern_painter.dart';
import '../widgets/loading_dots.dart';
import 'story_time_screen.dart';

class StoryLoadingScreen extends StatefulWidget {
  final String childName;
  final String emotion;

  const StoryLoadingScreen({
    super.key,
    required this.childName,
    required this.emotion,
  });

  @override
  State<StoryLoadingScreen> createState() => _StoryLoadingScreenState();
}

class _StoryLoadingScreenState extends State<StoryLoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    
    // Navigate to story screen after 3 seconds (simulating story generation)
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => StoryTimeScreen(
              childName: widget.childName,
              emotion: widget.emotion,
            ),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const Icon(Icons.more_vert, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            const Text(
              'Story Loading',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A1A),
            ),
            child: CustomPaint(
              painter: DottedPatternPainter(),
              child: Container(),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFE8D5FF), // Light purple
                      Color(0xFFD5E8FF), // Light blue
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(40.0),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Decorative elements
                    Positioned(
                      top: -10,
                      left: -10,
                      child: Icon(
                        Icons.star,
                        color: Colors.yellow.shade200,
                        size: 30,
                      ),
                    ),
                    Positioned(
                      top: -10,
                      right: -10,
                      child: Icon(
                        Icons.cloud,
                        color: Colors.lightBlue.shade200,
                        size: 30,
                      ),
                    ),
                    Positioned(
                      top: 20,
                      left: -5,
                      child: Icon(
                        Icons.star,
                        color: Colors.pink.shade200,
                        size: 25,
                      ),
                    ),
                    Positioned(
                      top: 20,
                      right: -5,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.nightlight_round,
                            color: Colors.yellow.shade300,
                            size: 25,
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.star,
                            color: Colors.yellow.shade200,
                            size: 15,
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.star,
                            color: Colors.yellow.shade200,
                            size: 15,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: -10,
                      right: -10,
                      child: Icon(
                        Icons.star,
                        color: Colors.lightBlue.shade200,
                        size: 25,
                      ),
                    ),
                    Positioned(
                      bottom: -10,
                      left: -10,
                      child: Icon(
                        Icons.star,
                        color: Colors.yellow.shade200,
                        size: 25,
                      ),
                    ),
                    // Main content
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        // Book icon
                        Icon(
                          Icons.menu_book,
                          size: 120,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 32),
                        // Loading text
                        const Text(
                          'Crafting a magical story...',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF4A2C5A),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        // Loading dots
                        LoadingDots(animationController: _animationController),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

