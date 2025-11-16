import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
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
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundStart,
              AppColors.backgroundEnd,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppStyles.padding,
                  vertical: AppStyles.padding,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                      color: AppColors.textPrimary,
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.more_vert, size: 20),
                    const SizedBox(width: 8),
                    const Text(
                      'Story Loading',
                      style: AppTextStyles.titleMedium,
                    ),
                  ],
                ),
              ),
              // Main content
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppStyles.paddingLarge),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.backgroundStart,
                            AppColors.backgroundEnd,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadiusLarge,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(40.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Book icon
                          Icon(
                            Icons.menu_book,
                            size: 120,
                            color: AppColors.cardBackground,
                          ),
                          const SizedBox(height: 32),
                          // Loading text
                          const Text(
                            'Crafting a magical story...',
                            style: AppTextStyles.bodyLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          // Loading dots
                          LoadingDots(animationController: _animationController),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

