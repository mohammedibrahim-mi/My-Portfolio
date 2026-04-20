import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ArchitectureSection extends StatelessWidget {
  const ArchitectureSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: 80),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionLabel("System Design"),
        const SizedBox(height: 16),
        const Text("How I Build at Scale", style: TextStyle(
            color: AppTheme.textPrimary, fontSize: 40,
            fontWeight: FontWeight.w800, letterSpacing: -1)),
        const SizedBox(height: 8),
        const Text(
            "Distributed real-time architecture powering 500K+ users with <100ms trade execution",
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.6)),
        const SizedBox(height: 48),
        isWide
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Expanded(flex: 5, child: _ArchDiagram()),
          SizedBox(width: 32),
          Expanded(flex: 3, child: _TechPillars()),
        ])
            : const Column(children: [
          _ArchDiagram(),
          SizedBox(height: 32),
          _TechPillars(),
        ]),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// CLEAN ARCHITECTURE DIAGRAM  (layered view)
// ─────────────────────────────────────────────

class _ArchDiagram extends StatefulWidget {
  const _ArchDiagram();

  @override
  State<_ArchDiagram> createState() => _ArchDiagramState();
}

class _ArchDiagramState extends State<_ArchDiagram>
    with TickerProviderStateMixin {
  // 5 connectors: UI→State, State→Domain, Domain→AI, AI→Data, Data→Backend
  late AnimationController _c1, _c2, _c3, _c4, _c5;

  AnimationController _makeCtrl(int delayMs) {
    final ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1300))
      ..repeat();
    if (delayMs > 0) {
      Future.delayed(Duration(milliseconds: delayMs), () {
        if (mounted) ctrl.forward(from: (delayMs % 1300) / 1300);
      });
    }
    return ctrl;
  }

  @override
  void initState() {
    super.initState();
    _c1 = _makeCtrl(0);
    _c2 = _makeCtrl(260);
    _c3 = _makeCtrl(520);
    _c4 = _makeCtrl(780);
    _c5 = _makeCtrl(1040);
  }

  @override
  void dispose() {
    _c1.dispose();
    _c2.dispose();
    _c3.dispose();
    _c4.dispose();
    _c5.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border, width: 1.5),
        boxShadow: [
          BoxShadow(
              color: AppTheme.textPrimary.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 6))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          // ── Layer 1 : UI ──────────────────────
          const _LayerCard(
            icon: "🖥️",
            label: "UI Layer",
            sublabel: "Screens · Widgets",
            color: AppTheme.accent,
            chips: ["Screens / Widgets", "Consumer", ],
            delay: 0,
          ),
          _LayerConnector(controller: _c1, dotColor: AppTheme.accent),

          // ── Layer 2 : State Management ────────
          const _LayerCard(
            icon: "⚙️",
            label: "State Management",
            sublabel: "Riverpod",
            color: AppTheme.accentGold,
            chips: ["StateNotifier", "StreamBuilder ← WS", "Riverpod DI"],
            delay: 130,
          ),
          _LayerConnector(controller: _c2, dotColor: AppTheme.accentGold),

          // ── Layer 3 : Domain ──────────────────
          // const _LayerCard(
          //   icon: "🧩",
          //   label: "Domain Layer",
          //   sublabel: "UseCases · Entities",
          //   color: AppTheme.accentGreen,
          //   chips: [
          //     "PlaceOrder",
          //     "GetLivePrices",
          //     "SyncPortfolio",
          //     "Trade / Order / User",
          //   ],
          //   delay: 260,
          // ),
        //  _LayerConnector(controller: _c3, dotColor: AppTheme.accentGreen),

          // ── AI Agent Layer ────────────────────
          const _AiAgentCard(delay: 390),
          _LayerConnector(controller: _c4, dotColor: Color(0xFFEC4899)),

          // ── Layer 4 : Data (WS highlighted) ──
          const _DataLayerCard(delay: 520),
          _LayerConnector(controller: _c5, dotColor: Color(0xFF9333EA)),

          // ── Backend ───────────────────────────
          const _BackendNode(delay: 650),

          const SizedBox(height: 20),
          Divider(color: AppTheme.border, height: 1),
          const SizedBox(height: 14),

          const _FlowTrace(),
        ],
      ),
    ).animate().fadeIn(duration: 700.ms).slideY(begin: 0.1, end: 0);
  }
}

