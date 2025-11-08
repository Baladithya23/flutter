import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class FeedbackPage extends StatefulWidget {
  final String subjectName;

  const FeedbackPage({
    super.key,
    required this.subjectName,
  });

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage>
    with TickerProviderStateMixin {
  final _feedbackController = TextEditingController();
  double _rating = 0;
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;
  
  // Questions with answers
  final Map<int, int?> _questionAnswers = {};
  late List<AnimationController> _questionAnimationControllers;
  late List<Animation<double>> _questionFadeAnimations;
  late List<Animation<Offset>> _questionSlideAnimations;
  
  // 5 questions
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'How clear was the instructor\'s explanation?',
      'icon': Icons.volume_up,
    },
    {
      'question': 'How engaging were the class sessions?',
      'icon': Icons.group,
    },
    {
      'question': 'How helpful were the study materials?',
      'icon': Icons.menu_book,
    },
    {
      'question': 'How well did the course meet your expectations?',
      'icon': Icons.flag,
    },
    {
      'question': 'How likely are you to recommend this course?',
      'icon': Icons.recommend,
    },
  ];

  @override
  void initState() {
    super.initState();
    
    // Initialize question answers
    for (int i = 0; i < _questions.length; i++) {
      _questionAnswers[i] = null;
    }
    
    // Bounce animation for submit button
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(
        parent: _bounceController,
        curve: Curves.elasticOut,
      ),
    );
    
    // Initialize question animations
    _questionAnimationControllers = List.generate(
      _questions.length,
      (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      ),
    );
    
    _questionFadeAnimations = _questionAnimationControllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: controller,
          curve: Curves.easeIn,
        ),
      );
    }).toList();
    
    _questionSlideAnimations = _questionAnimationControllers.map((controller) {
      return Tween<Offset>(
        begin: const Offset(0.3, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: controller,
          curve: Curves.easeOutCubic,
        ),
      );
    }).toList();
    
    // Start animations with delay
    for (int i = 0; i < _questionAnimationControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 100 * (i + 1)), () {
        if (mounted) {
          _questionAnimationControllers[i].forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _feedbackController.dispose();
    for (var controller in _questionAnimationControllers) {
      controller.dispose();
    }
    super.dispose();
  }
  
  void _selectAnswer(int questionIndex, int answer) {
    setState(() {
      _questionAnswers[questionIndex] = answer;
    });
  }

  void _handleSubmit() {
    // Validate rating
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please provide a rating'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    
    // Validate all questions are answered
    for (int i = 0; i < _questions.length; i++) {
      if (_questionAnswers[i] == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please answer question ${i + 1}'),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }
    }

    if (_feedbackController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your feedback'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Bounce animation
    _bounceController.forward().then((_) {
      _bounceController.reverse();
    });

    // Show success message
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Feedback submitted successfully!'),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );

      // Clear form and navigate back after a delay
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        _feedbackController.clear();
        setState(() {
          _rating = 0;
          for (int i = 0; i < _questions.length; i++) {
            _questionAnswers[i] = null;
          }
        });
        Navigator.pop(context);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
      appBar: AppBar(
        title: Text(
          widget.subjectName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.lightBlue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Subject title card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.lightBlue.shade100,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.school,
                    size: 50,
                    color: Colors.lightBlue.shade700,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.subjectName,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.lightBlue.shade900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Share your feedback',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Rating section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.lightBlue.shade100,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Rate your experience',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.lightBlue.shade900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  RatingBar.builder(
                    initialRating: _rating,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: false,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 8.0),
                    itemBuilder: (context, _) => Icon(
                      Icons.star,
                      color: Colors.amber.shade400,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        _rating = rating;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _rating == 0
                        ? 'Tap to rate'
                        : '${_rating.toStringAsFixed(0)} ${_rating == 1 ? 'star' : 'stars'}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Questions section
            ...List.generate(_questions.length, (index) {
              return _buildQuestionCard(index);
            }),
            const SizedBox(height: 24),
            // Feedback text field
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.lightBlue.shade100,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: _feedbackController,
                maxLines: 8,
                decoration: InputDecoration(
                  hintText: 'Write your feedback here...',
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(16),
                ),
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 32),
            // Submit button
            ScaleTransition(
              scale: _bounceAnimation,
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _handleSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue.shade700,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 8,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.send, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Submit Feedback',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildQuestionCard(int questionIndex) {
    final question = _questions[questionIndex];
    final selectedAnswer = _questionAnswers[questionIndex];
    
    return FadeTransition(
      opacity: _questionFadeAnimations[questionIndex],
      child: SlideTransition(
        position: _questionSlideAnimations[questionIndex],
        child: Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.lightBlue.shade100,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      question['icon'],
                      color: Colors.lightBlue.shade700,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${questionIndex + 1}. ${question['question']}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.lightBlue.shade900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, (optionIndex) {
                  final optionValue = optionIndex + 1;
                  final isSelected = selectedAnswer == optionValue;
                  
                  return GestureDetector(
                    onTap: () => _selectAnswer(questionIndex, optionValue),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.lightBlue.shade700
                            : Colors.lightBlue.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? Colors.lightBlue.shade700
                              : Colors.lightBlue.shade200,
                          width: isSelected ? 3 : 2,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: Colors.lightBlue.shade300,
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                ),
                              ]
                            : [],
                      ),
                      child: Center(
                        child: Text(
                          optionValue.toString(),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? Colors.white
                                : Colors.lightBlue.shade700,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

