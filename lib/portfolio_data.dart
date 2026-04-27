import 'package:flutter/material.dart';

enum PortfolioSection { games, tech, experience, contact }

class GameProject {
  const GameProject({
    required this.title,
    required this.genre,
    required this.platform,
    required this.engine,
    required this.role,
    required this.challenge,
    required this.result,
    required this.thumbnailAssetHint,
    required this.videoAssetHint,
    required this.playWebUrl,
    required this.demoUrl,
    required this.apkUrl,
    required this.githubUrl,
    required this.caseStudyUrl,
    this.details,
  });

  final String title;
  final String genre;
  final String platform;
  final String engine;
  final String role;
  final String challenge;
  final String result;
  final String thumbnailAssetHint;
  final String videoAssetHint;
  final String playWebUrl;
  final String demoUrl;
  final String apkUrl;
  final String githubUrl;
  final String caseStudyUrl;
  final GameProjectDetails? details;
}

class GameProjectDetails {
  const GameProjectDetails({
    required this.period,
    required this.projectTitle,
    required this.role,
    required this.course,
    required this.teamSize,
    required this.description,
    required this.technologies,
    required this.supportingTools,
  });

  final String period;
  final String projectTitle;
  final String role;
  final String course;
  final String teamSize;
  final String description;
  final List<String> technologies;
  final List<String> supportingTools;
}

class SkillNode {
  const SkillNode({
    required this.title,
    required this.description,
    required this.icon,
    required this.level,
  });

  final String title;
  final String description;
  final IconData icon;
  final String level;
}

class ExperienceMilestone {
  const ExperienceMilestone({
    required this.period,
    required this.title,
    required this.company,
    required this.achievements,
  });

  final String period;
  final String title;
  final String company;
  final List<String> achievements;
}

class ContactChannel {
  const ContactChannel({
    required this.label,
    required this.value,
    required this.url,
    required this.icon,
  });

  final String label;
  final String value;
  final String url;
  final IconData icon;
}

class PortfolioContent {
  static const String profileName = 'Nhan';
  static const String profileRole = 'Game Developer';
  static const String heroBadge = 'Open for Game Developer Role';
  static const String heroHeadline = 'Hello';
  static const String heroDescription =
      'I design and ship casual games with clear gameplay loops and polished interactions '
      'for mobile and web platforms.';
  static const String heroVideoHint = 'assets/videos/hero_reel.mp4';
  static const String portraitAssetHint = 'assets/images/nhan.png';
  static const String heroPrimaryCta = 'Play Best Game';
  static const String heroSecondaryCta = 'View GitHub';
  static const String availabilityText =
      'Based in HCMC | Available for test task';

  static const List<String> quickStats = <String>[
    'Little Valley',
    'Move Stop Move',
    'Nano Growth',
    'BridgeRace',
  ];

  static const String configTitle = 'Update Content Fast';
  static const String configDescription =
      'Edit all content in lib/portfolio_data.dart. '
      'Put images in assets/images, videos in assets/videos, then update real links.';

  static const String sectionGameTitle = 'Top Projects';
  static const String sectionGameDescription =
      'A compact snapshot of projects with role, challenge, and production impact.';

  static const String sectionTechTitle = 'Developer Toolkit';
  static const String sectionTechDescription =
      'Core capabilities I use to build and polish game projects.';

  static const String sectionFitTitle = 'Why I Fit Bitcover';
  static const String sectionFitDescription =
      'Focused on mini game delivery and campaign-ready execution.';

  static const String sectionExperienceTitle = 'Experience';
  static const String sectionExperienceDescription =
      'Experience working with real team workflows and release process.';

  static const String sectionContactTitle = 'Contact';
  static const String sectionContactDescription =
      'Contact me directly by email or phone below.';

  static const List<String> fitPoints = <String>[
    'Build mini games quickly for campaign timelines and engagement KPIs.',
    'Optimize responsive gameplay for mid-range devices and web browsers.',
    'Integrate analytics, API events, and leaderboard-ready systems.',
  ];