// ─────────────────────────────────────────────
// LAYER CARD  (generic)
// ─────────────────────────────────────────────

class _LayerCard extends StatelessWidget {
  final String icon;
  final String label;
  final String sublabel;
  final Color color;
  final List<String> chips;
  final int delay;

  const _LayerCard({
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.color,
    required this.chips,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.28), width: 1.2),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 13, fontWeight: FontWeight.w800)),
          const Spacer(),
          Text(sublabel,
              style: TextStyle(
                  color: color.withOpacity(0.55),
                  fontSize: 10,
                  fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: chips.map((chip) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: color.withOpacity(0.22)),
            ),
            child: Text(chip,
                style: TextStyle(
                    color: color.withOpacity(0.9),
                    fontSize: 10,
                    fontWeight: FontWeight.w600)),
          )).toList(),
        ),
      ]),
    )
        .animate(delay: Duration(milliseconds: delay))
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.08, end: 0, duration: 500.ms, curve: Curves.easeOut);
  }
}

// ─────────────────────────────────────────────
// AI AGENT CARD  (new layer)
// ─────────────────────────────────────────────

class _AiAgentCard extends StatefulWidget {
  final int delay;
  const _AiAgentCard({required this.delay});

  @override
  State<_AiAgentCard> createState() => _AiAgentCardState();
}

class _AiAgentCardState extends State<_AiAgentCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
  }

  @override
  void dispose() { _pulse.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    const aiColor = Color(0xFFEC4899); // pink/fuchsia
    return AnimatedBuilder(
      animation: _pulse,
      builder: (_, child) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: aiColor.withOpacity(0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: aiColor.withOpacity(0.25 + _pulse.value * 0.2),
              width: 1.4),
          boxShadow: [
            BoxShadow(
                color: aiColor.withOpacity(0.06 + _pulse.value * 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4)),
          ],
        ),
        child: child,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header row
        Row(children: [
          const Text("🤖", style: TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          const Text("AI Agent",
              style: TextStyle(
                  color: Color(0xFFEC4899),
                  fontSize: 13,
                  fontWeight: FontWeight.w800)),
          const Spacer(),
          // "AI" badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [
                Color(0xFFEC4899),
                Color(0xFF9333EA),
              ]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("Powered",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700)),
          ),
        ]),
        const SizedBox(height: 12),
        // Two columns: Calculations | Predictions
        Row(children: [
          Expanded(
            child: _AiCapabilityBox(
              icon: "📊",
              title: "Calculations",
              items: const [
                "P&L Engine",
                "Risk Score",
                "Portfolio Weight",
                "Margin Calc",
              ],
              color: const Color(0xFFEC4899),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _AiCapabilityBox(
              icon: "🔮",
              title: "Predictions",
              items: const [
                "Price Forecast",
                "Trend Signal",
                "Volatility Model",
                "Buy / Sell Hint",
              ],
              color: const Color(0xFF9333EA),
            ),
          ),
        ]),
        const SizedBox(height: 10),
        // Model tags
        Wrap(spacing: 6, runSpacing: 4, children: [
          _AiTag(label: "LSTM Model", color: const Color(0xFFEC4899)),
          _AiTag(label: "Gemini API", color: const Color(0xFF9333EA)),
          _AiTag(label: "Isolation Forest", color: const Color(0xFFEC4899)),
          _AiTag(label: "On-Device Inference", color: const Color(0xFF9333EA)),
        ]),
      ]),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.08, end: 0, duration: 500.ms, curve: Curves.easeOut);
  }
}

