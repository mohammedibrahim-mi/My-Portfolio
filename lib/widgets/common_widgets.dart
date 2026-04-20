import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────
// SECTION LABEL
// ─────────────────────────────────────────────

class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 28, height: 3,
          decoration: BoxDecoration(
            color: AppTheme.accent,
            borderRadius: BorderRadius.circular(2),
          )),
        const SizedBox(width: 12),
        Text(text.toUpperCase(), style: AppTheme.tagStyle.copyWith(fontSize: 11)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// SKILL CHIP
// ─────────────────────────────────────────────

class SkillChip extends StatelessWidget {
  final String label;
  final Color? color;
  const SkillChip(this.label, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.accent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: c.withOpacity(0.07),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: c.withOpacity(0.2), width: 1),
      ),
      child: Text(
        label,
        style: AppTheme.monoStyle.copyWith(color: c.withOpacity(0.85), fontSize: 11),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ANIMATED STAT CARD
// ─────────────────────────────────────────────

class AnimatedStatCard extends StatefulWidget {
  final String value;
  final String label;
  final int delay;
  const AnimatedStatCard({
    super.key,
    required this.value,
    required this.label,
    this.delay = 0,
  });

  @override
  State<AnimatedStatCard> createState() => _AnimatedStatCardState();
}

class _AnimatedStatCardState extends State<AnimatedStatCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
        decoration: BoxDecoration(
          color: _hovered ? AppTheme.accent : AppTheme.cardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hovered ? AppTheme.accent : AppTheme.border,
            width: 1.5,
          ),
          boxShadow: _hovered
              ? [BoxShadow(color: AppTheme.accent.withOpacity(0.18),
                  blurRadius: 24, offset: const Offset(0, 8))]
              : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.05),
                  blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          children: [
            Text(
              widget.value,
              style: TextStyle(
                color: _hovered ? Colors.white : AppTheme.accent,
                fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.label,
              style: TextStyle(
                color: _hovered
                    ? Colors.white.withOpacity(0.85)
                    : AppTheme.textSecondary,
                fontSize: 13, fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.3, end: 0, duration: 600.ms, curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────
// NAV BUTTON
// ─────────────────────────────────────────────

class NavButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const NavButton({super.key, required this.label, required this.onTap});

  @override
  State<NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<NavButton> {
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
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _hovered
                ? AppTheme.accent.withOpacity(0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: _hovered ? AppTheme.accent : AppTheme.textSecondary,
              fontSize: 13, fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
