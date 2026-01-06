import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../students/presentation/pages/students_list_page.dart';
import '../../../revenue/presentation/pages/revenue_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';

/// Enhanced Main page with modern bottom navigation
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late List<AnimationController> _controllers;

  final List<Widget> _pages = [
    const DashboardPage(),
    const StudentsListPage(),
    const RevenuePage(),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      4,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 200),
        vsync: this,
      )..forward(),
    );
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onTabTapped(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
      });
      _controllers[index].forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: isDark 
                  ? AppColors.shadowDarkMode 
                  : AppColors.shadowMedium,
              blurRadius: 20,
              offset: const Offset(0, -5),
              spreadRadius: 0,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: _onTabTapped,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            backgroundColor: isDark ? AppColors.darkSurface : AppColors.pureWhite,
            selectedItemColor: isDark 
                ? AppColors.primaryBrownDark 
                : AppColors.primaryBrown,
            unselectedItemColor: isDark 
                ? AppColors.darkTextSecondary 
                : AppColors.darkGray,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            items: [
              _buildNavItem(
                Icons.dashboard_outlined,
                Icons.dashboard_rounded,
                'Dashboard',
                0,
              ),
              _buildNavItem(
                Icons.people_outlined,
                Icons.people_rounded,
                'Students',
                1,
              ),
              _buildNavItem(
                Icons.attach_money_outlined,
                Icons.attach_money_rounded,
                'Revenue',
                2,
              ),
              _buildNavItem(
                Icons.person_outlined,
                Icons.person_rounded,
                'Profile',
                3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
    IconData outlineIcon,
    IconData filledIcon,
    String label,
    int index,
  ) {
    final isSelected = _currentIndex == index;
    return BottomNavigationBarItem(
      icon: AnimatedBuilder(
        animation: _controllers[index],
        builder: (context, child) {
          return Transform.scale(
            scale: isSelected ? 1.1 : 1.0,
            child: Icon(
              isSelected ? filledIcon : outlineIcon,
              size: 24,
            ),
          );
        },
      ),
      label: label,
    );
  }
}
