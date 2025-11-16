import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import 'home_input_screen.dart';

class StoryTimeScreen extends StatelessWidget {
  final String childName;
  final String emotion;

  const StoryTimeScreen({
    super.key,
    required this.childName,
    required this.emotion,
  });

  String _getStoryTitle() {
    switch (emotion) {
      case 'happy':
        return 'The Cloud That Learned to Smile';
      case 'sad':
        return 'The Cloud That Learned to Smile';
      case 'curious':
        return 'The Curious Little Explorer';
      case 'excited':
        return 'The Star That Shined Brightest';
      case 'tired':
        return 'The Moon\'s Peaceful Journey';
      default:
        return 'A Magical Story';
    }
  }

  String _getStoryText() {
    switch (emotion) {
      case 'sad':
        return '''High above the world, there floated a small cloud named Nimbus. Today, Nimbus felt a little sad, just like $childName sometimes does.

Nimbus drifted across the sky, feeling gray and heavy. But then, something magical happened. A gentle breeze whispered, "Every cloud has a silver lining, dear friend."

$childName appeared below, looking up at the sky. "Hello, little cloud," $childName called out. "I understand how you feel. I feel that way sometimes too."

Nimbus realized that $childName understood exactly how it felt. And in that moment of connection, something wonderful happened - a beautiful rainbow began to form.

The rainbow reminded both Nimbus and $childName that after every sad moment, there's always something beautiful waiting to appear. Feelings come and go like clouds in the sky, and that's perfectly okay.

Goodnight, sweet $childName. Remember, you're never alone in how you feel. 💙''';
      case 'happy':
        return '''Once upon a time, there was a bright, sunny day just perfect for $childName. The sun smiled down, and all the flowers danced in the gentle breeze.

$childName felt so happy that even the birds started singing a special song just for them. The whole world seemed to celebrate this wonderful feeling of joy.

As $childName skipped through the meadow, they discovered a magical garden where every flower bloomed in brilliant colors. The butterflies came to dance, and the bees hummed a happy tune.

"Today is the most wonderful day!" exclaimed $childName, and the whole world seemed to agree. The clouds formed shapes of hearts, and the rainbow appeared just to say hello.

Remember, $childName, happiness is a gift you carry with you always. Share it with others, and watch it grow! 💙''';
      case 'curious':
        return '''$childName was always curious about the world around them. One day, they discovered a mysterious door that appeared in their garden.

"What could be behind this door?" wondered $childName. With a heart full of curiosity, they gently pushed it open.

Inside, they found a magical library where books could talk and stories came to life. Each book had a story waiting to be discovered, and $childName's curiosity led them on amazing adventures.

The wise old owl librarian smiled and said, "Curiosity is the key to endless wonder, dear $childName. Never stop asking questions!"

And so, $childName learned that being curious opens doors to magical worlds and wonderful discoveries. 💙''';
      case 'excited':
        return '''$childName woke up feeling so excited! Today was going to be the most amazing day ever. The stars twinkled extra bright, and the sun seemed to shine just for them.

"Today is full of possibilities!" cheered $childName as they jumped out of bed. Every moment felt like a new adventure waiting to happen.

The whole day was filled with wonderful surprises - a rainbow appeared, butterflies danced, and even the clouds formed shapes of exciting things to come.

$childName's excitement was contagious! Everyone around them felt the joy and wonder of this special day. The world was full of magic and adventure.

Remember, $childName, excitement makes every day feel like a celebration. Keep that sparkle in your heart! 💙''';
      case 'tired':
        return '''After a long day of adventures, $childName felt tired and ready for rest. The moon began to rise, painting the sky with soft, gentle colors.

The stars twinkled softly, as if whispering, "It's time to rest, dear $childName. Tomorrow holds new adventures."

$childName snuggled into their cozy bed, feeling the gentle embrace of the night. The moon smiled down, and the night breeze sang a lullaby.

As $childName drifted off to sleep, they knew that rest was a gift that would make tomorrow even more wonderful. The world was quiet and peaceful, ready for dreams.

Goodnight, sweet $childName. Rest well, and wake up refreshed for new adventures tomorrow. 💙''';
      default:
        return '''Once upon a time, there was a wonderful day for $childName. The world was full of magic and wonder, waiting to be discovered.

$childName's journey was just beginning, and every moment held the promise of something special. The stars twinkled, the flowers bloomed, and the world smiled.

Remember, $childName, you are the hero of your own story, and every day is a new chapter full of possibilities. 💙''';
    }
  }

  String _getEmotionLabel() {
    switch (emotion) {
      case 'happy':
        return 'happy';
      case 'sad':
        return 'sad';
      case 'curious':
        return 'curious';
      case 'excited':
        return 'excited';
      case 'tired':
        return 'tired';
      default:
        return 'magical';
    }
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
                    const Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.auto_awesome, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Story Time',
                            style: AppTextStyles.titleMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the back button
                  ],
                ),
              ),
              // Content
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Story Image
                      Container(
                        margin: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            height: 250,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.blue.shade900,
                                  Colors.blue.shade700,
                                  Colors.blue.shade800,
                                ],
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.auto_stories,
                                size: 80,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Story Card
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Story Title
                            Text(
                              _getStoryTitle(),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4A2C5A),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Subtitle
                            Text(
                              'A ${_getEmotionLabel()} story for $childName',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade600,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            const SizedBox(height: 24),
                            // Story Text
                            Text(
                              _getStoryText(),
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.6,
                                color: Color(0xFF4A2C5A),
                              ),
                            ),
                            const SizedBox(height: 24),
                            // Star Icons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.star, color: Colors.yellow.shade400, size: 24),
                                const SizedBox(width: 12),
                                Icon(Icons.star, color: Colors.purple.shade300, size: 24),
                                const SizedBox(width: 12),
                                Icon(Icons.star, color: Colors.teal.shade300, size: 24),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Action Buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            // Save Story Button
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFFE8D5FF),
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Story saved!'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                      icon: const Icon(Icons.add_box, color: Color(0xFF9B6ED8)),
                                      label: const Text(
                                        'Save Story',
                                        style: TextStyle(
                                          color: Color(0xFF9B6ED8),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(right: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      shape: BoxShape.circle,
                                    ),
                                    child: IconButton(
                                      icon: const Icon(Icons.share, color: Color(0xFF9B6ED8)),
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Sharing story...'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Generate Another Story Button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const HomeInputScreen(),
                                    ),
                                    (route) => false,
                                  );
                                },
                                icon: const Icon(Icons.refresh, color: Colors.white),
                                label: const Text(
                                  'Generate Another Story',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF9B6ED8),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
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

