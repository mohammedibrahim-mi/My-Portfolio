import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/portfolio_data.dart';
import '../widgets/common_widgets.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: 80),
      decoration: const BoxDecoration(color: AppTheme.surface),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionLabel("Technical Arsenal"),
        const SizedBox(height: 16),
        const Text("Skills & Technologies", style: TextStyle(
          color: AppTheme.textPrimary, fontSize: 40,
          fontWeight: FontWeight.w800, letterSpacing: -1,
        )),
        const SizedBox(height: 48),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isWide ? 2 : 1,
            crossAxisSpacing: 20, mainAxisSpacing: 20,
            childAspectRatio: isWide ? 3.2 : 2.0,
          ),
          itemCount: PortfolioData.skills.length,
          itemBuilder: (context, i) => _SkillCard(
            category: PortfolioData.skills[i], delay: i * 100),
        ),
      ]),
    );
  }
}

class _SkillCard extends StatefulWidget {
  final SkillCategory category;
  final int delay;
  const _SkillCard({required this.category, this.delay = 0});

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _hovered ? AppTheme.accent.withOpacity(0.4) : AppTheme.border,
            width: 1.5,
          ),
          boxShadow: _hovered
              ? [BoxShadow(color: AppTheme.accent.withOpacity(0.1),
                  blurRadius: 32, offset: const Offset(0, 8))]
              : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.04),
                  blurRadius: 16, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(widget.category.icon, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Text(widget.category.title, style: const TextStyle(
              color: AppTheme.textPrimary, fontSize: 16,
              fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 16),
          Expanded(
            child: Wrap(spacing: 8, runSpacing: 8,
              children: widget.category.skills.map((s) => SkillChip(s)).toList()),
          ),
        ]),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.15, end: 0, duration: 600.ms, curve: Curves.easeOut);
  }
}
