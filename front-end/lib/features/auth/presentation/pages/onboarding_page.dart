import 'package:flutter/material.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../widgets/onboarding_page_view.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final newIndex = _controller.page?.round() ?? 0;
      if (newIndex != activeIndex) {
        setState(() => activeIndex = newIndex);
      }
    });
  }
  void _goToPage(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
  void _nextPage() {
    if (_controller.page! < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  void _skip() {
    context.pushReplacement(LoginPage());
  }

  void _getStarted() {
    context.pushReplacement(LoginPage());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          OnboardingPageView(
            key: ValueKey('page-0-$activeIndex'),
            image: Res.pageView1(context),
            text: 'Welcome to EventSphere we are excited to have you onboard.',
            activeIndex: activeIndex,
            onNext: _nextPage,
            onSkip: _skip,
            onPageSelect: _goToPage,
            pageIndex: 0,
          ),
          OnboardingPageView(
            key: ValueKey('page-0-$activeIndex'),
            image: Res.pageView2(context),
            text: 'Here you can create, manage, and enjoy events globally.',
            activeIndex: activeIndex,
            onNext: _nextPage,
            onSkip: _skip,
            onPageSelect: _goToPage,
            pageIndex: 1,
          ),
          OnboardingPageView(
            key: ValueKey('page-0-$activeIndex'),
            image: Res.pageView3(context),
            text: "Now let's start your\njourney with us.",
            activeIndex: activeIndex,
            isLast: true,
            onGetStarted: _getStarted,
            onPageSelect: _goToPage,
            pageIndex: 2,
          ),
        ],
      ),
    );
  }
}
