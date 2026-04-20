import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

// ─────────────────────────────────────────────
// GITHUB SECTION
// ─────────────────────────────────────────────

class GitHubSection extends StatelessWidget {
  const GitHubSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: 80),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Label
        const SectionLabel("Open Source"),
        const SizedBox(height: 16),

        // Heading
        const Text(
          "Code That Speaks\nfor Itself",
          style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 40,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              height: 1.1),
        ),
        const SizedBox(height: 8),
        const Text(
          "Consistent daily contributions across open-source & production repositories",
          style: TextStyle(
              color: AppTheme.textSecondary, fontSize: 14, height: 1.6),
        ),
        const SizedBox(height: 40),

        // ── Stat cards ─────────────────────────
        isWide
            ? Row(children: const [
                Expanded(
                    child: _GhStatCard(
                        value: "20+",
                        label: "Live Projects",
                        icon: "📦",
                        color: AppTheme.accentGreen,
                        delay: 0)),
                SizedBox(width: 16),
                Expanded(
                    child: _GhStatCard(
                        value: "50+",
                        label: "Git Repositories",
                        icon: "🗂️",
                        color: AppTheme.accent,
                        delay: 100)),
                SizedBox(width: 16),
                Expanded(
                    child: _GhStatCard(
                        value: "500+",
                        label: "Total Commits",
                        icon: "⚡",
                        color: AppTheme.accentGold,
                        delay: 200)),
              ])
            : Column(children: const [
                _GhStatCard(
                    value: "20+",
                    label: "Projects",
                    icon: "📦",
                    color: AppTheme.accentGreen,
                    delay: 0),
                SizedBox(height: 12),
                _GhStatCard(
                    value: "50+",
                    label: "Git Repositories",
                    icon: "🗂️",
                    color: AppTheme.accent,
                    delay: 100),
                SizedBox(height: 12),
                _GhStatCard(
                    value: "500+",
                    label: "Total Commits",
                    icon: "⚡",
                    color: AppTheme.accentGold,
                    delay: 200),
              ]),

        const SizedBox(height: 32),

        // ── Contribution heatmap card ──────────
        const _ContributionCard(),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// STAT CARD
// ─────────────────────────────────────────────

class _GhStatCard extends StatefulWidget {
  final String value, label, icon;
  final Color color;
  final int delay;
  const _GhStatCard(
      {required this.value,
      required this.label,
      required this.icon,
      required this.color,
      required this.delay});

  @override
  State<_GhStatCard> createState() => _GhStatCardState();
}

class _GhStatCardState extends State<_GhStatCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.color;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
        decoration: BoxDecoration(
          color: _hovered ? c.withOpacity(0.09) : c.withOpacity(0.05),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: _hovered ? c.withOpacity(0.4) : c.withOpacity(0.22),
              width: 1.4),
          boxShadow: _hovered
              ? [BoxShadow(
                  color: c.withOpacity(0.14),
                  blurRadius: 20,
                  offset: const Offset(0, 6))]
              : [],
        ),
        child: Row(children: [
          // Icon in circle
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: c.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: c.withOpacity(0.25)),
            ),
            child: Center(
                child: Text(widget.icon,
                    style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.value,
                style: TextStyle(
                    color: c,
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    height: 1,
                    letterSpacing: -1)),
            const SizedBox(height: 2),
            Text(widget.label,
                style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600)),
          ]),
        ]),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 500.ms)
        .slideX(begin: -0.08, end: 0, duration: 500.ms, curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────
// CONTRIBUTION CARD  (outer shell)
// ─────────────────────────────────────────────

class _ContributionCard extends StatelessWidget {
  const _ContributionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.border, width: 1.5),
        boxShadow: [
          BoxShadow(
              color: AppTheme.textPrimary.withOpacity(0.05),
              blurRadius: 24,
              offset: const Offset(0, 8)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Card header
        Row(children: [
          const Text("🐙", style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          const Text("Contribution Activity",
              style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700)),
          const Spacer(),
          // Year badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.accentGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: AppTheme.accentGreen.withOpacity(0.3)),
            ),
            child: const Text("2020 · 2026",
                style: TextStyle(
                    color: AppTheme.accentGreen,
                    fontSize: 10,
                    fontWeight: FontWeight.w700)),
          ),
        ]),

        const SizedBox(height: 24),

        // Heatmap
        const _HeatmapGrid(),

        const SizedBox(height: 16),

        // Legend row
        Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          const Text("Less",
              style: TextStyle(
                  color: AppTheme.textSecondary, fontSize: 10)),
          const SizedBox(width: 6),
          for (int i = 0; i <= 4; i++)
            Container(
              width: 12,
              height: 12,
              margin: const EdgeInsets.only(left: 4),
              decoration: BoxDecoration(
                color: _HeatmapGrid.levelColor(i),
                borderRadius: BorderRadius.circular(2.5),
              ),
            ),
          const SizedBox(width: 6),
          const Text("More",
              style: TextStyle(
                  color: AppTheme.textSecondary, fontSize: 10)),
        ]),
      ]),
    )
        .animate()
        .fadeIn(delay: 350.ms, duration: 700.ms)
        .slideY(begin: 0.06, end: 0);
  }
}