class _AiCapabilityBox extends StatelessWidget {
  final String icon;
  final String title;
  final List<String> items;
  final Color color;
  const _AiCapabilityBox(
      {required this.icon, required this.title, required this.items, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(icon, style: const TextStyle(fontSize: 13)),
          const SizedBox(width: 5),
          Text(title,
              style: TextStyle(
                  color: color, fontSize: 11, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 6),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 3),
          child: Row(children: [
            Container(width: 4, height: 4,
                decoration: BoxDecoration(
                    color: color.withOpacity(0.6), shape: BoxShape.circle)),
            const SizedBox(width: 5),
            Flexible(
              child: Text(item,
                  style: TextStyle(
                      color: color.withOpacity(0.8),
                      fontSize: 9.5,
                      fontWeight: FontWeight.w500)),
            ),
          ]),
        )),
      ]),
    );
  }
}

class _AiTag extends StatelessWidget {
  final String label;
  final Color color;
  const _AiTag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Text(label,
          style: TextStyle(
              color: color.withOpacity(0.9),
              fontSize: 9.5,
              fontWeight: FontWeight.w600)),
    );
  }
}

// ─────────────────────────────────────────────
// DATA LAYER CARD  (WebSocket highlighted)
// ─────────────────────────────────────────────

class _DataLayerCard extends StatelessWidget {
  final int delay;
  const _DataLayerCard({required this.delay});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF9333EA);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: purple.withOpacity(0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: purple.withOpacity(0.28), width: 1.2),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header
        Row(children: [
          const Text("🗄️", style: TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          const Text("Data Layer",
              style: TextStyle(
                  color: purple, fontSize: 13, fontWeight: FontWeight.w800)),
          const Spacer(),
          const Text("Repository · Sources",
              style: TextStyle(
                  color: Color(0x889333EA), fontSize: 10, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 12),
        // Repository abstract chip
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: purple.withOpacity(0.08),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: purple.withOpacity(0.2)),
          ),
          child: const Text("Repository (abstract interface)",
              style: TextStyle(
                  color: purple, fontSize: 10, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: 10),
        // Data sources: 3 source rows
        _DataSource(
          icon: "🔴",
          label: "WebSocket",
          sublabel: "Live prices & trade execution",
          badge: "LIVE",
          badgeColor: AppTheme.accentGreen,
          color: AppTheme.accentGreen,
        ),
        const SizedBox(height: 6),
        _DataSource(
          icon: "🌐",
          label: "REST API · Dio",
          sublabel: "Orders / Auth / Account",
          badge: "HTTP",
          badgeColor: AppTheme.accent,
          color: AppTheme.accent,
        ),
        const SizedBox(height: 6),
        _DataSource(
          icon: "💾",
          label: "Local DB",
          sublabel: "Offline cache & snapshots",
          badge: "LOCAL",
          badgeColor: AppTheme.accentGold,
          color: AppTheme.accentGold,
        ),
      ]),
    )
        .animate(delay: Duration(milliseconds: delay))
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.08, end: 0, duration: 500.ms, curve: Curves.easeOut);
  }
}

class _DataSource extends StatelessWidget {
  final String icon;
  final String label;
  final String sublabel;
  final String badge;
  final Color badgeColor;
  final Color color;

  const _DataSource({
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.badge,
    required this.badgeColor,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(children: [
        Text(icon, style: const TextStyle(fontSize: 14)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: TextStyle(
                    color: color, fontSize: 11, fontWeight: FontWeight.w700)),
            Text(sublabel,
                style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 9.5,
                    height: 1.4)),
          ]),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: badgeColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: badgeColor.withOpacity(0.3)),
          ),
          child: Text(badge,
              style: TextStyle(
                  color: badgeColor,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5)),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// LAYER CONNECTOR  (animated single-line with dot)
