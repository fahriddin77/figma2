import 'package:figma2/features/auth/view/auth_page.dart';
import 'package:figma2/features/onboarding/onboarding_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: const OnboardingView(),
    );
  }
}

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  static const List<Map<String, String>> _pages = [
    {
      'image': 'assets/images/3.png',
      'title': 'Amazing Deals & Offers',
      'desc': 'Find deals that are cheaper than local supermarket discount, and cash backs.',
      'btn': 'Next',
    },
    {
      'image': 'assets/images/2.png',
      'title': 'Everyday Fresh & Healthy',
      'desc': 'Quickly search and select a wide range of products from everyday fresh and healthy grocers.',
      'btn': 'Next',
    },
    {
      'image': 'assets/images/8.png',
      'title': 'Deliver at Your Door',
      'desc': 'Safe and fast delivery for your valuable groceries at your door without any hustle.',
      'btn': "Let's Get Started",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, int>(
      builder: (context, page) {
        final data = _pages[page];
        return Scaffold(
          backgroundColor: const Color(0xFFFCE8E8),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Декоративные иконки вверху
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) =>
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                       
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("Basket",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 30),
                  Image.asset(data['image']!, height: 220),
                  const SizedBox(height: 30),
                  // Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == page ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == page ? Colors.black87 : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    )),
                  ),
                  const SizedBox(height: 20),
                  Text(data['title']!,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  Text(data['desc']!,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                    textAlign: TextAlign.center),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black87,
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () {
                      if (page < 2) {
                        context.read<OnboardingCubit>().next();
                      } else {
                        Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (_) => const AuthPage()));
                      }
                    },
                    child: Text(data['btn']!,
                      style: const TextStyle(color: Colors.white, fontSize: 18,
                        fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 16),
                  if (page < 2)
                    TextButton(
                      onPressed: () => Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const AuthPage())),
                      child: const Text("Skip",
                        style: TextStyle(color: Colors.grey)),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}