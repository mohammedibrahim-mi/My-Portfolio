import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────
// COMMUNITY SECTION
// Place this widget ABOVE AchievementsSection
// in home_screen.dart
// ─────────────────────────────────────────────

class CommunitySection extends StatelessWidget {
  const CommunitySection({super.key});

  // ── Image asset paths ──────────────────────
  // Copy images to assets/images/community/ and declare in pubspec.yaml:
  //   assets:
  //     - assets/images/community/devfest_mumbai.jpeg
  //     - assets/images/community/speaking_session.jpeg
  //     - assets/images/community/okr_team_prize.jpeg
  //     - assets/images/community/devfest_award.jpeg
  static const _images = [
    _CommunityImage(
      asset: 'assets/images/community/devfest_mumbai.jpeg',  // Image 2
      label: 'DevFest Mumbai',
      tag: 'Tech Talk',
    ),
    _CommunityImage(
      asset: 'assets/images/community/speaking_session.jpeg', // Image 3
      label: 'Speaking Session',
      tag: 'Workshop',
    ),
    _CommunityImage(
      asset: 'assets/images/community/okr_team_prize.jpeg',   // Image 1
      label: 'Top OKR Team',
      tag: '₹2L Prize',
    ),
    _CommunityImage(
      asset: 'assets/images/community/devfest_award.jpeg',    // Image 6
      label: 'DevFest 2022 – Speaker Award',
      tag: 'Award',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 80 : 24,
        vertical: 72,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Section label ──────────────────────
          Text(
            'COMMUNITY & RECOGNITION',
            style: AppTheme.monoStyle.copyWith(
              fontSize: 11,
              letterSpacing: 3,
              color: AppTheme.accent,
            ),
          ).animate().fadeIn(duration: 500.ms),

          const SizedBox(height: 14),

          // ── Headline ───────────────────────────
          const Text(
            'Built for developers.',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 42,
              fontWeight: FontWeight.w800,
              height: 1.15,
            ),
          ).animate().fadeIn(duration: 600.ms, delay: 100.ms),

          const SizedBox(height: 16),

          // ── Sub-headline ───────────────────────
          SizedBox(
            width: wide ? 560 : double.infinity,
            child: Text(
              "Founder of Codepur, India's largest Flutter education platform. "
                  '300K+ developers reached globally.',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 15,
                height: 1.65,
              ),
            ),
          ).animate().fadeIn(duration: 600.ms, delay: 150.ms),

          const SizedBox(height: 52),

          // ── 2 × 2 Photo grid ──────────────────
          _PhotoGrid(images: _images, wide: wide),

          const SizedBox(height: 52),

          // ── Stat highlight cards ───────────────
          _HighlightsGrid(wide: wide),

          const SizedBox(height: 52),

          // ── Consulting CTA banner ──────────────
          const _ConsultingCta(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────────

class _CommunityImage {
  final String asset;
  final String label;
  final String tag;
  const _CommunityImage(
      {required this.asset, required this.label, required this.tag});
}

// ─────────────────────────────────────────────
// PHOTO GRID  (staggered 2-column masonry look)
// ─────────────────────────────────────────────

class _PhotoGrid extends StatelessWidget {
  final List<_CommunityImage> images;
  final bool wide;
  const _PhotoGrid({required this.images, required this.wide});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_, constraints) {
      const gap = 14.0;
      final colW = (constraints.maxWidth - gap) / 2;
      final rowH = colW * 0.65;

      return SizedBox(
        height: rowH * 2 + gap * 3, // extra bottom so right col offset fits
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Left column (top-aligned) ────────
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _PhotoCard(img: images[0], width: colW, height: rowH, delay: 0),
                const SizedBox(height: gap),
                _PhotoCard(img: images[2], width: colW, height: rowH, delay: 160),
              ],
            ),
            const SizedBox(width: gap),
            // ── Right column (offset down = staggered) ─
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: gap * 2.0),
                _PhotoCard(img: images[1], width: colW, height: rowH, delay: 80),
                const SizedBox(height: gap),
                _PhotoCard(img: images[3], width: colW, height: rowH, delay: 240),
              ],
            ),
          ],
        ),
      );
    });
  }
}

