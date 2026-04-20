import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../models/portfolio_data.dart';
import '../widgets/common_widgets.dart';

// ─────────────────────────────────────────────
// BADGE COLOURS
// ─────────────────────────────────────────────

Color _badgeBg(String badge) {
  switch (badge) {
    case 'FLAGSHIP':  return const Color(0xFFFEF3C7);
    case 'SCALE':     return const Color(0xFFDBEAFE);
    case 'AI/ML':     return const Color(0xFFD1FAE5);
    case 'LIVE':      return const Color(0xFFEDE9FE);
    case 'SPORTS':    return const Color(0xFFFFE4E6);
    case 'GAMING':    return const Color(0xFFE0F2FE);
    case 'FULL-STACK':return const Color(0xFFFFF7ED);
    default:          return const Color(0xFFF3F4F6);
  }
}

Color _badgeFg(String badge) {
  switch (badge) {
    case 'FLAGSHIP':  return const Color(0xFFB45309);
    case 'SCALE':     return const Color(0xFF1D4ED8);
    case 'AI/ML':     return const Color(0xFF059669);
    case 'LIVE':      return const Color(0xFF7C3AED);
    case 'SPORTS':    return const Color(0xFFE11D48);
    case 'GAMING':    return const Color(0xFF0891B2);
    case 'FULL-STACK':return const Color(0xFFEA580C);
    default:          return const Color(0xFF374151);
  }
}

// ─────────────────────────────────────────────
// SECTION
// ─────────────────────────────────────────────

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: 48),
      decoration: const BoxDecoration(color: AppTheme.surface),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionLabel("What I've Built"),
        const SizedBox(height: 16),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          const Text("Project Showcase", style: TextStyle(
            color: AppTheme.textPrimary, fontSize: 40,
            fontWeight: FontWeight.w800, letterSpacing: -1)),
          const SizedBox(width: 16),
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.accent.withOpacity(0.25))),
              child: Text("${PortfolioData.projects.length} projects",
                style: AppTheme.monoStyle.copyWith(fontSize: 12)),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        const Text(
          "Each card is an achievement — real users, real scale, real impact.",
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 15, height: 1.6)),
        const SizedBox(height: 56),

        // ── Top two hero cards ────────────────
        if (isWide)
          Row(children: [
            Expanded(child: _HeroProjectCard(
                project: PortfolioData.projects[0], delay: 0)),
            const SizedBox(width: 20),
            Expanded(child: _HeroProjectCard(
                project: PortfolioData.projects[1], delay: 100)),
          ])
        else
          Column(children: [
            _HeroProjectCard(project: PortfolioData.projects[0], delay: 0),
            const SizedBox(height: 20),
            _HeroProjectCard(project: PortfolioData.projects[1], delay: 100),
          ]),

        const SizedBox(height: 20),

        // ── Remaining projects grid ───────────
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isWide ? 3 : 1,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: isWide ? 0.82 : 1.1,
          ),
          itemCount: PortfolioData.projects.length - 2,
          itemBuilder: (context, i) => _ProjectCard(
            project: PortfolioData.projects[i + 2],
            delay: (i + 2) * 80,
          ),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// HERO PROJECT CARD  (top 2 — large format)
// ─────────────────────────────────────────────

class _HeroProjectCard extends StatefulWidget {
  final Project project;
  final int delay;
  const _HeroProjectCard({required this.project, this.delay = 0});

  @override
  State<_HeroProjectCard> createState() => _HeroProjectCardState();
}

