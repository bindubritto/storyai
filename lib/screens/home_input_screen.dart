import 'package:flutter/material.dart';
import '../widgets/dotted_pattern_painter.dart';
import '../widgets/emotion_button.dart';
import 'story_loading_screen.dart';

class HomeInputScreen extends StatefulWidget {
  const HomeInputScreen({super.key});

  @override
  State<HomeInputScreen> createState() => _HomeInputScreenState();
}

class _HomeInputScreenState extends State<HomeInputScreen> {
  final TextEditingController _nameController = TextEditingController();
  String? _selectedEmotion;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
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
    if (_selectedEmotion == null) {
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
          emotion: _selectedEmotion!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Home Input',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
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
                padding: const EdgeInsets.all(28.0),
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
                        size: 40,
                      ),
                    ),
                    Positioned(
                      top: -10,
                      right: -10,
                      child: Icon(
                        Icons.cloud,
                        color: Colors.lightBlue.shade200,
                        size: 40,
                      ),
                    ),
                    // Main content
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 8),
                        // Title
                        const Text(
                          'Stories of Life',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4A2C5A), // Dark purple
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Create magical bedtime stories',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF7A5A8A), // Lighter purple
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Child's Name Input
                        const Text(
                          'Child\'s Name',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4A2C5A),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            hintText: 'Enter your child\'s name',
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Emotion Selection
                        const Text(
                          'How are they feeling today?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4A2C5A),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            EmotionButton(
                              label: 'Happy',
                              icon: Icons.wb_sunny,
                              color: Colors.yellow,
                              isSelected: _selectedEmotion == 'happy',
                              onTap: () {
                                setState(() {
                                  _selectedEmotion = 'happy';
                                });
                              },
                            ),
                            EmotionButton(
                              label: 'Sad',
                              icon: Icons.cloud,
                              color: Colors.lightBlue,
                              isSelected: _selectedEmotion == 'sad',
                              onTap: () {
                                setState(() {
                                  _selectedEmotion = 'sad';
                                });
                              },
                            ),
                            EmotionButton(
                              label: 'Curious',
                              icon: Icons.search,
                              color: Colors.purple,
                              isSelected: _selectedEmotion == 'curious',
                              onTap: () {
                                setState(() {
                                  _selectedEmotion = 'curious';
                                });
                              },
                            ),
                            EmotionButton(
                              label: 'Excited',
                              icon: Icons.star,
                              color: Colors.pink,
                              isSelected: _selectedEmotion == 'excited',
                              onTap: () {
                                setState(() {
                                  _selectedEmotion = 'excited';
                                });
                              },
                            ),
                            EmotionButton(
                              label: 'Tired',
                              icon: Icons.nightlight_round,
                              color: Colors.purple.shade300,
                              isSelected: _selectedEmotion == 'tired',
                              onTap: () {
                                setState(() {
                                  _selectedEmotion = 'tired';
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                        // Generate Button
                        SizedBox(
                          width: double.infinity,
                          child: InkWell(
                            onTap: _generateStory,
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF9B6ED8), // Purple
                                    Color(0xFF7B4FC8), // Darker purple
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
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