  static const List<GameProject> games = <GameProject>[
    GameProject(
      title: 'Little Valley',
      genre: 'Farming / Cozy RPG 2D',
      platform: 'Android',
      engine: 'Unity 2D',
      role: 'Solo Developer',
      challenge:
          'Design a farming-sim style gameplay loop with inventory and day-night '
          'systems while keeping smooth interaction.',
      result:
          'Stable gameplay and modular structure for quest/map expansion. Add real '
          'metrics like FPS and session length when available.',
      thumbnailAssetHint: 'assets/gameunity/littlevalley/GameIcon.png',
      videoAssetHint: 'assets/gameunity/littlevalley/littlevalley.mp4',
      playWebUrl: '',
      demoUrl:
          'https://drive.google.com/file/d/1yU5rWi9FycEW9Dx05MFzoIMyVH6Pw1Tn/view?usp=drive_link',
      apkUrl: '',
      githubUrl: 'https://github.com/nhahn318-maker/little-valley.git',
      caseStudyUrl: '',
      details: GameProjectDetails(
        period: '11/2024 - 12/2024',
        projectTitle: 'Little Valley - 2D Farming Game (Unity, C#)',
        role: 'Solo Developer',
        course: 'Major Project (HUTECH University)',
        teamSize: '1 member',
        description:
            'Developed a feature-rich 2D farming simulation game where players manage '
            'a farm by digging, watering, planting, and harvesting crops, while also '
            'building and expanding facilities such as chicken coops and cow barns. '
            'Implemented animal care loops for feeding and collecting products like '
            'eggs and milk, NPC shop interactions for buying seeds, animals, and '
            'buildings, plus a fishing mini-game. Designed a quest system with '
            'rewards and integrated a real-time leaderboard based on total Gold to '
            'encourage progression and competition.',
        technologies: <String>[
          'Unity (2D)',
          'C#',
          'Firebase Auth',
          'Firebase Realtime Database',
          'ScriptableObject',
          'URP 2D',
          'Tilemap',
          'uGUI / TMP',
          'Object Pooling',
          'Save / Load',
        ],
        supportingTools: <String>['Git', 'Unity Editor', 'Firebase Console'],
      ),
    ),
    GameProject(
      title: 'Move Stop Move',
      genre: 'Arcade / Reaction',
      platform: 'Android',
      engine: 'Unity 3D',
      role: 'Solo Developer',
      challenge:
          'Build a stop-and-move combat loop where the player must reposition to dodge '
          'enemy attacks, then stop at the right moment to trigger auto-attacks.',
      result:
          'A focused 3D casual prototype with reusable weapon systems, shop/equip flow, '
          'and optimized runtime through pooling and data-driven setup.',
      thumbnailAssetHint:
          'assets/gameunity/movestopmove/movestopmove_basic_icon.png',
      videoAssetHint: 'assets/gameunity/movestopmove/MoveStopMove.mp4',
      playWebUrl: '',
      demoUrl:
          'https://drive.google.com/file/d/1ZzaGo7oZik9HAVBecGbUon5iPLxjodj7/view?usp=drive_link',
      apkUrl: '',
      githubUrl: 'https://github.com/nhahn318-maker/movestopmove.git',
      caseStudyUrl: '',
      details: GameProjectDetails(
        period: '11/2024 - 11/2024',
        projectTitle: '3D Casual Move Stop Move (Unity, C#)',
        role: 'Solo Developer | Training: HB Academy',
        course: 'Unity Game Development (HB Academy)',
        teamSize: '1 member',
        description:
            'Designed and developed a 3D casual game where the character '
            'auto-attacks while standing still, so the player must move to avoid hits '
            'and stop at the correct timing to fight back. Built dynamic prefab-based '
            'level flow without scene reloads, implemented local data setup for '
            'weapons and items, and created an in-game shop with buy/equip flows for '
            'weapons and skins.',
        technologies: <String>[
          'Unity',
          'C#',
          'ScriptableObject',
          'PlayerPrefs',
          'Object Pooling',
          'Singleton Pattern',
          'UI Manager',
          'Dynamic Prefab Spawning',
          'Shop / Equip System',
        ],
        supportingTools: <String>['Git', 'Unity Editor'],
      ),
    ),
    GameProject(
      title: 'Nano Growth',
      genre: 'Survival / Growth Action',
      platform: 'Android',
      engine: 'Unity 2D',
      role: 'Gameplay Programmer',
      challenge:
          'Tune growth progression, enemy pressure, and movement responsiveness '
          'so short sessions still feel rewarding.',
      result:
          'A playable prototype with clear risk-reward loop and fast readability. '
          'Ready to iterate with retention metrics.',
      thumbnailAssetHint:
          'assets/gameunity/nano_growth/nano_growth_icon_v2.png',
      videoAssetHint: 'assets/gameunity/nano_growth/SuperSlimeInspired.mp4',
      playWebUrl: '',
      demoUrl:
          'https://drive.google.com/file/d/10X5vXlOK8_iB8OH_fk4luKaWtyk9Tlt7/view?usp=drive_link',
      apkUrl: '',
      githubUrl: 'https://github.com/nhahn318-maker/Nano-Growth.git',
      caseStudyUrl: '',
    ),
    GameProject(
      title: 'BridgeRace',
      genre: 'Arcade / Competitive',
      platform: 'Android',
      engine: 'Unity 3D',
      role: 'Solo Developer',
      challenge:
          'Create a readable collect-and-build race loop with smooth joystick control, '
          'competitive pacing, and believable bot behavior.',
      result:
          'Delivered a 3D casual race prototype where players gather bricks, build '
          'bridges automatically, and compete against bots to finish first.',
      thumbnailAssetHint:
          'assets/gameunity/bridgerace/icon_bridgerace_basic.png',
      videoAssetHint: 'assets/gameunity/bridgerace/BridgeRace.mp4',
      playWebUrl: '',
      demoUrl:
          'https://drive.google.com/file/d/1PpRNLXRG_ZAzqm450WiJSxwVNPMjAGc-/view?usp=drive_link',
      apkUrl: '',
      githubUrl: 'https://github.com/nhahn318/test',
      caseStudyUrl: '',
      details: GameProjectDetails(
        period: '10/2024 - 11/2024',
        projectTitle: '3D Bridge Race (Unity, C#)',
        role: 'Solo Developer | Training: HB Academy',
        course: 'Unity Game Development (HB Academy)',
        teamSize: '1 member',
        description:
            'Built a 3D casual bridge-race game where the player collects bricks, '
            'carries them to bridge zones, and automatically lays paths to cross gaps '
            'and reach the finish line before opponents. The project focused on '
            'responsive movement, readable race flow, and basic AI competition.',
        technologies: <String>[
          'Unity',
          'C#',
          'Joystick Controller',
          'State Machine',
          'NavMesh',
          'ScriptableObject',
          'Bot AI',
        ],
        supportingTools: <String>['Git', 'Unity Editor'],
      ),
    ),
    GameProject(
      title: 'StackMaker',
      genre: 'Arcade / Stack Runner',
      platform: 'Android',
      engine: 'Unity 3D',
      role: 'Solo Developer',
      challenge:
          'Build a clean stack-and-run loop with readable color collection, bridge '
          'spending, and simple map logic in a 3D environment.',
      result:
          'Created a compact 3D casual prototype focused on movement, brick pickup, '
          'and bridge traversal with straightforward win conditions.',
      thumbnailAssetHint:
          'assets/gameunity/stackmaker/Screenshot 2026-04-21 180405.png',
      videoAssetHint: 'assets/gameunity/stackmaker/StackMaker.mp4',
      playWebUrl: '',
      demoUrl:
          'https://drive.google.com/file/d/1rejxUwFX7PfDVF-Yf_7bhOtikLOYcA8A/view?usp=drive_link',
      apkUrl: '',
      githubUrl: 'https://github.com/nhahn318/StackMaker',
      caseStudyUrl: '',
      details: GameProjectDetails(
        period: '10/2024 - 10/2024',
        projectTitle: '3D Casual StackMaker (Unity, C#)',
        role: 'Solo Developer | Training: HB Academy',
        course: 'Unity Game Development (HB Academy)',
        teamSize: '1 member',
        description:
            'Developed a 3D casual game where the player moves through the map to pick '
            'up matching-color bricks, then spends those bricks while crossing bridge '
            'sections to reach the goal. The project helped strengthen understanding of '
            'movement interaction, object logic separation, and simple 3D level rules.',
        technologies: <String>[
          'Unity',
          'C#',
          'Raycast',
          '3D Physics',
          'Visual / Logic Separation',
          '3D Tilemap',
        ],
        supportingTools: <String>['Git', 'Unity Editor'],
      ),
    ),
  ];

