import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:waitfree_tdm/core/theme/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: 'Wait from Home',
      description: 'Book your token and relax at home. We will notify you when your turn is near.',
      icon: Icons.home_work_rounded,
    ),
    OnboardingData(
      title: 'Discover Doctors',
      description: 'Find the best clinics and doctors in your area with real-time queue updates.',
      icon: Icons.person_search_rounded,
    ),
    OnboardingData(
      title: 'Seamless Check-in',
      description: 'Just scan the QR code at the clinic and the assistant will call you in.',
      icon: Icons.qr_code_scanner_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_pages[index].icon, size: 100, color: AppColors.primary),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          _pages[index].title,
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          _pages[index].description,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pages.length,
                        (index) => Container(
                          margin: const EdgeInsets.only(right: 5),
                          height: 10,
                          width: _currentPage == index ? 20 : 10,
                          decoration: BoxDecoration(
                            color: _currentPage == index ? AppColors.primary : Colors.grey[300],
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () => context.go('/login'),
                      child: const Text('Get Started'),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {
                         // Micro-animation / Screen for Doctor
                         showModalBottomSheet(
                           context: context,
                           builder: (context) => Container(
                             padding: const EdgeInsets.all(30),
                             child: Column(
                               mainAxisSize: MainAxisSize.min,
                               children: [
                                 const Icon(Icons.medical_services_rounded, size: 60, color: AppColors.primary),
                                 const SizedBox(height: 20),
                                 const Text('Are you a Doctor?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                 const SizedBox(height: 10),
                                 const Text('Manage your clinic, staff, and queues efficiently with WaitFree TDM.', textAlign: TextAlign.center),
                                 const SizedBox(height: 20),
                                 ElevatedButton(onPressed: () => context.go('/login'), child: const Text('Doctor Login')),
                               ],
                             ),
                           ),
                         );
                      },
                      child: const Text('Are you a doctor?', style: TextStyle(color: AppColors.primary)),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;

  OnboardingData({required this.title, required this.description, required this.icon});
}
