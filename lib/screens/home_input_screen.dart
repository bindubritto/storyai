import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/child.dart';
import '../models/emotion.dart';
import '../data/emotions_data.dart';
import '../widgets/child_profile.dart';
import '../widgets/emotion_card.dart';
import 'story_loading_screen.dart';

class HomeInputScreen extends StatefulWidget {
  const HomeInputScreen({super.key});

  @override
  State<HomeInputScreen> createState() => _HomeInputScreenState();
}

class _HomeInputScreenState extends State<HomeInputScreen> {
  final TextEditingController _nameController = TextEditingController();
  String? _selectedEmotionId;
  String? _selectedChildId;

  // In-memory child data (will be replaced with Supabase later)
  final List<Child> _children = [
    const Child(id: '1', name: 'Sabbir', avatar: '👦'),
    const Child(id: '2', name: 'Emma', avatar: '👧'),
    const Child(id: '3', name: 'Alex', avatar: '🧒'),
  ];

  final List<Emotion> _emotions = EmotionsData.getAllEmotions();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _onChildSelected(Child child) {
    setState(() {
      _selectedChildId = child.id;
      _nameController.text = child.name;
    });
  }

  void _onAddChild() {
    // TODO: Navigate to add child screen or show dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add child feature coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _generateStory() {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your child\'s name'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    if (_selectedEmotionId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select how they are feeling'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    // Navigate to story loading screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StoryLoadingScreen(
          childName: _nameController.text,
          emotion: _selectedEmotionId!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - (AppStyles.padding * 3)) / 2;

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
              // Header with back button and title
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
                    const Text(
                      'Home Input',
                      style: AppTextStyles.titleMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Child Selector (horizontal scrollable)
              SizedBox(
                height: 110,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppStyles.padding,
                  ),
                  itemCount: _children.length + 1, // +1 for Add button
                  itemBuilder: (context, index) {
                    if (index == _children.length) {
                      return AddChildButton(onTap: _onAddChild);
                    }
                    final child = _children[index];
                    return ChildProfile(
                      name: child.name,
                      avatar: child.avatar,
                      isSelected: _selectedChildId == child.id,
                      onTap: () => _onChildSelected(child),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppStyles.spacingLarge),
              // Main content card
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppStyles.padding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      const Text(
                        'Stories of Life',
                        style: AppTextStyles.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Create magical bedtime stories',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: AppStyles.spacingLarge),
                      // Child's Name Input
                      const Text(
                        'Child\'s Name',
                        style: AppTextStyles.bodyLarge,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'Enter your child\'s name',
                          hintStyle: TextStyle(
                            color: AppColors.textLight,
                          ),
                          filled: true,
                          fillColor: AppColors.cardBackground,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              AppStyles.borderRadius,
                            ),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: AppStyles.padding,
                            vertical: AppStyles.padding,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppStyles.spacingLarge),
                      // Emotion Selection
                      const Text(
                        'How are they feeling today?',
                        style: AppTextStyles.bodyLarge,
                      ),
                      const SizedBox(height: AppStyles.spacing),
                      // Emotion Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: AppStyles.spacing,
                          mainAxisSpacing: AppStyles.spacing,
                          childAspectRatio: 1.0,
                        ),
                        itemCount: _emotions.length,
                        itemBuilder: (context, index) {
                          final emotion = _emotions[index];
                          return EmotionCard(
                            emotion: emotion,
                            isSelected: _selectedEmotionId == emotion.id,
                            onTap: () {
                              setState(() {
                                _selectedEmotionId = emotion.id;
                              });
                            },
                          );
                        },
                      ),
                      const SizedBox(height: AppStyles.spacingLarge),
                      // Generate Button
                      SizedBox(
                        width: double.infinity,
                        child: InkWell(
                          onTap: _generateStory,
                          borderRadius: BorderRadius.circular(
                            AppStyles.borderRadius,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.primaryPurple,
                                  AppColors.primaryPurpleDark,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(
                                AppStyles.borderRadius,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryPurple.withOpacity(0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            child: const Center(
                              child: Text(
                                'Generate Today\'s Story',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).padding.bottom +
                            AppStyles.spacing,
                      ),
                    ],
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
