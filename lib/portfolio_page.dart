import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_palette.dart';
import 'game_details_page.dart';
import 'portfolio_data.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  void _scrollProjects() {
    final BuildContext? target = _projectsKey.currentContext;
    if (target == null) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 460),
      curve: Curves.easeOutCubic,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
    );
  }

  void _scrollContact() {
    final BuildContext? target = _contactKey.currentContext;
    if (target == null) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 460),
      curve: Curves.easeOutCubic,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
  }

  String _findContactUrl(String label) {
    for (final ContactChannel item in PortfolioContent.contacts) {
      if (item.label.toLowerCase() == label.toLowerCase()) {
        return item.url;
      }
    }
    return '';
  }

  Future<void> _openLink(String url) async {
    final String trimmed = url.trim();
    if (trimmed.isEmpty) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Link is not configured yet. Update portfolio_data.dart',
          ),
        ),
      );
      return;
    }

    final Uri? uri = Uri.tryParse(trimmed);
    if (uri == null) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid link: $trimmed')));
      return;
    }

    final bool launched = await launchUrl(
      uri,
      mode: LaunchMode.platformDefault,
    );
    if (!launched && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Cannot open link: $trimmed')));
    }
  }

  Future<void> _openGameDetails(GameProject game) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder:
            (BuildContext context) =>
                GameDetailsPage(game: game, onOpenLink: _openLink),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double horizontalPadding =
        width >= 1320
            ? 26
            : width >= 980
            ? 18
            : 12;

    // One-page scaffold with large breathing space to match the mockup feel.
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: const _PagePixelBackdropPainter()),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                14,
                horizontalPadding,
                28,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1220),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _TopNavbar(
                        onHome: _scrollTop,
                        onProjects: _scrollProjects,
                        onContact: _scrollContact,
                      ),
                      const SizedBox(height: 22),
                      _HeroSection(
                        onViewProjects: _scrollProjects,
                        onContact: _scrollContact,
                        onOpenGithub:
                            () => _openLink(_findContactUrl('GitHub')),
                        onOpenLinkedIn:
                            () => _openLink(_findContactUrl('LinkedIn')),
                      ),
                      const SizedBox(height: 34),
                      Container(
                        key: _projectsKey,
                        child: _FeaturedProjectsSection(
                          onOpenDetails: _openGameDetails,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        key: _contactKey,
                        child: _ContactSection(onOpenLink: _openLink),
                      ),
                      const SizedBox(height: 18),
                      const _FooterBar(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopNavbar extends StatelessWidget {
  const _TopNavbar({
    required this.onHome,
    required this.onProjects,
    required this.onContact,
  });

  final VoidCallback onHome;
  final VoidCallback onProjects;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final bool compact = MediaQuery.sizeOf(context).width < 840;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: AppPalette.heroBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x14122B52),
            blurRadius: 22,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          const _BrandIdentity(),
          const Spacer(),
          if (!compact) ...<Widget>[
            _NavItem(label: 'HOME', onTap: onHome),
            _NavItem(label: 'PROJECTS', onTap: onProjects),
          ] else
            PopupMenuButton<String>(
              tooltip: 'Menu',
              icon: const Icon(Icons.menu_rounded, color: AppPalette.textDark),
              onSelected: (String value) {
                if (value == 'HOME') {
                  onHome();
                  return;
                }
                if (value == 'PROJECTS') {
                  onProjects();
                  return;
                }
                onContact();
              },
              itemBuilder:
                  (BuildContext context) => const <PopupMenuEntry<String>>[
                    PopupMenuItem<String>(value: 'HOME', child: Text('HOME')),
                    PopupMenuItem<String>(
                      value: 'PROJECTS',
                      child: Text('PROJECTS'),
                    ),
                    PopupMenuItem<String>(
                      value: 'CONTACT',
                      child: Text('CONTACT'),
                    ),
                  ],
            ),
        ],
      ),
    );
  }
}