// ─────────────────────────────────────────────
// SINGLE PHOTO CARD  (hover: zoom + overlay)
// ─────────────────────────────────────────────

class _PhotoCard extends StatefulWidget {
  final _CommunityImage img;
  final double width;
  final double height;
  final int delay;
  const _PhotoCard({
    required this.img,
    required this.width,
    required this.height,
    required this.delay,
  });

  @override
  State<_PhotoCard> createState() => _PhotoCardState();
}

class _PhotoCardState extends State<_PhotoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppTheme.accent.withOpacity(0.55)
                : AppTheme.border,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? AppTheme.accent.withOpacity(0.18)
                  : Colors.black.withOpacity(0.28),
              blurRadius: _hovered ? 32 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(fit: StackFit.expand, children: [
            // ── Image with zoom on hover ──────────
            AnimatedScale(
              scale: _hovered ? 1.07 : 1.0,
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeOut,
              child: Image.asset(
                widget.img.asset,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppTheme.cardBg,
                  child: Center(
                    child: Icon(Icons.image_outlined,
                        color: AppTheme.textSecondary, size: 40),
                  ),
                ),
              ),
            ),

            // ── Gradient overlay ──────────────────
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(_hovered ? 0.78 : 0.52),
                  ],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),

            // ── Tag chip (top-left, appears on hover) ─
            Positioned(
              top: 12,
              left: 12,
              child: AnimatedOpacity(
                opacity: _hovered ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 220),
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(0.93),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    widget.img.tag,
                    style: AppTheme.monoStyle.copyWith(
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),

            // ── Label (bottom-left, always slightly visible) ─
            Positioned(
              bottom: 14,
              left: 14,
              right: 14,
              child: AnimatedSlide(
                offset:
                _hovered ? Offset.zero : const Offset(0, 0.25),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                child: AnimatedOpacity(
                  opacity: _hovered ? 1.0 : 0.72,
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    widget.img.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      shadows: [
                        Shadow(
                          color: Colors.black54,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      )
      // ── Entry animation ───────────────────
          .animate()
          .fadeIn(
          duration: 650.ms,
          delay: Duration(milliseconds: widget.delay))
          .scale(
          begin: const Offset(0.90, 0.90),
          end: const Offset(1.0, 1.0),
          duration: 650.ms,
          delay: Duration(milliseconds: widget.delay),
          curve: Curves.easeOut),
    );
  }
}

// ─────────────────────────────────────────────
// HIGHLIGHTS GRID  (4 stat cards)
// ─────────────────────────────────────────────

class _HighlightsGrid extends StatelessWidget {
  final bool wide;
  const _HighlightsGrid({required this.wide});

  @override
  Widget build(BuildContext context) {
    const items = [
      _HighlightData(
        icon: Icons.group_outlined,
        value: '12K+',
        label: 'LinkedIn Followers',
        sub: 'Growing professional network',
      ),
      _HighlightData(
        icon: Icons.mic_none_rounded,
        value: '3',
        label: 'Tech Talks at DevFest',
        sub: 'Mumbai · Madurai · Bangkok',
      ),
      _HighlightData(
        icon: Icons.cloud_outlined,
        value: '30+',
        label: 'Students Impacted',
        sub: 'AI & Cloud Google event, Madurai',
      ),
      _HighlightData(
        icon: Icons.emoji_events_outlined,
        value: '₹2L',
        label: 'Cash Prize Won',
        sub: 'Top OKR performing team award',
      ),
    ];

    if (wide) {
      return Row(
        children: items
            .asMap()
            .entries
            .map((e) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(
                right: e.key < items.length - 1 ? 16 : 0),
            child: _HighlightCard(data: e.value, delay: e.key * 90),
          ),
        ))
            .toList(),
      );
    }

    return Column(
      children: items
          .asMap()
          .entries
          .map((e) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: _HighlightCard(data: e.value, delay: e.key * 90),
      ))
          .toList(),
    );
  }
}

