import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../logic/auth_logic.dart';
import '../dashboard/dashboard_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int index = 0;

  final pages = const [
    _OnboardingPage(
      title: "Set Your Goals",
      subtitle: "Define what you want to achieve",
      lottie: "lib/assets/lottie/onboarding.json",
    ),
    _OnboardingPage(
      title: "Track Progress",
      subtitle: "Visualize daily & weekly growth",
      lottie: "lib/assets/lottie/empty_state.json",
    ),
    _OnboardingPage(
      title: "Stay Consistent",
      subtitle: "Build streaks & habits 🔥",
      lottie: "lib/assets/lottie/goal_success.json",
    ),
  ];

  Future<void> finish() async {
    await AuthLogic.setOnboardingDone();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (i) => setState(() => index = i),
              children: pages,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${index + 1} / ${pages.length}"),
                ElevatedButton(
                  onPressed: index == pages.length - 1
                      ? finish
                      : () => _controller.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOut,
                          ),
                  child:
                      Text(index == pages.length - 1 ? "Get Started" : "Next"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

