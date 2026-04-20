import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/portfolio_data.dart';
import '../widgets/common_widgets.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: 80),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionLabel("Work History"),
        const SizedBox(height: 16),
        const Text("Experience", style: TextStyle(
          color: AppTheme.textPrimary, fontSize: 40,
          fontWeight: FontWeight.w800, letterSpacing: -1,
        )),
        const SizedBox(height: 8),
        const Text(
          "5.5+ years of hands-on engineering, leadership, and delivery.",
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.6)),
        const SizedBox(height: 52),

        ...PortfolioData.experience.asMap().entries.map((e) =>
          _ExperienceCard(
            experience: e.value,
            isLast: e.key == PortfolioData.experience.length - 1,
            delay: e.key * 150,
          ),
        ),
      ]),
    );
  }
}

class _ExperienceCard extends StatefulWidget {
  final Experience experience;
  final bool isLast;
  final int delay;
  const _ExperienceCard({
    required this.experience, required this.isLast, this.delay = 0});

  @override
  State<_ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<_ExperienceCard> {
  bool _hovered = false;
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    final isSenior = widget.experience.role.contains("Senior");

    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // ── Timeline ───────────────────────────────
      Column(children: [
        Container(
          width: 16, height: 16,
          decoration: BoxDecoration(
            color: isSenior ? AppTheme.accent : AppTheme.textSecondary,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(
              color: (isSenior ? AppTheme.accent : AppTheme.textSecondary).withOpacity(0.35),
              blurRadius: 10, spreadRadius: 2)],
          ),
        ),
        if (!widget.isLast)
          Container(
            width: 2,
            height: isWide
                ? (widget.experience.achievements.length * 42.0 + 130)
                : (widget.experience.achievements.length * 60.0 + 150),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  (isSenior ? AppTheme.accent : AppTheme.textSecondary).withOpacity(0.4),
                  AppTheme.border
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
      ]),

      const SizedBox(width: 24),

      // ── Card ───────────────────────────────────
      Expanded(
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit:  (_) => setState(() => _hovered = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            margin: const EdgeInsets.only(bottom: 32),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _hovered
                    ? AppTheme.accent.withOpacity(0.4)
                    : isSenior
                        ? AppTheme.accent.withOpacity(0.15)
                        : AppTheme.border,
                width: isSenior ? 2 : 1.5,
              ),
              boxShadow: _hovered
                  ? [BoxShadow(color: AppTheme.accent.withOpacity(0.09),
                      blurRadius: 36, offset: const Offset(0, 10))]
                  : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.04),
                      blurRadius: 16, offset: const Offset(0, 4))],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              // Top accent strip for senior role
              if (isSenior)
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                    gradient: LinearGradient(colors: [
                      AppTheme.accent, AppTheme.accent.withOpacity(0.3)
                    ]),
                  ),
                ),

              Padding(
                padding: const EdgeInsets.all(28),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  // Header row
                  isWide
                      ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Expanded(child: _header()),
                          const SizedBox(width: 16),
                          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                            _periodBadge(),
                            const SizedBox(height: 8),
                            if (isSenior) _leadershipBadge(),
                          ]),
                        ])
                      : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          _header(),
                          const SizedBox(height: 12),
                          _periodBadge(),
                          if (isSenior) ...[const SizedBox(height: 8), _leadershipBadge()],
                        ]),

                  const SizedBox(height: 20),
                  Divider(color: AppTheme.border, height: 1),
                  const SizedBox(height: 18),

                  // Achievement bullets
                  ...widget.experience.achievements.map((a) => Padding(
                    padding: const EdgeInsets.only(bottom: 11),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Container(
                          width: 6, height: 6,
                          decoration: BoxDecoration(
                            color: isSenior
                                ? AppTheme.accent
                                : AppTheme.textSecondary.withOpacity(0.6),
                            shape: BoxShape.circle),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(a, style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14, height: 1.65))),
                    ]),
                  )),
                ]),
              ),
            ]),
          ),
        ),
      ),
    ])
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 600.ms)
        .slideX(begin: -0.08, end: 0, duration: 600.ms, curve: Curves.easeOut);
  }

  Widget _header() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(widget.experience.role, style: const TextStyle(
        color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      Row(children: [
        Text(widget.experience.company, style: const TextStyle(
          color: AppTheme.accent, fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(width: 8),
        Text("·", style: TextStyle(color: AppTheme.textSecondary.withOpacity(0.5))),
        const SizedBox(width: 8),
        Text(widget.experience.location, style: const TextStyle(
          color: AppTheme.textSecondary, fontSize: 13)),
      ]),
    ]);
  }

  Widget _periodBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppTheme.accent.withOpacity(0.07),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
      ),
      child: Text(widget.experience.period,
        style: AppTheme.monoStyle.copyWith(fontSize: 12, color: AppTheme.accent)),
    );
  }

  Widget _leadershipBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppTheme.accentGold.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.accentGold.withOpacity(0.3)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Text("👑", style: TextStyle(fontSize: 11)),
        const SizedBox(width: 5),
        Text("Team Lead",
          style: AppTheme.monoStyle.copyWith(
              fontSize: 11, color: AppTheme.accentGold)),
      ]),
    );
  }
}
