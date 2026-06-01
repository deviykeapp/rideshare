import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ride Easy Onboarding',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E3E62),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _videoController;
  bool _videoInitialized = false;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }

  void _initializeVideoPlayer() {
    _videoController = VideoPlayerController.asset('videos/car.mp4')
      ..initialize().then((_) {
        setState(() {
          _videoInitialized = true;
        });
        _videoController.play();
        _videoController.setVolume(0.0);
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Full-screen Video Background (Fit to Cover)
          if (_videoInitialized)
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _videoController.value.size.width,
                  height: _videoController.value.size.height,
                  child: VideoPlayer(_videoController),
                ),
              ),
            )
          else
            // High-fidelity fallback / loading background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0F2027),
                    Color(0xFF203A43),
                    Color(0xFF2C5364),
                  ],
                ),
              ),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white70),
              ),
            ),

          Positioned(
            top: 40,
            right: 20,
            child: FadeInRight(
              delay: Duration(seconds: 7),
              child: TextButton(
                onPressed: () {
                  _pageController.animateToPage(
                    2,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOutCubic,
                  );
                },
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: FadeIn(
              delay: Duration(seconds: 7),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black26,
                      Colors.black54,
                      Colors.black,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 4. Onboarding Swipable Pages
          Positioned.fill(
            child: FadeInUp(
              delay: Duration(seconds: 7),
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {},
                children: [
                  _buildBMWOnboardingPage(screenSize),
                  _buildBookingPage(screenSize),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Page 2: BMW Screen matching the screenshot
  Widget _buildBMWOnboardingPage(Size size) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Main Title
                const Text(
                  'Freedom to drive,\nmade easy',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.5,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 16),

                // Detailed Subtitle
                const Text(
                  'Experience effortless mobility with simple, flexible driving freedom anytime, anywhere you go.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xB3FFFFFF),
                    height: 1.45,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 35),

                // Page Indicators (3 dots)
                Row(
                  children: [
                    _buildPageIndicatorDot(false),
                    _buildPageIndicatorDot(
                      true,
                    ), // Dot 2 is active (BMW screen)
                    _buildPageIndicatorDot(false),
                  ],
                ),
                const SizedBox(height: 30),

                // "Get Start" Deep Blue Pill Button
                InkWell(
                  onTap: () {
                    _pageController.animateToPage(
                      2,
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeInOutCubic,
                    );
                  },
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 18.0),
                    decoration: BoxDecoration(
                      color: const Color(0xE61F3F5F),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: const Color(0x26FFFFFF),
                        width: 1.0,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x4D1F3F5F),
                          blurRadius: 15,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Text(
                      'Get Start',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Page 3: Let's Get Started Page
  Widget _buildBookingPage(Size size) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Ready to start your\nnext journey?',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.5,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Unlock your dream ride in seconds. Fully verified drivers, pristine cars, and immediate availability.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xB3FFFFFF),
                    height: 1.45,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 35),

                // Page Indicators (3 dots)
                Row(
                  children: [
                    _buildPageIndicatorDot(false),
                    _buildPageIndicatorDot(false),
                    _buildPageIndicatorDot(true), // Dot 3 is active
                  ],
                ),
                const SizedBox(height: 30),

                // Final Action Button
                InkWell(
                  onTap: () {
                    // Action on boarding completion
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Welcome to Ride Easy! Ready to explore.',
                        ),
                        backgroundColor: Color(0xFF2980B9),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 18.0),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2980B9), Color(0xFF1B4F72)],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x592980B9),
                          blurRadius: 15,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Text(
                      'Let\'s Go',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Build Dots for page indicator matching style (circle vs rounded blue pill)
  Widget _buildPageIndicatorDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 6.0),
      height: 8.0,
      width: isActive ? 24.0 : 8.0,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF2980B9) : const Color(0x66FFFFFF),
        borderRadius: BorderRadius.circular(4.0),
      ),
    );
  }
}