class _HeroProjectCardState extends State<_HeroProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent = Color(widget.project.accentColor);
    final badgeBg = _badgeBg(widget.project.badge);
    final badgeFg = _badgeFg(widget.project.badge);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _hovered ? accent.withOpacity(0.45) : AppTheme.border,
            width: 2,
          ),
          boxShadow: _hovered
              ? [BoxShadow(color: accent.withOpacity(0.14),
                  blurRadius: 40, offset: const Offset(0, 12))]
              : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.06),
                  blurRadius: 20, offset: const Offset(0, 6))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // ── Top accent strip ──────────────
          Container(
            height: 5,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
              gradient: LinearGradient(colors: [
                accent, accent.withOpacity(0.4),
              ]),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              // Badge + icon row
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(width: 6, height: 6,
                      decoration: BoxDecoration(color: badgeFg, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text(widget.project.badge, style: TextStyle(
                      color: badgeFg, fontSize: 11, fontWeight: FontWeight.w800,
                      letterSpacing: 0.8)),
                  ]),
                ),
                Text(widget.project.icon, style: const TextStyle(fontSize: 34)),
              ]),

              const SizedBox(height: 18),

              // Title
              Text(widget.project.name, style: const TextStyle(
                color: AppTheme.textPrimary, fontSize: 26,
                fontWeight: FontWeight.w800, letterSpacing: -0.5)),
              const SizedBox(height: 4),
              Text(widget.project.subtitle, style: TextStyle(
                color: accent, fontSize: 13, fontWeight: FontWeight.w700)),

              const SizedBox(height: 4),
              Text(widget.project.category, style: const TextStyle(
                color: AppTheme.textSecondary, fontSize: 12)),

              const SizedBox(height: 16),
              Text(widget.project.description, style: const TextStyle(
                color: AppTheme.textSecondary, fontSize: 13, height: 1.7)),

              const SizedBox(height: 20),

              // ── Metric achievement badges ─────
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 10, mainAxisSpacing: 10,
                childAspectRatio: 2.6,
                children: widget.project.metrics
                    .map((m) => _MetricBadge(metric: m, color: accent))
                    .toList(),
              ),

              const SizedBox(height: 20),

              // ── Tech tags ─────────────────────
              Wrap(spacing: 7, runSpacing: 7,
                children: widget.project.tags
                    .map((t) => SkillChip(t, color: accent))
                    .toList()),

              const SizedBox(height: 22),

              // ── Store buttons ─────────────────
              _StoreButtons(project: widget.project, accent: accent),
            ]),
          ),
        ]),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 700.ms)
        .slideY(begin: 0.12, end: 0, duration: 700.ms, curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────
// REGULAR PROJECT CARD
// ─────────────────────────────────────────────

class _ProjectCard extends StatefulWidget {
  final Project project;
  final int delay;
  const _ProjectCard({required this.project, this.delay = 0});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent  = Color(widget.project.accentColor);
    final badgeBg = _badgeBg(widget.project.badge);
    final badgeFg = _badgeFg(widget.project.badge);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _hovered ? accent.withOpacity(0.4) : AppTheme.border,
            width: 1.5,
          ),
          boxShadow: _hovered
              ? [BoxShadow(color: accent.withOpacity(0.12),
                  blurRadius: 32, offset: const Offset(0, 10))]
              : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.05),
                  blurRadius: 14, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // Accent strip
          Container(
            height: 4,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              color: accent.withOpacity(_hovered ? 1.0 : 0.5),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                // Header row
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: badgeBg, borderRadius: BorderRadius.circular(16)),
                    child: Text(widget.project.badge, style: TextStyle(
                      color: badgeFg, fontSize: 10, fontWeight: FontWeight.w800,
                      letterSpacing: 0.6)),
                  ),
                  Text(widget.project.icon,
                      style: const TextStyle(fontSize: 26)),
                ]),

                const SizedBox(height: 14),
                Text(widget.project.name, style: const TextStyle(
                  color: AppTheme.textPrimary, fontSize: 18,
                  fontWeight: FontWeight.w800)),
                const SizedBox(height: 3),
                Text(widget.project.subtitle, style: TextStyle(
                  color: accent, fontSize: 12, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Expanded(
                  child: Text(widget.project.description,
                    style: const TextStyle(
                      color: AppTheme.textSecondary, fontSize: 12, height: 1.65),
                    overflow: TextOverflow.fade),
                ),

                const SizedBox(height: 12),

                // 2×2 mini metrics
                Row(children: [
                  for (int i = 0; i < widget.project.metrics.length && i < 2; i++) ...[
                    Expanded(child: _MiniMetric(metric: widget.project.metrics[i],
                        color: accent)),
                    if (i == 0) const SizedBox(width: 8),
                  ],
                ]),
                const SizedBox(height: 8),
                Row(children: [
                  for (int i = 2; i < widget.project.metrics.length && i < 4; i++) ...[
                    Expanded(child: _MiniMetric(metric: widget.project.metrics[i],
                        color: accent)),
                    if (i == 2) const SizedBox(width: 8),
                  ],
                ]),

                const SizedBox(height: 14),
                Wrap(spacing: 5, runSpacing: 5,
                  children: widget.project.tags.take(3)
                      .map((t) => SkillChip(t, color: accent)).toList()),

                const SizedBox(height: 14),
                _StoreButtons(project: widget.project, accent: accent, compact: true),
              ]),
            ),
          ),
        ]),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────
