import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/portfolio_data.dart';
import '../widgets/common_widgets.dart';

class HeroSection extends StatelessWidget {
  final ScrollController scrollController;
  final GlobalKey aboutKey;
  const HeroSection({
    super.key,
    required this.scrollController,
    required this.aboutKey,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: isWide ? 80 : 48),
      child: isWide ? _buildWide(context) : _buildNarrow(context),
    );
  }

  Widget _buildWide(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Expanded(flex: 3, child: _buildText(context)),
      const SizedBox(width: 64),
      Expanded(flex: 2, child: _buildCard()),
    ]);
  }

  Widget _buildNarrow(BuildContext context) {
    return Column(children: [
      _buildCard(),
      const SizedBox(height: 48),
      _buildText(context),
    ]);
  }

  Widget _buildText(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      // ── Status badge ──────────────────────────
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: AppTheme.accentGreen.withOpacity(0.08),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppTheme.accentGreen.withOpacity(0.3)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 8, height: 8,
            decoration: const BoxDecoration(
                color: AppTheme.accentGreen, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text("Available for opportunities",
              style: AppTheme.monoStyle.copyWith(
                  color: AppTheme.accentGreen, fontSize: 12)),
        ]),
      ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),

      const SizedBox(height: 28),

      // ── Name ─────────────────────────────────
      Text(PortfolioData.name, style: const TextStyle(
        color: AppTheme.textPrimary, fontSize: 54,
        fontWeight: FontWeight.w800, letterSpacing: -2, height: 1.05,
      )).animate(delay: 100.ms).fadeIn(duration: 700.ms).slideY(begin: 0.2, end: 0),

      const SizedBox(height: 16),

      // ── Animated role titles ──────────────────
      SizedBox(
        height: 44,
        child: AnimatedTextKit(
          repeatForever: true,
          animatedTexts: [
            TypewriterAnimatedText("Senior Flutter Engineer",
              textStyle: const TextStyle(color: AppTheme.accent,
                  fontSize: 26, fontWeight: FontWeight.w700),
              speed: const Duration(milliseconds: 70)),
            TypewriterAnimatedText("iOS · Swift Developer",
              textStyle: TextStyle(color: AppTheme.accentGold,
                  fontSize: 26, fontWeight: FontWeight.w700),
              speed: const Duration(milliseconds: 70)),
            TypewriterAnimatedText("Systems Architect",
              textStyle: TextStyle(color: AppTheme.accentGreen,
                  fontSize: 26, fontWeight: FontWeight.w700),
              speed: const Duration(milliseconds: 70)),
            TypewriterAnimatedText("Mobile Tech Lead",
              textStyle: const TextStyle(color: Color(0xFF9333EA),
                  fontSize: 26, fontWeight: FontWeight.w700),
              speed: const Duration(milliseconds: 70)),
          ],
        ),
      ).animate(delay: 200.ms).fadeIn(duration: 600.ms),

      const SizedBox(height: 22),

      // ── Summary ───────────────────────────────
      Text(PortfolioData.summary, style: const TextStyle(
        color: AppTheme.textSecondary, fontSize: 15, height: 1.9,
      )).animate(delay: 300.ms).fadeIn(duration: 700.ms).slideY(begin: 0.2, end: 0),

      const SizedBox(height: 36),

      // ── CTA buttons ───────────────────────────
      Row(children: [
        _PrimaryButton(label: "View Projects", onTap: () {
          Scrollable.ensureVisible(aboutKey.currentContext!,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOutCubic);
        }),
        const SizedBox(width: 14),
        _SecondaryButton(label: "Download CV", onTap: () {}),
      ]).animate(delay: 400.ms).fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),

      const SizedBox(height: 36),

      // ── Quick info row ────────────────────────
      Wrap(spacing: 24, runSpacing: 10, children: [
        _InfoChip(Icons.location_on_outlined,  PortfolioData.location),
        _InfoChip(Icons.email_outlined,        PortfolioData.email),
        _InfoChip(Icons.workspace_premium,     "GDG DevFest Speaker"),
      ]).animate(delay: 500.ms).fadeIn(duration: 600.ms),
    ]);
  }

  Widget _buildCard() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: [AppTheme.accent, AppTheme.accentGold, AppTheme.accentGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(30),
        ),
        child:
        Column(children: [

          // ── Avatar ────────────────────────────
          // Replace the Container below with:
          //   ClipOval(child: Image.asset('assets/images/profile.jpg',
          //     width: 108, height: 108, fit: BoxFit.cover))
          // once you add your photo to assets/images/
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/profile.jpeg',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.person, color: AppTheme.accent, size: 60),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ── Name & role ───────────────────────
          const Text(PortfolioData.name, style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 17, fontWeight: FontWeight.w800),
            textAlign: TextAlign.center),
          const SizedBox(height: 5),
          Text("Senior Mobile Engineer",
            style: AppTheme.monoStyle.copyWith(
                fontSize: 11, color: AppTheme.textSecondary),
            textAlign: TextAlign.center),

          const SizedBox(height: 22),


          // ── Skill badges ──────────────────────
          Wrap(spacing: 6, runSpacing: 8, alignment: WrapAlignment.center,
            children: const [
              _TechBadge("Flutter",  AppTheme.accent),
              _TechBadge("iOS",      AppTheme.accentGold),
              _TechBadge("Blockchain",  AppTheme.accentGreen),
              _TechBadge("AI",    Color(0xFF9333EA)),
              _TechBadge("Led Team of 3 Engineers",    Color(0xFFEA580C)),
            ]),
        ]),
      ),
    )
        .animate(delay: 200.ms)
        .fadeIn(duration: 800.ms)
        .scale(begin: const Offset(0.92, 0.92), end: const Offset(1, 1),
               duration: 800.ms, curve: Curves.easeOut);
  }

  Widget _cardInfoRow(IconData icon, String text) {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: AppTheme.textSecondary, size: 14),
      const SizedBox(width: 7),
      Text(text, style: const TextStyle(
          color: AppTheme.textSecondary, fontSize: 12.5)),
    ]);
  }
}

