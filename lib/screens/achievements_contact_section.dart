import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/portfolio_data.dart';
import '../widgets/common_widgets.dart';

// ─────────────────────────────────────────────
// ACHIEVEMENTS
// ─────────────────────────────────────────────

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: 80),
      decoration: const BoxDecoration(color: AppTheme.background),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionLabel("Recognition"),
        const SizedBox(height: 16),
        const Text("Achievements", style: TextStyle(
          color: AppTheme.textPrimary, fontSize: 40,
          fontWeight: FontWeight.w800, letterSpacing: -1)),
        const SizedBox(height: 8),
        const Text(
          "Milestones earned through consistent delivery and leadership.",
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.6)),
        const SizedBox(height: 48),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isWide ? 4 : 2,
            crossAxisSpacing: 20, mainAxisSpacing: 20,
            childAspectRatio: isWide ? 1.6 : 0.9,
          ),
          itemCount: PortfolioData.achievements.length,
          itemBuilder: (context, i) => _AchievementCard(
            achievement: PortfolioData.achievements[i], delay: i * 100),
        ),
      ]),
    );
  }
}

class _AchievementCard extends StatefulWidget {
  final Achievement achievement;
  final int delay;
  const _AchievementCard({required this.achievement, this.delay = 0});

  @override
  State<_AchievementCard> createState() => _AchievementCardState();
}

class _AchievementCardState extends State<_AchievementCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _hovered ? AppTheme.accentGold.withOpacity(0.05) : AppTheme.cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _hovered
                ? AppTheme.accentGold.withOpacity(0.55)
                : AppTheme.border,
            width: 1.5,
          ),
          boxShadow: _hovered
              ? [BoxShadow(color: AppTheme.accentGold.withOpacity(0.14),
                  blurRadius: 32, offset: const Offset(0, 10))]
              : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.05),
                  blurRadius: 14, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 48, height: 28,
            decoration: BoxDecoration(
              color: AppTheme.accentGold.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.accentGold.withOpacity(0.2)),
            ),
            child: Center(child: Text(widget.achievement.icon,
                style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(height: 16),
          Text(widget.achievement.title, style: const TextStyle(
            color: AppTheme.textPrimary, fontSize: 15,
            fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Expanded(child: Text(widget.achievement.description,
            style: const TextStyle(
              color: AppTheme.textSecondary, fontSize: 12.5, height: 1.6))),
        ]),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 600.ms)
        .scale(begin: const Offset(0.92, 0.92), end: const Offset(1, 1),
               duration: 600.ms, curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────
// CONTACT
// ─────────────────────────────────────────────

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: 80),
      decoration: const BoxDecoration(color: AppTheme.surface),
      child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        const SectionLabel("Get In Touch"),
        const SizedBox(height: 16),
        const Text("Let's Work Together", style: TextStyle(
          color: AppTheme.textPrimary, fontSize: 40,
          fontWeight: FontWeight.w800, letterSpacing: -1),
          textAlign: TextAlign.center),
        const SizedBox(height: 16),
        const Text(
          "Open to senior mobile engineering roles, fintech projects,\nand consulting opportunities.",
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 16, height: 1.7),
          textAlign: TextAlign.center),
        const SizedBox(height: 52),
        Wrap(spacing: 16, runSpacing: 16, alignment: WrapAlignment.center,
          children: [
            _ContactCard(
              icon: Icons.email_outlined,
              label: "Email",
              value: PortfolioData.email,
              color: AppTheme.accent,
              onTap: () => Clipboard.setData(
                  const ClipboardData(text: PortfolioData.email)),
            ),
            _ContactCard(
              icon: Icons.phone_outlined,
              label: "Phone",
              value: PortfolioData.phone,
              color: AppTheme.accentGreen,
              onTap: () => Clipboard.setData(
                  const ClipboardData(text: PortfolioData.phone)),
            ),
            _ContactCard(
              icon: Icons.code_rounded,
              label: "GitHub",
              value: "View Profile →",
              color: const Color(0xFF374151),
              onTap: () {},
            ),
            _ContactCard(
              icon: Icons.link_rounded,
              label: "LinkedIn",
              value: "Connect →",
              color: const Color(0xFF0A66C2),
              onTap: () {},
            ),
          ]),
        const SizedBox(height: 80),
        Divider(color: AppTheme.border, height: 1),
        const SizedBox(height: 28),
        Text("© 2025 Mohammed Ibrahim S · Built with Flutter Web",
          style: AppTheme.monoStyle.copyWith(
              color: AppTheme.textSecondary, fontSize: 12)),
        const SizedBox(height: 6),
        Text("Senior Mobile Engineer · Madurai, India",
          style: TextStyle(
              color: AppTheme.textSecondary.withOpacity(0.6), fontSize: 11)),
      ]),
    );
  }
}

class _ContactCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final VoidCallback onTap;
  const _ContactCard({required this.icon, required this.label,
      required this.value, required this.color, required this.onTap});

  @override
  State<_ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<_ContactCard> {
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
          duration: const Duration(milliseconds: 200),
          width: 220,
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: _hovered ? widget.color : AppTheme.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _hovered ? widget.color : AppTheme.border,
              width: 1.5),
            boxShadow: _hovered
                ? [BoxShadow(color: widget.color.withOpacity(0.22),
                    blurRadius: 28, offset: const Offset(0, 10))]
                : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.05),
                    blurRadius: 14, offset: const Offset(0, 4))],
          ),
          child: Column(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: _hovered
                    ? Colors.white.withOpacity(0.15)
                    : widget.color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _hovered
                      ? Colors.white.withOpacity(0.3)
                      : widget.color.withOpacity(0.2)),
              ),
              child: Icon(widget.icon,
                color: _hovered ? Colors.white : widget.color, size: 22),
            ),
            const SizedBox(height: 14),
            Text(widget.label, style: TextStyle(
              color: _hovered
                  ? Colors.white.withOpacity(0.75)
                  : AppTheme.textSecondary,
              fontSize: 11, letterSpacing: 1.2, fontWeight: FontWeight.w700)),
            const SizedBox(height: 5),
            Text(widget.value, style: TextStyle(
              color: _hovered ? Colors.white : AppTheme.textPrimary,
              fontSize: 12.5, fontWeight: FontWeight.w700),
              textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
          ]),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.15, end: 0, duration: 600.ms);
  }
}