  static const List<SkillNode> skillNodes = <SkillNode>[
    SkillNode(
      title: 'Gameplay Systems',
      description:
          'State machine, spawn logic, collision, save/load progression.',
      icon: Icons.sports_esports,
      level: 'Advanced',
    ),
    SkillNode(
      title: 'Performance',
      description:
          'Profile frame time, reduce jank, keep interaction responsive.',
      icon: Icons.speed,
      level: 'Advanced',
    ),
    SkillNode(
      title: 'Architecture',
      description:
          'Feature-first structure, reusable components, maintainable codebase.',
      icon: Icons.account_tree,
      level: 'Advanced',
    ),
    SkillNode(
      title: 'Release Workflow',
      description:
          'Git flow, QA handoff, issue fix cycle, deployment checklist.',
      icon: Icons.rocket_launch,
      level: 'Intermediate',
    ),
    SkillNode(
      title: 'Analytics Hooks',
      description:
          'Gameplay events, funnel tracking, score and retention events.',
      icon: Icons.query_stats,
      level: 'Intermediate',
    ),
    SkillNode(
      title: 'Cross-Platform',
      description: 'One codebase for Android, iOS, and web with adaptive UI.',
      icon: Icons.devices,
      level: 'Advanced',
    ),
  ];

  static const List<ExperienceMilestone> experiences = <ExperienceMilestone>[
    ExperienceMilestone(
      period: '2025 - Present',
      title: 'Mobile Developer Intern',
      company: 'TMA Solutions',
      achievements: <String>[
        'Worked with team workflow: ticket tracking, review cycle, and bug lifecycle.',
        'Improved UI logic and handled sprint issues.',
        'Strengthened codebase maintenance and collaboration with mentor and QA.',
      ],
    ),
    ExperienceMilestone(
      period: '2024 - Present',
      title: 'Indie Game Projects',
      company: 'Personal Portfolio',
      achievements: <String>[
        'Built multiple 2D game projects from prototype to playable state.',
        'Designed gameplay loops, UI flow, and scalable project structure.',
        'Prepared playable demos for Game Developer applications.',
      ],
    ),
  ];

  static const List<ContactChannel> contacts = <ContactChannel>[
    ContactChannel(
      label: 'Email',
      value: 'tranthiennhan2128@gmail.com',
      url: 'mailto:tranthiennhan2128@gmail.com',
      icon: Icons.mail_outline,
    ),
    ContactChannel(
      label: 'Phone',
      value: '0349305397',
      url: 'tel:0349305397',
      icon: Icons.phone_outlined,
    ),
    ContactChannel(
      label: 'GitHub',
      value: 'github.com/nhahn318-maker',
      url: 'https://github.com/nhahn318-maker',
      icon: Icons.code,
    ),
    ContactChannel(
      label: 'LinkedIn',
      value: 'Chua cap nhat',
      url: '',
      icon: Icons.business_center,
    ),
  ];
}
