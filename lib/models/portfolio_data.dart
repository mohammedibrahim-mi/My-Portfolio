class PortfolioData {
  static const String name     = "Mohammed Ibrahim S";
  static const String title    = "Senior Mobile Engineer";
  static const String subtitle = "Flutter · iOS · Fintech Systems";
  static const String location = "Madurai, India";
  static const String email    = "mohammedibrahim.iosdev@gmail.com";
  static const String phone    = "+91 8220450997";
  static const String linkedin = "https://linkedin.com/in/mohammed-ibrahim";
  static const String github   = "https://github.com/mohammedibrahim";

  static const String summary =
      "Senior Mobile Engineer with 5.5+ years building fintech and real-time mobile applications. "
      "Scaled distributed, event-driven systems to 10K+ users contributing to \$5M+ revenue. "
      "Specialized in low-latency trading systems (<100ms) handling 5,000+ concurrent users. "
      "Led teams, drove architectural decisions, and shipped 15+ production-grade applications.";

  static const List<Stat> stats = [
    Stat(value: "5.5+",  label: "Years Experience"),
    Stat(value: "500K+", label: "Users Scaled"),
    Stat(value: "\$5M+", label: "Revenue Impact"),
    Stat(value: "15+",   label: "Apps Shipped"),
  ];

  static const List<SkillCategory> skills = [
    SkillCategory(
      title: "Mobile Development", icon: "📱",
      skills: ["Flutter (Dart)", "Riverpod", "BLoC", "Method Channels",
        "iOS (Swift)", "SwiftUI", "Combine"],
    ),
    SkillCategory(
      title: "Architecture & Systems", icon: "🏗️",
      skills: ["Clean Architecture", "MVVM", "SOLID Principles",
        "Event-Driven Architecture", "Distributed Systems",
        "Multi-Agent AI Systems"],
    ),
    SkillCategory(
      title: "Real-time & Backend", icon: "⚡",
      skills: ["WebSockets", "Kafka", "REST APIs", "GraphQL",
        "Node.js", "PostgreSQL", "Firebase"],
    ),
    SkillCategory(
      title: "DevOps & Security", icon: "🔐",
      skills: ["CI/CD (GitHub Actions)", "Fastlane", "Bitrise",
        "SSL Pinning", "Biometric Auth", "JWT / OAuth2", "KYC Pipelines"],
    ),
  ];

  static const List<Experience> experience = [
    Experience(
      role: "Senior Mobile Application Developer",
      company: "Pixel Web Solutions",
      period: "Nov 2023 – Present",
      location: "Madurai, India",
      achievements: [
        "Led a team of 3 engineers through sprint planning, prioritization, and delivery execution — recognized as Top OKR Performer for 100% on-time delivery across 15 high-stakes fintech projects, earning a ₹2 lakh award",
        "Scaled a real-time fintech trading platform to 10K+ users and \$5M+ revenue within 18 months, maintaining a 4.2★ rating across the App Store and Play Store",
        "Designed and scaled distributed, real-time event-driven architecture handling 5,000+ concurrent users with low-latency trade execution (<100ms)",
        "Architected a modular Clean Architecture layer, increasing code coverage from 0% to 80% and enabling parallel unit testing across teams",
        "Established CI/CD pipelines (GitHub Actions/Bitrise) enforcing 80% code coverage — reduced production regressions by 25%",
        "Mentored 3 junior developers — 2 promoted to mid-level within 12 months, PR cycle time reduced by 40%",
        "Implemented secure authentication: Biometric, TOTP, OAuth2, and JWT with token lifecycle management",
        "Developed offline-first data synchronization strategies for improved UX in unstable network environments",
      ],
    ),
    Experience(
      role: "Mobile Application Developer",
      company: "Pixel Web Solutions",
      period: "Nov 2020 – Nov 2023",
      location: "Madurai, India",
      achievements: [
        "Delivered 10+ production mobile apps including deployment, release management, and store optimization",
        "Developed custom widgets, animations, and gesture-based interactions for enhanced user experience",
        "Applied performance optimization techniques including lazy loading, caching, and rebuild minimization",
        "Implemented state management solutions (Riverpod, BLoC) for complex UI and business logic",
      ],
    ),
    Experience(
      role: "iOS Developer Intern",
      company: "PT Midas",
      period: "Mar 2020 – Sep 2020",
      location: "Remote",
      achievements: [
        "Delivered 4+ iOS features by translating product requirements into scalable Swift implementations",
        "Collaborated with cross-functional teams to refine UX and meet every delivery milestone on schedule",
      ],
    ),
  ];

  static const List<Project> projects = [
    Project(
      name: "Manilla",
      subtitle: "Crypto Payments & Fintech Platform",
      badge: "SCALE",
      category: "Fintech · Payments",
      description:
      "Engineered a scalable fintech mobile application enabling bill payments, airtime top-ups, and travel bookings using crypto, fiat, and digital wallets. Integrated a P2P exchange system supporting trading, token swaps, and staking within a unified mobile ecosystem.",
      tags: ["Flutter", "WebSockets", "P2P Exchange", "Crypto Wallet", "Firebase"],
      icon: "💳",
      metrics: [
        Metric("500K+", "Users in 6 months"),
        Metric("44+",   "Countries supported"),
        Metric("5K+",   "Concurrent users"),
        Metric("\$2M+", "Revenue growth"),
      ],
      accentColor: 0xFF1D4ED8,
      appStoreUrl:  "https://apps.apple.com/ng/app/manilla-pay/id6754242757",
    ),
    Project(
      name: "Savita",
      subtitle: "Global Crypto Exchange",
      badge: "FLAGSHIP",
      category: "Crypto · Trading",
      description:
      "Built and scaled a high-performance cryptocurrency trading app supporting 200+ trading pairs across 195+ countries. Implemented real-time order book, P2P trading, IEO launchpad, lending, and crypto loans. Designed secure cold-storage wallet systems and streamlined onboarding flows.",
      tags: ["Flutter", "WebSockets", "Order Book", "Cold Storage", "Firebase"],
      icon: "📈",
      metrics: [
        Metric("\$380M+", "Trading volume"),
        Metric("195+",    "Countries"),
        Metric("200+",    "Trading pairs"),
        Metric("\$760K+", "Platform profit"),
      ],
      accentColor: 0xFFD97706,
      playStoreUrl: "https://play.google.com/store/apps/details?id=app.exchange.savita&hl=en_IN",
      appStoreUrl:  "https://apps.apple.com/in/app/savita/id1664110660",
    ),
    Project(
      name: "AIRA",
      subtitle: "Multi-Agent AI Trading Assistant",
      badge: "AI/ML",
      category: "Artificial Intelligence",
      description:
      "Engineered a high-concurrency reasoning engine using parallel agent architecture for P&L, margin risk, and market sentiment analysis. Delivers Buy/Sell signals with 1h–24h price horizon predictions. Grounded AI in real-time trade data to eliminate hallucinations.",
      tags: ["Python", "LLM", "Multi-Agent", "AI/ML", "Flutter"],
      icon: "🤖",
      metrics: [
        Metric("<100ms", "Inference latency"),
        Metric("3",      "Parallel AI agents"),
        Metric("24h",    "Price horizon"),
        Metric("0",      "Hallucinations"),
      ],
      accentColor: 0xFF059669,
    ),
    Project(
      name: "Bitmet",
      subtitle: "Crypto Exchange Platform",
      badge: "LIVE",
      category: "Crypto · Real-time",
      description:
      "1,000+ users with a 4.5★ rating. Real-time order book, futures trading, copy trading, encrypted wallet with live depth charts, and low-latency data feeds powered by WebSocket streams.",
      tags: ["Flutter"],
      icon: "💱",
      metrics: [
        Metric("1K+",  "Active users"),
        Metric("4.5★", "Store rating"),
        Metric("<80ms", "Trade latency"),
        Metric("Live",  "Order book"),
      ],
      accentColor: 0xFF7C3AED,
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.app.bitmet&hl=en_IN",
      appStoreUrl:  "https://apps.apple.com/us/app/bitmet-trade-bitcoin-crypto/id6751742240",
    ),
    Project(
      name: "Inside Stadium",
      subtitle: "Fan Engagement Platform",
      badge: "SPORTS",
      category: "Sports · Entertainment",
      description:
      "Interactive stadium experience app with smart navigation, cricket mini-games, and real-time decibel tracking. Scalable UI architecture supporting fan profiles, fitness tracking, and interactive stadium maps.",
      tags: ["Flutter", "Real-time", "Maps", "Mini-Games", "BLoC"],
      icon: "🏟️",
      metrics: [
        Metric("Real-time", "Decibel tracking"),
        Metric("Multi",     "Stadium zones"),
        Metric("3+",        "Mini-games"),
        Metric("4.3★",      "User rating"),
      ],
      accentColor: 0xFFE11D48
    ),
    Project(
      name: "Food Delivery",
      subtitle: "Full-Stack Production Platform",
      badge: "FULL-STACK",
      category: "Logistics · Real-time",
      description:
      "End-to-end delivery platform: Flutter mobile app, Node.js/Express backend, real-time WebSocket tracking, PostgreSQL schema, and JWT authentication. Live driver tracking with continuous location synchronization.",
      tags: ["Flutter", "Node.js", "PostgreSQL", "WebSockets", "JWT"],
      icon: "🍔",
      metrics: [
        Metric("Real-time", "GPS tracking"),
        Metric("REST +",    "WebSocket"),
        Metric("JWT",       "Auth secured"),
        Metric("Full",      "Stack owned"),
      ],
      accentColor: 0xFFEA580C,
    ),
    Project(
      name: "Fantasy Sports",
      subtitle: "Cross-Platform Sports App",
      badge: "LIVE",
      category: "Sports · Payments",
      description:
      "Real-time match data, live contest management, dynamic leaderboards, secure payment gateway, and in-app wallet with transaction validation and fraud protection.",
      tags: ["Flutter", "REST APIs", "Leaderboards", "Payments"],
      icon: "🏆",
      metrics: [
        Metric("Live",    "Match data"),
        Metric("Secure",  "Payments")
      ],
      accentColor: 0xFF9333EA,
    ),
    Project(
      name: "Jelly Run",
      subtitle: "Ocean Adventure Game",
      badge: "GAMING",
      category: "Mobile Gaming",
      description:
      "Immersive underwater survival game featuring dynamic environments, obstacle avoidance, and treasure collection. Physics-based interactions with optimized rendering for smooth 60fps gameplay across all devices.",
      tags: ["Flutter", "Flame", "Physics", "Animations"],
      icon: "🌊",
      metrics: [
        Metric("60fps",  "Smooth gameplay"),
        Metric("Physics","Based engine"),
        Metric("Multi",  "Level worlds"),
        Metric("Cross",  "Platform"),
      ],
      accentColor: 0xFF0891B2,
    ),
  ];

  static const List<Achievement> achievements = [
    Achievement(
      icon: "🏆",
      title: "Lead a Team to Top OKR performance",
      description: "₹2,00,000 team award for 100% on-time delivery across 15 fintech projects",
    ),
    Achievement(
      icon: "📱",
      title: "15+ Published Apps",
      description: "Consistent 4.2–4.5★ ratings across App Store & Play Store",
    ),
    Achievement(
      icon: "🎤",
      title: "GDG DevFest Speaker",
      description: "Presented mobile architecture & performance best practices to 200+ developers",
    ),
    Achievement(
      icon: "🐛",
      title: "30% Crash Reduction",
      description: "Through architectural improvements, Clean Architecture migration, and robust error handling",
    ),
  ];
}

// ─────────────────────────────────────────────
// DATA CLASSES
// ─────────────────────────────────────────────

class Stat {
  final String value;
  final String label;
  const Stat({required this.value, required this.label});
}

class Metric {
  final String value;
  final String label;
  const Metric(this.value, this.label);
}

class SkillCategory {
  final String title;
  final String icon;
  final List<String> skills;
  const SkillCategory({required this.title, required this.icon, required this.skills});
}

class Experience {
  final String role;
  final String company;
  final String period;
  final String location;
  final List<String> achievements;
  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.location,
    required this.achievements,
  });
}

class Project {
  final String name;
  final String subtitle;
  final String badge;
  final String category;
  final String description;
  final List<String> tags;
  final String icon;
  final List<Metric> metrics;
  final int accentColor;
  final String? playStoreUrl;
  final String? appStoreUrl;

  const Project({
    required this.name,
    required this.subtitle,
    required this.badge,
    required this.category,
    required this.description,
    required this.tags,
    required this.icon,
    required this.metrics,
    required this.accentColor,
    this.playStoreUrl,
    this.appStoreUrl,
  });
}

class Achievement {
  final String icon;
  final String title;
  final String description;
  const Achievement({required this.icon, required this.title, required this.description});
}