class _HighlightData {
  final IconData icon;
  final String value;
  final String label;
  final String sub;
  const _HighlightData({
    required this.icon,
    required this.value,
    required this.label,
    required this.sub,
  });
}

class _HighlightCard extends StatefulWidget {
  final _HighlightData data;
  final int delay;
  const _HighlightCard({required this.data, required this.delay});

  @override
  State<_HighlightCard> createState() => _HighlightCardState();
}

class _HighlightCardState extends State<_HighlightCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _hovered
              ? AppTheme.accent.withOpacity(0.07)
              : AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppTheme.accent.withOpacity(0.35)
                : AppTheme.border,
            width: 1,
          ),
          boxShadow: _hovered
              ? [
            BoxShadow(
                color: AppTheme.accent.withOpacity(0.08),
                blurRadius: 24,
                offset: const Offset(0, 8))
          ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(widget.data.icon, color: AppTheme.accent, size: 20),
            ),
            const SizedBox(height: 16),
            Text(
              widget.data.value,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.data.label,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.data.sub,
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 11.5,
                height: 1.5,
              ),
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(
          duration: 500.ms,
          delay: Duration(milliseconds: widget.delay))
          .slideY(
          begin: 0.15,
          end: 0,
          duration: 500.ms,
          delay: Duration(milliseconds: widget.delay),
          curve: Curves.easeOut),
    );
  }
}

// ─────────────────────────────────────────────
// CONSULTING CTA BANNER
// ─────────────────────────────────────────────

class _ConsultingCta extends StatefulWidget {
  const _ConsultingCta();

  @override
  State<_ConsultingCta> createState() => _ConsultingCtaState();
}

class _ConsultingCtaState extends State<_ConsultingCta> {
  bool _hovered = false;

  Future<void> _openTopmate() async {
    final uri = Uri.parse(
        'https://topmate.io/mohammed_ibrahim30?utm_campaign=Page_Ready&utm_medium=popup&utm_source=topmate');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width > 900;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _openTopmate,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: EdgeInsets.symmetric(
              horizontal: wide ? 40 : 24, vertical: 32),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _hovered
                  ? [
                AppTheme.accent.withOpacity(0.18),
                const Color(0xFF3B82F6).withOpacity(0.10),
              ]
                  : [
                AppTheme.accent.withOpacity(0.08),
                const Color(0xFF3B82F6).withOpacity(0.04),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _hovered
                  ? AppTheme.accent.withOpacity(0.5)
                  : AppTheme.accent.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: wide
              ? Row(children: _children())
              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _children(mobile: true),
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 600.ms, delay: 400.ms)
          .slideY(begin: 0.1, end: 0, duration: 500.ms, delay: 400.ms),
    );
  }

  List<Widget> _children({bool mobile = false}) {
    final dot = Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(
        color: AppTheme.accentGreen,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
              color: AppTheme.accentGreen.withOpacity(0.6),
              blurRadius: 6,
              spreadRadius: 1)
        ],
      ),
    );

    final textBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(children: [
          dot,
          const SizedBox(width: 10),
          const Flexible(
            child: Text(
              'Available for consulting, speaking & collaboration',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 19),
          child: Text(
            'Book a session or reach out via Topmate',
            style: TextStyle(
                color: AppTheme.textSecondary, fontSize: 13),
          ),
        ),
      ],
    );

    final btn = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding:
      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _hovered
              ? [const Color(0xFF1E40AF), AppTheme.accent]
              : [AppTheme.accent, const Color(0xFF3B82F6)],
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
              color: AppTheme.accent
                  .withOpacity(_hovered ? 0.4 : 0.2),
              blurRadius: _hovered ? 22 : 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: const [
        Text('Book a Session',
            style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700)),
        SizedBox(width: 8),
        Icon(Icons.arrow_forward_rounded,
            color: Colors.white, size: 15),
      ]),
    );

    if (mobile) {
      return [textBlock, const SizedBox(height: 20), btn];
    }
    return [Expanded(child: textBlock), const SizedBox(width: 24), btn];
  }
}