// ─────────────────────────────────────────────
// WIDGETS
// ─────────────────────────────────────────────

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoChip(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: AppTheme.textSecondary, size: 14),
      const SizedBox(width: 5),
      Text(text, style: const TextStyle(
          color: AppTheme.textSecondary, fontSize: 12.5)),
    ]);
  }
}

class _TechBadge extends StatelessWidget {
  final String label;
  final Color color;
  const _TechBadge(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.35), width: 1),
      ),
      child: Text(label, style: TextStyle(
          color: color, fontSize: 11, fontWeight: FontWeight.w700)),
    );
  }
}

class _PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryButton({required this.label, required this.onTap});

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _hovered
                  ? [const Color(0xFF1E40AF), AppTheme.accent]
                  : [AppTheme.accent, const Color(0xFF2563EB)],
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(
              color: AppTheme.accent.withOpacity(_hovered ? 0.4 : 0.22),
              blurRadius: _hovered ? 28 : 14,
              offset: const Offset(0, 6))],
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(widget.label, style: const TextStyle(
                color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 16),
          ]),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _SecondaryButton({required this.label, required this.onTap});

  @override
  State<_SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<_SecondaryButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
          decoration: BoxDecoration(
            color: _hovered ? AppTheme.accent.withOpacity(0.07) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hovered ? AppTheme.accent : AppTheme.border,
              width: 1.5,
            ),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.download_outlined,
                color: _hovered ? AppTheme.accent : AppTheme.textSecondary,
                size: 16),
            const SizedBox(width: 8),
            Text(widget.label, style: TextStyle(
              color: _hovered ? AppTheme.accent : AppTheme.textSecondary,
              fontSize: 14, fontWeight: FontWeight.w600,
            )),
          ]),
        ),
      ),
    );
  }
}