// ─────────────────────────────────────────────
// HEATMAP GRID
// ─────────────────────────────────────────────

class _HeatmapGrid extends StatefulWidget {
  const _HeatmapGrid();

  /// 5 shades matching the image exactly
  static Color levelColor(int level) {
    switch (level) {
      case 0: return const Color(0xFF1A2332);
      case 1: return const Color(0xFF0E4429);
      case 2: return const Color(0xFF006D32);
      case 3: return const Color(0xFF26A641);
      case 4: return const Color(0xFF39D353);
      default: return const Color(0xFF1A2332);
    }
  }

  @override
  State<_HeatmapGrid> createState() => _HeatmapGridState();
}

class _HeatmapGridState extends State<_HeatmapGrid> {
  // 24 weeks × 7 days
  static const _weeks   = 24;
  static const _days    = 7;
  static const _cellSz  = 13.0;
  static const _cellGap = 3.0;
  static const _step    = _cellSz + _cellGap;

  static const _monthLabels = [
    (label: 'Jan',  col: 0),
    (label: 'Feb',  col: 4),
    (label: 'Mar',  col: 8),
    (label: 'Apr',  col: 13),
    (label: 'May',  col: 17),
    (label: 'Jun',  col: 21),
  ];

  static const _dayLabels = ['M', '', 'W', '', 'F', '', 'S'];

  late List<List<int>> _grid;

  @override
  void initState() {
    super.initState();
    _buildGrid();
  }

  void _buildGrid() {
    final rng = Random(2025);
    _grid = List.generate(_weeks, (w) {
      return List.generate(_days, (d) {
        // Recent weeks are more active
        final weight = w / _weeks; // 0..1
        final r = rng.nextDouble();
        if (w < 4) {
          // January — sparse
          return r < 0.55 ? 0 : (r < 0.75 ? 1 : (r < 0.90 ? 2 : 3));
        }
        // Progressively more active
        if (r < 0.15 - weight * 0.1) return 0;
        if (r < 0.35 - weight * 0.1) return 1;
        if (r < 0.60)                 return 2;
        if (r < 0.80 + weight * 0.1) return 3;
        return 4;
      });
    });
    // A few forced-zero streaks for realism
    final rng2 = Random(99);
    for (int w = 0; w < _weeks; w++) {
      if (rng2.nextDouble() < 0.12) {
        // weekend zeros
        _grid[w][5] = 0;
        _grid[w][6] = 0;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // ── Month labels ──────────────────────
        Row(children: [
          const SizedBox(width: 22), // align with day-label column
          for (int w = 0; w < _weeks; w++)
            SizedBox(
              width: _step,
              child: Builder(builder: (_) {
                final found = _monthLabels
                    .where((m) => m.col == w)
                    .firstOrNull;
                if (found == null) return const SizedBox.shrink();
                return Text(found.label,
                    style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 10,
                        fontWeight: FontWeight.w500));
              }),
            ),
        ]),

        const SizedBox(height: 6),

        // ── Day labels + cell columns ─────────
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Day label column (M, W, F, S)
          Column(children: [
            for (int d = 0; d < _days; d++)
              SizedBox(
                width: 18,
                height: _step,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _dayLabels[d],
                    style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 9,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
          ]),

          const SizedBox(width: 4),

          // Week columns — each column animates in with staggered delay
          for (int w = 0; w < _weeks; w++)
            Column(
              children: [
                for (int d = 0; d < _days; d++)
                  _HeatCell(
                    level: _grid[w][d],
                    size: _cellSz,
                    gap: _cellGap,
                  ),
              ],
            )
                .animate(delay: Duration(milliseconds: 60 + w * 50))
                .fadeIn(duration: 380.ms)
                .scale(
                    begin: const Offset(0.7, 0.7),
                    end: const Offset(1, 1),
                    duration: 380.ms,
                    curve: Curves.easeOut),
        ]),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// SINGLE HEAT CELL
// ─────────────────────────────────────────────

class _HeatCell extends StatelessWidget {
  final int level;
  final double size, gap;
  const _HeatCell(
      {required this.level, required this.size, required this.gap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      margin: EdgeInsets.only(bottom: gap, right: gap),
      decoration: BoxDecoration(
        color: _HeatmapGrid.levelColor(level),
        borderRadius: BorderRadius.circular(2.5),
      ),
    );
  }
}
