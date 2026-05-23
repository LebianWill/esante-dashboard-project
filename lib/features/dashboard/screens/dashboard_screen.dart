import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import '../widgets/alerts_section.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/daily_trend_section.dart';
import '../widgets/glucose_fab.dart';
import '../widgets/glucose_hero_card.dart';
import '../widgets/quick_actions_section.dart';
import '../widgets/top_app_bar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  int _currentNavIndex = 0;
  int _displayedGlucose = 0;

  // AnimationController kept for future animation extensions;
  // the count-up itself uses a simple async loop for simplicity.
  late AnimationController _glucoseController;

  @override
  void initState() {
    super.initState();
    _glucoseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _animateGlucose();
  }

  Future<void> _animateGlucose() async {
    const target = 104;
    const steps = 52; // increments of 2
    const stepDuration = Duration(milliseconds: 15);
    for (int i = 0; i <= steps; i++) {
      await Future.delayed(stepDuration);
      if (!mounted) return;
      setState(() => _displayedGlucose = (i * 2).clamp(0, target));
    }
  }

  @override
  void dispose() {
    _glucoseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Column(
          children: [
            const TopAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 96),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlucoseHeroCard(glucoseValue: _displayedGlucose),
                    const SizedBox(height: 24),
                    const QuickActionsSection(),
                    const SizedBox(height: 24),
                    const DailyTrendSection(),
                    const SizedBox(height: 24),
                    const AlertsSection(),
                    const SizedBox(height: 24),
                    Center(
                      child: Text(
                        'Last synced: 2 mins ago',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.outline,
                          height: 1.33,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: _currentNavIndex,
          onTap: (i) => setState(() => _currentNavIndex = i),
        ),
        floatingActionButton: const GlucoseFab(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      ),
    );
  }
}