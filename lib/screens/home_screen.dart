import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/portfolio_data.dart';
import '../widgets/common_widgets.dart';
import 'hero_section.dart';
import 'skills_section.dart';
import 'experience_section.dart';
import 'projects_section.dart';
import 'github_section.dart';
import 'architecture_section.dart';
import 'community_section.dart';          // ← NEW
import 'achievements_contact_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scroll      = ScrollController();
  final _heroKey     = GlobalKey();
  final _statsKey    = GlobalKey();
  final _skillsKey   = GlobalKey();
  final _expKey      = GlobalKey();
  final _projectsKey = GlobalKey();
  final _githubKey   = GlobalKey();
  final _archKey     = GlobalKey();
  final _communityKey = GlobalKey();     // ← NEW
  final _contactKey  = GlobalKey();

  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final s = _scroll.offset > 60;
      if (s != _scrolled) setState(() => _scrolled = s);
    });
  }

  @override
  void dispose() { _scroll.dispose(); super.dispose(); }

  void _to(GlobalKey k) {
    final ctx = k.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width > 900;
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(children: [
        // Background dot grid
        Positioned.fill(child: CustomPaint(painter: _DotGridPainter())),

        // Main content
        SingleChildScrollView(
          controller: _scroll,
          child: Column(children: [
            const SizedBox(height: 80),

            // Hero
            Container(
              key: _heroKey,
              padding: EdgeInsets.symmetric(horizontal: wide ? 80 : 24),
              child: HeroSection(
                  scrollController: _scroll, aboutKey: _projectsKey),
            ),

            // Stats row
            Container(
              key: _statsKey,
              padding: EdgeInsets.symmetric(
                  horizontal: wide ? 80 : 24, vertical: 44),
              child: _statsRow(wide),
            ),

            Divider(color: AppTheme.border, height: 1),

            // Skills
            Container(key: _skillsKey, child: const SkillsSection()),

            // Experience
            Container(key: _expKey, child: const ExperienceSection()),

            // Projects
            Container(key: _projectsKey, child: const ProjectsSection()),

            Divider(color: AppTheme.border, height: 1),

            // GitHub
            Container(key: _githubKey, child: const GitHubSection()),

            Divider(color: AppTheme.border, height: 1),

            // Architecture / System Design
            Container(key: _archKey, child: const ArchitectureSection()),

            Divider(color: AppTheme.border, height: 1),

            // ── Community & Recognition (NEW) ─────
            Container(key: _communityKey, child: const CommunitySection()),

            Divider(color: AppTheme.border, height: 1),

            // Achievements
            const AchievementsSection(),

            // Contact
            Container(key: _contactKey, child: const ContactSection()),
          ]),
        ),

        // Sticky navbar
        _navbar(wide),
      ]),
    );
  }

  Widget _statsRow(bool wide) {
    return Wrap(
      spacing: 16, runSpacing: 16,
      alignment: WrapAlignment.spaceEvenly,
      children: PortfolioData.stats.asMap().entries.map((e) => SizedBox(
        width: wide ? 210 : 160,
        child: AnimatedStatCard(
            value: e.value.value, label: e.value.label, delay: e.key * 100),
      )).toList(),
    );
  }

  Widget _navbar(bool wide) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: _scrolled
            ? AppTheme.navBg.withOpacity(0.97)
            : Colors.transparent,
        border: _scrolled
            ? Border(bottom: BorderSide(color: AppTheme.border, width: 1))
            : null,
        boxShadow: _scrolled
            ? [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.07),
            blurRadius: 24, offset: const Offset(0, 4))]
            : [],
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 68,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: wide ? 80 : 24),
            child: Row(children: [
              // Logo mark
              GestureDetector(
                onTap: () => _to(_heroKey),
                child: Row(children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.accent, Color(0xFF3B82F6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [BoxShadow(
                          color: AppTheme.accent.withOpacity(0.3),
                          blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: const Center(child: Text("MI", style: TextStyle(
                        color: Colors.white, fontSize: 13,
                        fontWeight: FontWeight.w800))),
                  ),
                  const SizedBox(width: 12),
                  if (wide)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Mohammed Ibrahim",
                            style: TextStyle(color: AppTheme.textPrimary,
                                fontSize: 14, fontWeight: FontWeight.w800)),
                        Text("Senior Mobile Engineer",
                            style: AppTheme.monoStyle.copyWith(
                                fontSize: 10, color: AppTheme.textSecondary)),
                      ],
                    ),
                ]),
              ),

              const Spacer(),

              if (wide) ...[
                NavButton(label: "Skills",        onTap: () => _to(_skillsKey)),
                NavButton(label: "Experience",    onTap: () => _to(_expKey)),
                NavButton(label: "Projects",      onTap: () => _to(_projectsKey)),
                NavButton(label: "GitHub",        onTap: () => _to(_githubKey)),
                NavButton(label: "Architecture",  onTap: () => _to(_archKey)),
                NavButton(label: "Community",     onTap: () => _to(_communityKey)), // ← NEW
                NavButton(label: "Contact",       onTap: () => _to(_contactKey)),
                const SizedBox(width: 12),
              ],

              _HireMeButton(onTap: () => _to(_contactKey)),
            ]),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.5, end: 0);
  }
}

// ─────────────────────────────────────────────
// HIRE ME BUTTON
// ─────────────────────────────────────────────

class _HireMeButton extends StatefulWidget {
  final VoidCallback onTap;
  const _HireMeButton({required this.onTap});

  @override
  State<_HireMeButton> createState() => _HireMeButtonState();
}

class _HireMeButtonState extends State<_HireMeButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _hovered
                  ? [const Color(0xFF1E40AF), AppTheme.accent]
                  : [AppTheme.accent, const Color(0xFF3B82F6)],
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(
                color: AppTheme.accent.withOpacity(_hovered ? 0.4 : 0.22),
                blurRadius: _hovered ? 22 : 12,
                offset: const Offset(0, 4))],
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 7, height: 7,
              margin: const EdgeInsets.only(right: 7),
              decoration: BoxDecoration(
                color: AppTheme.accentGreen,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(
                    color: AppTheme.accentGreen.withOpacity(0.6),
                    blurRadius: 4, spreadRadius: 1)],
              ),
            ),
            const Text("Hire Me", style: TextStyle(
                color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
          ]),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DOT GRID BACKGROUND
// ─────────────────────────────────────────────

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF94A3B8).withOpacity(0.13)
      ..style = PaintingStyle.fill;
    const spacing = 28.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}