// ─────────────────────────────────────────────

class _LayerConnector extends StatelessWidget {
  final AnimationController controller;
  final Color dotColor;

  const _LayerConnector(
      {required this.controller, required this.dotColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      child: AnimatedBuilder(
        animation: controller,
        builder: (_, __) => CustomPaint(
          painter: _ConnectorPainter(
              progress: controller.value, dotColor: dotColor),
          size: const Size(double.infinity, 28),
        ),
      ),
    );
  }
}

class _ConnectorPainter extends CustomPainter {
  final double progress;
  final Color dotColor;
  const _ConnectorPainter({required this.progress, required this.dotColor});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final linePaint = Paint()
      ..color = AppTheme.border
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Dashed line
    const dashH = 4.0;
    const gap   = 4.0;
    double y = 0;
    while (y < size.height) {
      canvas.drawLine(Offset(cx, y),
          Offset(cx, (y + dashH).clamp(0, size.height)), linePaint);
      y += dashH + gap;
    }

    // Arrowhead
    canvas.drawPath(
      Path()
        ..moveTo(cx - 5, size.height - 8)
        ..lineTo(cx, size.height)
        ..lineTo(cx + 5, size.height - 8),
      linePaint,
    );

    // Animated dot
    final dotY   = progress * size.height;
    final opacity = (1 - dotY / size.height).clamp(0.2, 1.0);
    canvas.drawCircle(
      Offset(cx, dotY),
      4.0,
      Paint()
        ..color = dotColor.withOpacity(opacity)
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(_ConnectorPainter old) =>
      old.progress != progress || old.dotColor != dotColor;
}

// ─────────────────────────────────────────────
// BACKEND NODE
// ─────────────────────────────────────────────

class _BackendNode extends StatelessWidget {
  final int delay;
  const _BackendNode({required this.delay});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          const Color(0xFFEA580C).withOpacity(0.08),
          const Color(0xFF9333EA).withOpacity(0.08),
        ]),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: const Color(0xFFEA580C).withOpacity(0.3), width: 1.2),
      ),
      child: Row(children: [
        const Text("🔥", style: TextStyle(fontSize: 22)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text("Backend",
                style: TextStyle(
                    color: Color(0xFFEA580C),
                    fontSize: 13,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Wrap(spacing: 6, runSpacing: 4, children: [
              _BackendChip(label: "Kafka", color: const Color(0xFFEA580C)),
              _BackendChip(label: "Redis", color: const Color(0xFF9333EA)),
              _BackendChip(label: "Event Queue", color: AppTheme.accentGold),
              _BackendChip(label: "WS Broker", color: AppTheme.accentGreen),
            ]),
          ]),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.accentGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.accentGreen.withOpacity(0.3)),
          ),
          child: const Text("Live",
              style: TextStyle(
                  color: AppTheme.accentGreen,
                  fontSize: 10,
                  fontWeight: FontWeight.w700)),
        ),
      ]),
    )
        .animate(delay: Duration(milliseconds: delay))
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.08, end: 0, duration: 600.ms, curve: Curves.easeOut);
  }
}

class _BackendChip extends StatelessWidget {
  final String label;
  final Color color;
  const _BackendChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Text(label,
          style: TextStyle(
              color: color, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }
}

// ─────────────────────────────────────────────
// FLOW TRACE  (execution breadcrumb)
// ─────────────────────────────────────────────

class _FlowTrace extends StatelessWidget {
  const _FlowTrace();

