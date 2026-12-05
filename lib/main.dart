import 'package:flutter/material.dart';

// Experiment Imports
import 'exp1a.dart';
import 'exp1b.dart';
import 'exp2a.dart';
import 'exp2b.dart';
import 'exp3a.dart';
import 'exp3b.dart';
import 'exp4a.dart';
import 'exp4b.dart';
import 'exp5a.dart';
import 'exp5b.dart';
import 'exp6a.dart';
import 'exp6b.dart';
import 'exp7a.dart';
import 'exp7b.dart';
import 'exp8a.dart';
import 'exp8b.dart';

// Mandatory Entrypoint Function
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab Experiments',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0288D1),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const ExperimentMenu(),
    );
  }
}

class ExperimentMenu extends StatelessWidget {
  const ExperimentMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ExperimentItem> experiments = [
      ExperimentItem(
        tag: 'Exp 1(a)',
        title: 'Flutter & Dart SDK Setup',
        icon: Icons.developer_mode_rounded,
        color: const Color(0xFF0284C7),
        page: const Exp1AScreen(),
      ),
      ExperimentItem(
        tag: 'Exp 1(b)',
        title: 'Dart Language Basics',
        icon: Icons.code_rounded,
        color: const Color(0xFF0F172A),
        page: const Exp1BScreen(),
      ),
      ExperimentItem(
        tag: 'Exp 2(a)',
        title: 'Flutter Widgets',
        icon: Icons.widgets_rounded,
        color: const Color(0xFF00897B),
        page: const Exp2A(),
      ),
      ExperimentItem(
        tag: 'Exp 2(b)',
        title: 'Layouts Architecture',
        icon: Icons.view_quilt_rounded,
        color: const Color(0xFF3949AB),
        page: const Exp2B(),
      ),
      ExperimentItem(
        tag: 'Exp 3(a)',
        title: 'Responsive UI Design',
        icon: Icons.aspect_ratio_rounded,
        color: const Color(0xFFD81B60),
        page: const Exp3A(),
      ),
      ExperimentItem(
        tag: 'Exp 3(b)',
        title: 'Media Queries',
        icon: Icons.screen_search_desktop_rounded,
        color: const Color(0xFF8E24AA),
        page: const Exp3B(),
      ),
      ExperimentItem(
        tag: 'Exp 4(a)',
        title: 'Navigator Navigation',
        icon: Icons.alt_route_rounded,
        color: const Color(0xFFFB8C00),
        page: const Exp4A(),
      ),
      ExperimentItem(
        tag: 'Exp 4(b)',
        title: 'Named Routes',
        icon: Icons.route_rounded,
        color: const Color(0xFFE53935),
        page: const Exp4BHome(),
      ),
      ExperimentItem(
        tag: 'Exp 5(a)',
        title: 'Stateful vs Stateless',
        icon: Icons.difference_rounded,
        color: const Color(0xFF1E88E5),
        page: const Exp5A(),
      ),
      ExperimentItem(
        tag: 'Exp 5(b)',
        title: 'State Management',
        icon: Icons.sync_rounded,
        color: const Color(0xFF43A047),
        page: const Exp5B(),
      ),
      ExperimentItem(
        tag: 'Exp 6(a)',
        title: 'Custom UI Widgets',
        icon: Icons.dashboard_customize_rounded,
        color: const Color(0xFF5C6BC0),
        page: const Exp6AScreen(),
      ),
      ExperimentItem(
        tag: 'Exp 6(b)',
        title: 'Themes & Custom Styles',
        icon: Icons.palette_rounded,
        color: const Color(0xFF009688),
        page: const Exp6BScreen(),
      ),
      ExperimentItem(
        tag: 'Exp 7(a)',
        title: 'Form Input Fields',
        icon: Icons.assignment_rounded,
        color: const Color(0xFF0F172A),
        page: const Exp7AScreen(),
      ),
      ExperimentItem(
        tag: 'Exp 7(b)',
        title: 'Form Validation & Errors',
        icon: Icons.verified_user_rounded,
        color: const Color(0xFF0284C7),
        page: const Exp7BScreen(),
      ),
      ExperimentItem(
        tag: 'Exp 8(a)',
        title: 'UI Animations (Love Letter)',
        icon: Icons.auto_awesome_rounded,
        color: const Color(0xFF7C3AED),
        page: const Exp8AScreen(),
      ),
      ExperimentItem(
        tag: 'Exp 8(b)',
        title: 'Fade & Slide Animations',
        icon: Icons.animation_rounded,
        color: const Color(0xFFDB2777),
        page: const Exp8BScreen(),
      ),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 50.0,
            floating: false,
            pinned: true,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: const Text(
                'Rakshitha Lab Experiments',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0288D1), Color(0xFF01579B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final exp = experiments[index];
                  return _buildProfessionalTile(context, exp);
                },
                childCount: experiments.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalTile(BuildContext context, ExperimentItem exp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => exp.page),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: exp.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    exp.icon,
                    color: exp.color,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: exp.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          exp.tag,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: exp.color,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        exp.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ExperimentItem {
  final String tag;
  final String title;
  final IconData icon;
  final Color color;
  final Widget page;

  ExperimentItem({
    required this.tag,
    required this.title,
    required this.icon,
    required this.color,
    required this.page,
  });
}