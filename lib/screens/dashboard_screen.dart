import 'package:flutter/material.dart';
import '../responsive/responsive_layout.dart';
import '../widgets/side_menu.dart';
import '../widgets/header.dart';
import '../widgets/banner_widget.dart';
import '../widgets/project_card.dart';
import '../widgets/top_creators.dart';
import '../widgets/performance_chart.dart';
import '../widgets/right_panel.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      drawer: ResponsiveLayout.isDesktop(context)
          ? null
          : const Drawer(child: SafeArea(child: SideMenu())),
      body: SafeArea(
        child: ResponsiveLayout(
          mobileBody: const MobileDashboard(),
          tabletBody: const TabletDashboard(),
          desktopBody: const DesktopDashboard(),
        ),
      ),
    );
  }
}

class DesktopDashboard extends StatelessWidget {
  const DesktopDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(flex: 2, child: SideMenu()),
        Expanded(
          flex: 7,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Header(),
                const SizedBox(height: 16),
                const BannerWidget(),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth > 800) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: const ProjectsSection()),
                          const SizedBox(width: 16),
                          Expanded(flex: 2, child: const TopCreators()),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          const ProjectsSection(),
                          const SizedBox(height: 16),
                          const TopCreators(),
                        ],
                      );
                    }
                  },
                ),
                const SizedBox(height: 16),
                const PerformanceChart(),
              ],
            ),
          ),
        ),
        const Expanded(flex: 3, child: RightPanel()),
      ],
    );
  }
}

class TabletDashboard extends StatelessWidget {
  const TabletDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(flex: 2, child: SideMenu()),
        Expanded(
          flex: 8,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Header(),
                const SizedBox(height: 16),
                const BannerWidget(),
                const SizedBox(height: 16),
                const ProjectsSection(),
                const SizedBox(height: 16),
                const TopCreators(),
                const SizedBox(height: 16),
                const PerformanceChart(),
                const SizedBox(height: 16),
                const RightPanel(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class MobileDashboard extends StatelessWidget {
  const MobileDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Header(),
          const SizedBox(height: 16),
          const BannerWidget(),
          const SizedBox(height: 16),
          const ProjectsSection(),
          const SizedBox(height: 16),
          const TopCreators(),
          const SizedBox(height: 16),
          const PerformanceChart(),
          const SizedBox(height: 16),
          const RightPanel(),
        ],
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("All Projects", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const ProjectCard(
          title: "Technology behind the Blockchain",
          subtitle: "Project #1 • See project details",
          color: Colors.redAccent,
        ),
        const ProjectCard(
          title: "Technology behind the Blockchain",
          subtitle: "Project #1 • See project details",
          color: Color(0xFF1E263C),
        ),
        const ProjectCard(
          title: "Technology behind the Blockchain",
          subtitle: "Project #1 • See project details",
          color: Color(0xFF1E263C),
        ),
      ],
    );
  }
}