// METRIC BADGE  (hero card version)
// ─────────────────────────────────────────────

class _MetricBadge extends StatelessWidget {
  final Metric metric;
  final Color color;
  const _MetricBadge({required this.metric, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.18)),
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(metric.value, style: TextStyle(
              color: color, fontSize: 15, fontWeight: FontWeight.w800,
              letterSpacing: -0.3)),
            Text(metric.label, style: const TextStyle(
              color: AppTheme.textSecondary, fontSize: 10, height: 1.3),
              overflow: TextOverflow.ellipsis),
          ]),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// MINI METRIC  (grid card version)
// ─────────────────────────────────────────────

class _MiniMetric extends StatelessWidget {
  final Metric metric;
  final Color color;
  const _MiniMetric({required this.metric, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(metric.value, style: TextStyle(
          color: color, fontSize: 13, fontWeight: FontWeight.w800)),
        Text(metric.label, style: const TextStyle(
          color: AppTheme.textSecondary, fontSize: 9),
          overflow: TextOverflow.ellipsis),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// STORE BUTTONS
// ─────────────────────────────────────────────

class _StoreButtons extends StatelessWidget {
  final Project project;
  final Color accent;
  final bool compact;
  const _StoreButtons({required this.project, required this.accent, this.compact = false});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final hasPlay = project.playStoreUrl != null;
    final hasApple = project.appStoreUrl != null;
    if (!hasPlay && !hasApple) return const SizedBox.shrink();

    return Wrap(spacing: 8, runSpacing: 8, children: [
      if (hasPlay)
        _StoreButton(
          icon: Icons.android_rounded,
          label: compact ? "Play Store" : "Get on",
          sublabel: compact ? null : "Google Play",
          color: const Color(0xFF34A853),
          onTap: () => _launch(project.playStoreUrl!),
        ),
      if (hasApple)
        _StoreButton(
          icon: Icons.apple_rounded,
          label: compact ? "App Store" : "Download on the",
          sublabel: compact ? null : "App Store",
          color: const Color(0xFF007AFF),
          onTap: () => _launch(project.appStoreUrl!),
        ),
    ]);
  }
}

class _StoreButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final String? sublabel;
  final Color color;
  final VoidCallback onTap;
  const _StoreButton({required this.icon, required this.label,
      this.sublabel, required this.color, required this.onTap});

  @override
  State<_StoreButton> createState() => _StoreButtonState();
}

class _StoreButtonState extends State<_StoreButton> {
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
          padding: EdgeInsets.symmetric(
              horizontal: widget.sublabel != null ? 14 : 12,
              vertical:   widget.sublabel != null ? 10 : 8),
          decoration: BoxDecoration(
            color: _hovered ? widget.color : widget.color.withOpacity(0.07),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered ? widget.color : widget.color.withOpacity(0.25),
              width: 1.5,
            ),
            boxShadow: _hovered
                ? [BoxShadow(color: widget.color.withOpacity(0.22),
                    blurRadius: 14, offset: const Offset(0, 4))]
                : [],
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(widget.icon,
              color: _hovered ? Colors.white : widget.color,
              size: widget.sublabel != null ? 18 : 15),
            const SizedBox(width: 7),
            if (widget.sublabel != null)
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.label, style: TextStyle(
                  color: _hovered ? Colors.white.withOpacity(0.8) : widget.color,
                  fontSize: 9, fontWeight: FontWeight.w600)),
                Text(widget.sublabel!, style: TextStyle(
                  color: _hovered ? Colors.white : widget.color,
                  fontSize: 13, fontWeight: FontWeight.w800)),
              ])
            else
              Text(widget.label, style: TextStyle(
                color: _hovered ? Colors.white : widget.color,
                fontSize: 12, fontWeight: FontWeight.w700)),
          ]),
        ),
      ),
    );
  }
}