class _BrandIdentity extends StatelessWidget {
  const _BrandIdentity();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[Color(0xFF4F79D9), Color(0xFF2A4E9A)],
            ),
          ),
          child: const Icon(Icons.person, size: 20, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Text(
          '${PortfolioContent.profileName.toUpperCase()} | ${PortfolioContent.profileRole.toUpperCase()}',
          style: GoogleFonts.pressStart2p(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: AppPalette.textDark,
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Text(
            label,
            style: GoogleFonts.pressStart2p(
              fontSize: 10,
              color: AppPalette.textDark,
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.onViewProjects,
    required this.onContact,
    required this.onOpenGithub,
    required this.onOpenLinkedIn,
  });

  final VoidCallback onViewProjects;
  final VoidCallback onContact;
  final VoidCallback onOpenGithub;
  final VoidCallback onOpenLinkedIn;

  static const String _heroImagePath = 'assets/images/newbackground.png';
  static const String _fallbackImagePath = 'assets/images/mainbackground.png';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.heroBackground,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppPalette.lineBlue),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool mobile = constraints.maxWidth < 900;

            if (mobile) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _HeroIntro(
                      onViewProjects: onViewProjects,
                      onContact: onContact,
                      onOpenGithub: onOpenGithub,
                      onOpenLinkedIn: onOpenLinkedIn,
                    ),
                    const SizedBox(height: 16),
                    AspectRatio(
                      aspectRatio: 672 / 320,
                      child: Image.asset(
                        _heroImagePath,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        filterQuality: FilterQuality.none,
                        errorBuilder:
                            (
                              BuildContext context,
                              Object error,
                              StackTrace? stackTrace,
                            ) => Image.asset(
                              _fallbackImagePath,
                              fit: BoxFit.contain,
                              alignment: Alignment.center,
                              filterQuality: FilterQuality.none,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return SizedBox(
              height: constraints.maxWidth / 2.8,
              child: Stack(
                children: <Widget>[
                  // Extend 60px xuá»‘ng dÆ°á»›i khung â†’ ClipRRect cáº¯t white padding
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    bottom: -55,
                    child: Image.asset(
                      _heroImagePath,
                      fit: BoxFit.cover,
                      alignment: Alignment.bottomCenter,
                      filterQuality: FilterQuality.none,
                      errorBuilder:
                          (
                            BuildContext context,
                            Object error,
                            StackTrace? stackTrace,
                          ) => Image.asset(
                            _fallbackImagePath,
                            fit: BoxFit.cover,
                            alignment: Alignment.bottomCenter,
                            filterQuality: FilterQuality.none,
                          ),
                    ),
                  ),
                  // Text overlay on top-left
                  Positioned(
                    left: 24,
                    top: 20,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: constraints.maxWidth * 0.44,
                      ),
                      child: _HeroIntro(
                        onViewProjects: onViewProjects,
                        onContact: onContact,
                        onOpenGithub: onOpenGithub,
                        onOpenLinkedIn: onOpenLinkedIn,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeroIntro extends StatelessWidget {
  const _HeroIntro({
    required this.onViewProjects,
    required this.onContact,
    required this.onOpenGithub,
    required this.onOpenLinkedIn,
  });

  final VoidCallback onViewProjects;
  final VoidCallback onContact;
  final VoidCallback onOpenGithub;
  final VoidCallback onOpenLinkedIn;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 450),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppPalette.softPanelBlue,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppPalette.lineBlue),
            ),
            child: Text(
              'WELCOME!',
              style: GoogleFonts.pressStart2p(
                fontSize: 9,
                color: AppPalette.primaryBlue,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'HELLO!\nI AM NHAN',
            style: textTheme.headlineLarge?.copyWith(
              color: AppPalette.textDark,
              height: 1.02,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'GAME DEVELOPER PORTFOLIO',
            style: GoogleFonts.pressStart2p(
              fontSize: 10,
              color: AppPalette.textMutedDark,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Building polished playable experiences for mobile and web.',
            style: textTheme.bodyMedium?.copyWith(
              color: AppPalette.textMutedDark,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: <Widget>[
              _HeroButton(
                label: 'VIEW PROJECTS',
                icon: Icons.gamepad_rounded,
                filled: true,
                onTap: onViewProjects,
              ),
              _HeroButton(
                label: 'CONTACT',
                icon: Icons.mail_outline,
                onTap: onContact,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              _SocialIconButton(
                icon: Icons.code_rounded,
                onTap: onOpenGithub,
                tooltip: 'GitHub',
              ),
              const SizedBox(width: 8),
              _SocialIconButton(
                icon: Icons.business_center_rounded,
                onTap: onOpenLinkedIn,
                tooltip: 'LinkedIn',
              ),
              const SizedBox(width: 8),
              _SocialIconButton(
                icon: Icons.mail_outline_rounded,
                onTap: onContact,
                tooltip: 'Email',
              ),
            ],
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.filled = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: filled ? Colors.white : AppPalette.primaryBlue,
        backgroundColor:
            filled ? AppPalette.primaryBlue : AppPalette.softPanelBlue,
        side: BorderSide(
          color: filled ? AppPalette.primaryBlue : AppPalette.lineBlue,
          width: 1.4,
        ),
        textStyle: GoogleFonts.pressStart2p(
          fontSize: 9,
          fontWeight: FontWeight.w400,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }
}

class _SocialIconButton extends StatelessWidget {
  const _SocialIconButton({
    required this.icon,
    required this.onTap,
    required this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Ink(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppPalette.softPanelBlue,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppPalette.lineBlue),
          ),
          child: Icon(icon, size: 18, color: AppPalette.primaryBlue),
        ),
      ),
    );
  }
}

class _FeaturedProjectsSection extends StatefulWidget {
  const _FeaturedProjectsSection({required this.onOpenDetails});

  final Future<void> Function(GameProject game) onOpenDetails;

  @override
  State<_FeaturedProjectsSection> createState() =>
      _FeaturedProjectsSectionState();
}

class _FeaturedProjectsSectionState extends State<_FeaturedProjectsSection> {
  int _startIndex = 0;

  void _previousPage(int visibleCount, int total) {
    if (total <= visibleCount) {
      return;
    }
    setState(() {
      final int prevIndex = _startIndex - visibleCount;
      if (prevIndex < 0) {
        _startIndex = ((total - 1) ~/ visibleCount) * visibleCount;
      } else {
        _startIndex = prevIndex;
      }
    });
  }

  void _nextPage(int visibleCount, int total) {
    if (total <= visibleCount) {
      return;
    }
    setState(() {
      final int nextIndex = _startIndex + visibleCount;
      _startIndex = nextIndex >= total ? 0 : nextIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<GameProject> games = PortfolioContent.games;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      decoration: BoxDecoration(
        color: AppPalette.softPanelBlue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppPalette.lineBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final int columns =
                  constraints.maxWidth >= 1080
                      ? 3
                      : constraints.maxWidth >= 700
                      ? 2
                      : 1;
              final int total = games.length;
              final int safeStart =
                  total == 0 ? 0 : _startIndex.clamp(0, total - 1);
              final bool canPaginate = total > columns;
              const double gap = 12;
              const double arrowSize = 36;
              const double arrowGap = 10;
              final double arrowsWidth =
                  canPaginate ? (arrowSize * 2) + (arrowGap * 2) : 0;
              final double contentWidth = (constraints.maxWidth - arrowsWidth)
                  .clamp(0, double.infinity);
              final double tileWidth =
                  (contentWidth - (columns - 1) * gap) / columns;
              final int end = (safeStart + columns).clamp(0, total);
              final List<GameProject> visibleGames = games.sublist(
                safeStart,
                end,
              );

              Widget buildPagerButton({
                required IconData icon,
                required String tooltip,
                required VoidCallback onTap,
              }) {
                return Tooltip(
                  message: tooltip,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: onTap,
                    child: Ink(
                      width: arrowSize,
                      height: arrowSize,
                      decoration: BoxDecoration(
                        color: AppPalette.softPanelBlue,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppPalette.lineBlue),
                      ),
                      child: Icon(
                        icon,
                        size: 18,
                        color: AppPalette.primaryBlue,
                      ),
                    ),
                  ),
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  if (canPaginate)
                    buildPagerButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: 'Previous projects',
                      onTap: () => _previousPage(columns, total),
                    ),
                  if (canPaginate) const SizedBox(width: arrowGap),
                  Expanded(
                    child: Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children:
                          visibleGames.map((GameProject game) {
                            return SizedBox(
                              width: tileWidth,
                              child: _ProjectTile(
                                key: ValueKey<String>(game.title),
                                game: game,
                                onOpenDetails: widget.onOpenDetails,
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                  if (canPaginate) const SizedBox(width: arrowGap),
                  if (canPaginate)
                    buildPagerButton(
                      icon: Icons.arrow_forward_rounded,
                      tooltip: 'Next projects',
                      onTap: () => _nextPage(columns, total),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProjectTile extends StatefulWidget {
  const _ProjectTile({
    super.key,
    required this.game,
    required this.onOpenDetails,
  });

  final GameProject game;
  final Future<void> Function(GameProject game) onOpenDetails;

  @override
  State<_ProjectTile> createState() => _ProjectTileState();
}

class _ProjectTileState extends State<_ProjectTile> {
  static const double _legacyDetailsHeight = 140;

  bool _isHovering = false;
  bool get _useIconOnlyCard {
    final String video = widget.game.videoAssetHint.toLowerCase();
    final String thumbnail = widget.game.thumbnailAssetHint.toLowerCase();
    return video.contains('assets/gameunity/') ||
        thumbnail.contains('assets/gameunity/');
  }

  @override
  void didUpdateWidget(covariant _ProjectTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.game.title != widget.game.title ||
        oldWidget.game.videoAssetHint != widget.game.videoAssetHint ||
        oldWidget.game.thumbnailAssetHint != widget.game.thumbnailAssetHint) {
      _isHovering = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool iconOnlyCard = _useIconOnlyCard;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double previewHeight = constraints.maxWidth * 9 / 16;
        final double iconOnlyHeight = previewHeight + _legacyDetailsHeight;

        final Widget previewStack = Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Container(color: const Color(0xFFCCDDF7)),
            Image.asset(
              widget.game.thumbnailAssetHint,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.none,
              errorBuilder:
                  (BuildContext ctx, Object err, StackTrace? st) => Container(
                    color: const Color(0xFF8FB7F2),
                    alignment: Alignment.center,
                    child: Text(
                      'NO THUMBNAIL',
                      style: GoogleFonts.pressStart2p(
                        fontSize: 9,
                        color: Colors.white,
                      ),
                    ),
                  ),
            ),
            if (iconOnlyCard)
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.90),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppPalette.lineBlue.withValues(alpha: 0.95),
                    ),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x1A122B52),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              widget.game.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleMedium?.copyWith(
                                color: AppPalette.textDark,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.game.genre,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(
                                color: AppPalette.textMutedDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: AppPalette.primaryBlue.withValues(alpha: 0.75),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );

        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => widget.onOpenDetails(widget.game),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: iconOnlyCard ? Colors.transparent : AppPalette.cardBlue,
                borderRadius: BorderRadius.circular(20),
                border:
                    iconOnlyCard
                        ? Border.all(
                          color:
                              _isHovering
                                  ? AppPalette.primaryBlue.withValues(
                                    alpha: 0.35,
                                  )
                                  : Colors.transparent,
                          width: _isHovering ? 1.2 : 0.0,
                        )
                        : Border.all(
                          color:
                              _isHovering
                                  ? AppPalette.primaryBlue.withValues(
                                    alpha: 0.45,
                                  )
                                  : AppPalette.lineBlue.withValues(alpha: 0.55),
                          width: _isHovering ? 1.5 : 1.0,
                        ),
                boxShadow:
                    _isHovering
                        ? <BoxShadow>[
                          BoxShadow(
                            color: AppPalette.primaryBlue.withValues(
                              alpha: 0.10,
                            ),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                          const BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ]
                        : const <BoxShadow>[
                          BoxShadow(
                            color: Color(0x0D122B52),
                            blurRadius: 10,
                            offset: Offset(0, 3),
                          ),
                        ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  MouseRegion(
                    onEnter:
                        (_) => setState(() {
                          _isHovering = true;
                        }),
                    onExit:
                        (_) => setState(() {
                          _isHovering = false;
                        }),
                    cursor: SystemMouseCursors.click,
                    child: ClipRRect(
                      borderRadius:
                          iconOnlyCard
                              ? BorderRadius.circular(20)
                              : const BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                      child:
                          iconOnlyCard
                              ? SizedBox(
                                height: iconOnlyHeight,
                                child: previewStack,
                              )
                              : AspectRatio(
                                aspectRatio: 16 / 9,
                                child: previewStack,
                              ),
                    ),
                  ),
                  if (!iconOnlyCard)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            widget.game.title,
                            style: textTheme.titleMedium?.copyWith(
                              color: AppPalette.textDark,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppPalette.primaryBlue.withValues(
                                alpha: 0.10,
                              ),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: AppPalette.primaryBlue.withValues(
                                  alpha: 0.22,
                                ),
                              ),
                            ),
                            child: Text(
                              widget.game.genre.toUpperCase(),
                              style: GoogleFonts.pressStart2p(
                                fontSize: 7,
                                color: AppPalette.primaryBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PagePixelBackdropPainter extends CustomPainter {
  const _PagePixelBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final Paint bg = Paint()..color = const Color(0xFFD9E5F9);
    canvas.drawRect(Offset.zero & size, bg);

    final Paint dot = Paint()..color = const Color(0xFFC6D7F5);
    for (double x = 8; x < size.width; x += 32) {
      for (double y = 8; y < size.height; y += 32) {
        canvas.drawRect(Rect.fromLTWH(x, y, 3, 3), dot);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class _FooterBar extends StatelessWidget {
  const _FooterBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Text(
        '(c) 2026 ${PortfolioContent.profileName}',
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: AppPalette.textMutedDark),
      ),
    );
  }
}

class _ContactSection extends StatelessWidget {
  const _ContactSection({required this.onOpenLink});

  final Future<void> Function(String url) onOpenLink;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<ContactChannel> contacts = PortfolioContent.contacts;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      decoration: BoxDecoration(
        color: AppPalette.softPanelBlue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppPalette.lineBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            PortfolioContent.sectionContactTitle.toUpperCase(),
            style: GoogleFonts.pressStart2p(
              fontSize: 10,
              color: AppPalette.primaryBlue,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            PortfolioContent.sectionContactDescription,
            style: textTheme.bodyLarge?.copyWith(
              color: AppPalette.textMutedDark,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children:
                contacts.map((ContactChannel item) {
                  final bool canOpen = item.url.trim().isNotEmpty;
                  return SizedBox(
                    width: 260,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: canOpen ? () => onOpenLink(item.url) : null,
                      child: Ink(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppPalette.cardBlue,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppPalette.lineBlue),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppPalette.heroBackground,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppPalette.lineBlue),
                              ),
                              child: Icon(
                                item.icon,
                                color: AppPalette.primaryBlue,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    item.label.toUpperCase(),
                                    style: GoogleFonts.pressStart2p(
                                      fontSize: 7,
                                      color: AppPalette.primaryBlue,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item.value,
                                    style: textTheme.bodyLarge?.copyWith(
                                      color: AppPalette.textDark,
                                      fontWeight: FontWeight.w700,
                                      height: 1.55,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }
}
