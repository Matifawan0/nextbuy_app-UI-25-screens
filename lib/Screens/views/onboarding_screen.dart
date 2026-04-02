import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_buy/app/modules/home/controllers/home_controller.dart';
import 'package:next_buy/Screens/home.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  int currentIndex = 0;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _goToPreviousPage() {
    if (currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    // SafeArea ensures no content is hidden by notches or status bar
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: LayoutBuilder(
          builder: (context, constraints) {
            double screenHeight = constraints.maxHeight;
            double screenWidth = constraints.maxWidth;

            return Column(
              children: [
                CustomAppBarWidget(
                  backButton: currentIndex > 0,
                  updateCallback: _goToPreviousPage,
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: contents.length,
                    onPageChanged: (int index) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                    itemBuilder: (_, i) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: screenHeight * 0.05),
                            // Image Section
                            Center(
                              child: Image.asset(
                                contents[i].image,
                                height: screenHeight * 0.35,
                                fit: BoxFit.contain,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.03),
                            // Title Section
                            Text(
                              contents[i].title,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: screenWidth * 0.07,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: screenHeight * 0.015),
                            // Description Section
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                contents[i].description,
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: screenWidth * 0.045,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                // Dots indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    contents.length,
                    (index) => buildDots(index, context),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),
                // Continue / Get Started button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
                  child: SizedBox(
                    width: double.infinity,
                    height: screenHeight * 0.07,
                    child: ElevatedButton(
                      onPressed: () {
                        if (currentIndex == contents.length - 1) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => Home(
                                homeController: Get.find<HomeController>(),
                              ),
                            ),
                          );
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        currentIndex == contents.length - 1
                            ? 'Get Started'
                            : 'Continue',
                        style: TextStyle(
                          fontSize: screenWidth * 0.045,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),
              ],
            );
          },
        ),
      ),
    );
  }

  // Dot indicators
  Container buildDots(int index, BuildContext context) {
    return Container(
      height: 8,
      width: index == currentIndex ? 12 : 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: currentIndex == index
            ? Colors.black
            : const Color.fromARGB(255, 43, 172, 0),
      ),
    );
  }
}

// Onboarding content model
class UnboardingContent {
  final String title;
  final String image;
  final String description;

  UnboardingContent({
    required this.title,
    required this.image,
    required this.description,
  });
}

// Onboarding contents
List<UnboardingContent> contents = [
  UnboardingContent(
    title: 'Easy Shopping',
    image: 'assets/images/onboding1.png',
    description: 'Enjoy a seamless shopping experience with exclusive deals.',
  ),
  UnboardingContent(
    title: 'Wide Range',
    image: 'assets/images/z.png',
    description: 'Shop effortlessly with a wide selection of products.',
  ),
  UnboardingContent(
    title: 'Best Prices',
    image: 'assets/images/on1.png',
    description:
        'Get premium products at unbeatable prices with every purchase.',
  ),
];

// Custom AppBar
class CustomAppBarWidget extends StatelessWidget {
  final bool backButton;
  final VoidCallback updateCallback;

  const CustomAppBarWidget({
    super.key,
    required this.backButton,
    required this.updateCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (backButton)
              CircleAvatar(
                backgroundColor: Colors.black,
                radius: 19,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                  onPressed: updateCallback,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