  static const _steps = [
    ("👆", "BUY tapped"),
    ("⚙️", "StateNotifier"),
    ("🧩", "UseCase"),
    ("🤖", "AI scores"),
    ("📡", "WS / REST"),
    ("🔥", "Kafka"),
    ("🔄", "WS pushes"),
    ("🖥️", "UI updates"),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("EXECUTION FLOW",
            style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 4,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (int i = 0; i < _steps.length; i++) ...[
              _FlowStep(icon: _steps[i].$1, label: _steps[i].$2),
              if (i < _steps.length - 1)
                const Text("→",
                    style: TextStyle(
                        color: AppTheme.textSecondary, fontSize: 10)),
            ]
          ],
        ),
      ],
    ).animate(delay: 1100.ms).fadeIn(duration: 600.ms);
  }
}

class _FlowStep extends StatelessWidget {
  final String icon;
  final String label;
  const _FlowStep({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppTheme.accent.withOpacity(0.06),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppTheme.accent.withOpacity(0.18)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(icon, style: const TextStyle(fontSize: 10)),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 9.5,
                fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// TECH PILLARS
// ─────────────────────────────────────────────

class _TechPillars extends StatelessWidget {
  const _TechPillars();

  static const _pillars = [
    _Pillar(icon:"⚡", color: AppTheme.accentGreen, title:"Low-Latency Core",
        desc:"WebSocket event loop optimised for <100ms trade execution.",
        tags:["Socket.io","Binary WS","Event Loop"]),
    _Pillar(icon:"🏗️", color: AppTheme.accent, title:"Clean Architecture",
        desc:"SOLID layers with Riverpod DI. 80% test coverage.",
        tags:["SOLID","Riverpod","BLoC"]),
    _Pillar(icon:"🔐", color: AppTheme.accentGold, title:"Security-First",
        desc:"SSL pinning, JWT rotation, biometric auth, cold-storage wallets.",
        tags:["SSL Pin","JWT/OAuth2","KYC"]),
    _Pillar(icon:"📈", color: Color(0xFF9333EA), title:"Horizontal Scale",
        desc:"Node.js clusters, PostgreSQL read replicas, Firebase push.",
        tags:["Node Clusters","Read Replicas","CDN"]),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _pillars.asMap().entries.map((e) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: _PillarCard(pillar: e.value, delay: e.key * 100),
      )).toList(),
    );
  }
}

class _Pillar {
  final String icon, title, desc;
  final Color color;
  final List<String> tags;
  const _Pillar({required this.icon, required this.color,
    required this.title, required this.desc, required this.tags});
}

class _PillarCard extends StatefulWidget {
  final _Pillar pillar;
  final int delay;
  const _PillarCard({required this.pillar, this.delay = 0});

  @override
  State<_PillarCard> createState() => _PillarCardState();
}

class _PillarCardState extends State<_PillarCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.pillar.color;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _hovered ? c.withOpacity(0.05) : AppTheme.cardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: _hovered ? c.withOpacity(0.35) : AppTheme.border,
              width: 1.5),
          boxShadow: _hovered
              ? [BoxShadow(color: c.withOpacity(0.1), blurRadius: 20,
              offset: const Offset(0, 6))]
              : [BoxShadow(color: AppTheme.textPrimary.withOpacity(0.04),
              blurRadius: 12, offset: const Offset(0, 3))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(widget.pillar.icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 10),
            Text(widget.pillar.title, style: TextStyle(
                color: c, fontSize: 14, fontWeight: FontWeight.w800)),
          ]),
          const SizedBox(height: 8),
          Text(widget.pillar.desc, style: const TextStyle(
              color: AppTheme.textSecondary, fontSize: 12, height: 1.6)),
          const SizedBox(height: 10),
          Wrap(spacing: 6, runSpacing: 6,
              children: widget.pillar.tags.map((t) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: c.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: c.withOpacity(0.2)),
                ),
                child: Text(t, style: AppTheme.monoStyle.copyWith(
                    color: c.withOpacity(0.85), fontSize: 10)),
              )).toList()),
        ]),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.delay))
        .fadeIn(duration: 600.ms)
        .slideX(begin: 0.08, end: 0, duration: 600.ms, curve: Curves.easeOut);
  }
}