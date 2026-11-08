import 'package:elearning_mobile/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.paperLine)),
        ),
        child: NavigationBar(
          height: 80,
          elevation: 0,
          backgroundColor: AppColors.paper,
          surfaceTintColor: Colors.transparent,
          indicatorColor: Color.alphaBlend(
            AppColors.ink.withValues(alpha: 0.08),
            AppColors.paper,
          ),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  )
                : const TextStyle(fontSize: 12, color: AppColors.inkSoft),
          ),
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: AppColors.inkSoft),
              selectedIcon: Icon(Icons.home_outlined, color: AppColors.ink),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline, color: AppColors.inkSoft),
              selectedIcon: Icon(Icons.person_outline, color: AppColors.ink),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
