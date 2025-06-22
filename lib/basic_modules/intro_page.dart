import 'package:flutter/material.dart'; // Core Flutter UI widgets
import 'package:smooth_page_indicator/smooth_page_indicator.dart'; // For animated page indicator dots
import 'login_page.dart'; // Import your login page to navigate later

// This screen shows a 3-page intro/welcome slider before navigating to login
class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  final PageController _controller = PageController(); // Controls page swipes
  bool onLastPage = false; // Tracks if the user is on the last intro page

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack( // Stack allows you to layer widgets (slides + buttons)
        children: [
          // ---------- 1. PageView for swipeable intro slides ----------
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              // Set flag true if on the last page (index 2)
              setState(() {
                onLastPage = index == 2;
              });
            },
            children: [
              // Build first intro page
              buildPage(
                imagePath: 'assets/images/login_signup/intro1.jpg',
                title: 'Welcome to REELORA',
                description: 'Stream top-rated and trending movies anywhere.',
              ),
              // Build second intro page
              buildPage(
                imagePath: 'assets/images/login_signup/intro2.jpg',
                title: 'Unlimited Entertainment',
                description: 'No ads. No limits. Just endless entertainment.',
              ),
              // Build third (last) intro page
              buildPage(
                imagePath: 'assets/images/login_signup/intro3.jpg',
                title: 'Start Your Journey',
                description: 'Get started and enjoy your favorite content now!',
              ),
            ],
          ),

          // ---------- 2. Bottom content (dots + button) ----------
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              children: [
                // Smooth animated dots that show current page
                SmoothPageIndicator(
                  controller: _controller,
                  count: 3,
                  effect: ExpandingDotsEffect(
                    activeDotColor: const Color.fromARGB(255, 32, 115, 239),
                    dotHeight: 10,
                    dotWidth: 10,
                  ),
                ),
                const SizedBox(height: 30), // Spacing before button

                // ---------- Conditional Button ----------
                if (onLastPage)
                  // Show "Get Started" button if on last page
                  TextButton(
                    onPressed: () {
                      // Navigate to LoginPage and remove IntroPage from history
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => LoginPage()),
                      );
                    },
                    child: const Text(
                      'Get Started',
                      style: TextStyle(fontSize: 18, color: Colors.white70),
                    ),
                  )
                else
                  // Show "Next" button to go to the next page
                  TextButton(
                    onPressed: () {
                      _controller.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Text(
                      'Next',
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // ---------- Helper function to build each intro slide ----------
  Widget buildPage({
    required String imagePath,
    required String title,
    required String description,
  }) {
    return Container(
      decoration: BoxDecoration(
        // Set background image for the page
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover, // Cover the full screen
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(30), // Padding for the text content
        decoration: BoxDecoration(
          // Dark gradient from bottom to top for text visibility
          gradient: LinearGradient(
            colors: [Colors.black87, Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomLeft, // Position text at bottom-left
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end, // Push to bottom
            crossAxisAlignment: CrossAxisAlignment.start, // Align left
            children: [
              // Title text
              Text(
                title,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12), // Space between title and description

              // Description text
              Text(
                description,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 100), // Space at the bottom
            ],
          ),
        ),
      ),
    );
  }
}
