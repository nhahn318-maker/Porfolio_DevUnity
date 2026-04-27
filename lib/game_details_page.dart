import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

import 'app_palette.dart';
import 'portfolio_data.dart';

class GameDetailsPage extends StatelessWidget {
  const GameDetailsPage({
    super.key,
    required this.game,
    required this.onOpenLink,
  });

  final GameProject game;
  final Future<void> Function(String url) onOpenLink;

  @override
  Widget build(BuildContext context) {
    final GameProjectDetails? details = game.details;
    final List<_ActionLink> links =
        <_ActionLink>[
          _ActionLink('GitHub', Icons.code_rounded, game.githubUrl),
          _ActionLink('Demo', Icons.play_circle_outline_rounded, game.demoUrl),
          _ActionLink('Play Web', Icons.public_rounded, game.playWebUrl),
          _ActionLink('APK', Icons.android_rounded, game.apkUrl),
          _ActionLink('Case Study', Icons.article_outlined, game.caseStudyUrl),
        ].where((_ActionLink item) => item.url.trim().isNotEmpty).toList();

    final List<String> technologies =
        details?.technologies ??
        <String>[game.engine, game.platform, game.role].where((String item) {
          return item.trim().isNotEmpty;
        }).toList();
    final List<String> supportingTools =
        details?.supportingTools ?? const <String>['Git', 'Unity Editor'];

    return Scaffold(
      body: Stack(
        children: <Widget>[
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: const _DetailsBackdropPainter()),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _DetailsTopBar(title: game.title),
                      const SizedBox(height: 18),
                      _HeroCard(
                        game: game,
                        details: details,
                        links: links,
                        onOpenLink: onOpenLink,
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (
                          BuildContext context,
                          BoxConstraints constraints,
                        ) {
                          final bool stacked = constraints.maxWidth < 980;
                          final Widget leftColumn = Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                              _SectionCard(
                                title: 'Project Description',
                                child: Text(
                                  details?.description ??
                                      '${game.challenge} ${game.result}',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.copyWith(
                                    color: AppPalette.textDark,
                                    height: 1.75,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              _SectionCard(
                                title: 'Outcome',
                                child: Text(
                                  game.result,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.copyWith(
                                    color: AppPalette.textDark,
                                    height: 1.7,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              _SectionCard(
                                title: 'Supporting Tools',
                                child: Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children:
                                      supportingTools
                                          .map(
                                            (String item) =>
                                                _TagChip(label: item),
                                          )
                                          .toList(),
                                ),
                              ),
                              const SizedBox(height: 18),
                              _SectionCard(
                                title: 'Technologies Used',
                                child: Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children:
                                      technologies
                                          .map(
                                            (String item) =>
                                                _TagChip(label: item),
                                          )
                                          .toList(),
                                ),
                              ),
                            ],
                          );

                          final Widget rightColumn = Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                              _SectionCard(
                                title: 'Project Facts',
                                child: _FactsSummary(
                                  items: <_FactItem>[
                                    _FactItem(
                                      'Period',
                                      details?.period ?? 'Updating soon',
                                    ),
                                    _FactItem(
                                      'Role',
                                      details?.role ?? game.role,
                                    ),
                                    _FactItem(
                                      'Course',
                                      details?.course ?? 'Personal project',
                                    ),
                                    _FactItem(
                                      'Team Size',
                                      details?.teamSize ?? '1 member',
                                    ),
                                    _FactItem('Platform', game.platform),
                                    _FactItem('Engine', game.engine),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),
                              _SectionCard(
                                title: 'Core Challenge',
                                child: Text(
                                  game.challenge,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.copyWith(
                                    color: AppPalette.textDark,
                                    height: 1.7,
                                  ),
                                ),
                              ),
                            ],
                          );

                          if (stacked) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                leftColumn,
                                const SizedBox(height: 18),
                                rightColumn,
                              ],
                            );
                          }

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Expanded(flex: 7, child: leftColumn),
                              const SizedBox(width: 18),
                              Expanded(flex: 5, child: rightColumn),
                            ],
                          );
                        },
                      ),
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

class _DetailsTopBar extends StatelessWidget {
  const _DetailsTopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppPalette.heroBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppPalette.lineBlue),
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
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_rounded),
            style: IconButton.styleFrom(
              backgroundColor: AppPalette.softPanelBlue,
              foregroundColor: AppPalette.textDark,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'PROJECT DETAILS',
                  style: GoogleFonts.pressStart2p(
                    fontSize: 9,
                    color: AppPalette.primaryBlue,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppPalette.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.game,
    required this.details,
    required this.links,
    required this.onOpenLink,
  });

  final GameProject game;
  final GameProjectDetails? details;
  final List<_ActionLink> links;
  final Future<void> Function(String url) onOpenLink;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppPalette.cardBlue,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppPalette.lineBlue),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool stacked = constraints.maxWidth < 900;
          final Widget media = ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: _DetailsMediaPreview(game: game),
            ),
          );

          final Widget content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppPalette.softPanelBlue,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppPalette.lineBlue),
                ),
                child: Text(
                  details?.period ?? 'PROJECT SNAPSHOT',
                  style: GoogleFonts.pressStart2p(
                    fontSize: 8,
                    color: AppPalette.primaryBlue,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                details?.projectTitle ?? game.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppPalette.textDark,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  _TagChip(label: game.genre),
                  _TagChip(label: game.platform),
                  _TagChip(label: game.engine),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                details?.role ?? game.role,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppPalette.textDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                details?.course ?? 'Personal project',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppPalette.textMutedDark,
                  height: 1.65,
                ),
              ),
              if (links.isNotEmpty) ...<Widget>[
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children:
                      links.map((_ActionLink link) {
                        return FilledButton.tonalIcon(
                          onPressed: () => onOpenLink(link.url),
                          icon: Icon(link.icon, size: 18),
                          label: Text(link.label),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppPalette.softPanelBlue,
                            foregroundColor: AppPalette.textDark,
                            side: const BorderSide(color: AppPalette.lineBlue),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 13,
                            ),
                            textStyle: GoogleFonts.pressStart2p(fontSize: 8),
                          ),
                        );
                      }).toList(),
                ),
              ],
            ],
          );

          if (stacked) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[media, const SizedBox(height: 18), content],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(flex: 8, child: media),
              const SizedBox(width: 22),
              Expanded(flex: 5, child: content),
            ],
          );
        },
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppPalette.cardBlue,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppPalette.lineBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title.toUpperCase(),
            style: GoogleFonts.pressStart2p(
              fontSize: 9,
              color: AppPalette.primaryBlue,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _DetailsMediaPreview extends StatefulWidget {
  const _DetailsMediaPreview({required this.game});

  final GameProject game;

  @override
  State<_DetailsMediaPreview> createState() => _DetailsMediaPreviewState();
}

class _DetailsMediaPreviewState extends State<_DetailsMediaPreview> {
  VideoPlayerController? _controller;
  bool _isHovering = false;
  bool _isLoading = false;
  bool _videoFailed = false;

  bool get _canPreviewVideo => widget.game.videoAssetHint.trim().isNotEmpty;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _ensureController() async {
    if (!_canPreviewVideo ||
        _controller != null ||
        _isLoading ||
        _videoFailed) {
      return;
    }

    _isLoading = true;
    final VideoPlayerController controller = VideoPlayerController.asset(
      widget.game.videoAssetHint,
    );

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _controller = controller;
      });
    } catch (_) {
      await controller.dispose();
      if (mounted) {
        setState(() {
          _videoFailed = true;
        });
      }
    } finally {
      _isLoading = false;
    }
  }

  Future<void> _handleEnter() async {
    setState(() {
      _isHovering = true;
    });
    await _ensureController();
    final VideoPlayerController? controller = _controller;
    if (!mounted || !_isHovering || controller == null) {
      return;
    }
    await controller.seekTo(Duration.zero);
    await controller.play();
  }

  Future<void> _handleExit() async {
    setState(() {
      _isHovering = false;
    });
    final VideoPlayerController? controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    await controller.pause();
    await controller.seekTo(Duration.zero);
  }

  @override
  Widget build(BuildContext context) {
    final bool videoReady =
        _controller != null && _controller!.value.isInitialized;

    return MouseRegion(
      onEnter: (_) => _handleEnter(),
      onExit: (_) => _handleExit(),
      cursor: SystemMouseCursors.click,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Image.asset(
            widget.game.thumbnailAssetHint,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.none,
            errorBuilder:
                (BuildContext context, Object error, StackTrace? stackTrace) =>
                    Container(
                      color: AppPalette.softPanelBlue,
                      alignment: Alignment.center,
                      child: Text(
                        'NO PREVIEW',
                        style: GoogleFonts.pressStart2p(
                          fontSize: 10,
                          color: AppPalette.primaryBlue,
                        ),
                      ),
                    ),
          ),
          if (videoReady)
            AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: _isHovering ? 1 : 0,
              child: ColoredBox(
                color: Colors.black,
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _controller!.value.size.width,
                    height: _controller!.value.size.height,
                    child: VideoPlayer(_controller!),
                  ),
                ),
              ),
            ),
          Positioned(
            right: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'HOVER TO PLAY',
                style: GoogleFonts.pressStart2p(
                  fontSize: 7,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FactsSummary extends StatelessWidget {
  const _FactsSummary({required this.items});

  final List<_FactItem> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool singleColumn = constraints.maxWidth < 430;
        final List<Widget> rows = <Widget>[];

        for (int index = 0; index < items.length; index += 2) {
          final _FactItem left = items[index];
          final _FactItem? right =
              index + 1 < items.length ? items[index + 1] : null;

          rows.add(
            singleColumn
                ? Column(
                  children: <Widget>[
                    _FactBlock(item: left),
                    if (right != null) ...<Widget>[
                      const SizedBox(height: 12),
                      _FactBlock(item: right),
                    ],
                  ],
                )
                : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(child: _FactBlock(item: left)),
                    const SizedBox(width: 16),
                    Expanded(
                      child:
                          right != null
                              ? _FactBlock(item: right)
                              : const SizedBox.shrink(),
                    ),
                  ],
                ),
          );

          if (index + 2 < items.length) {
            rows.add(
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Container(
                  height: 1,
                  color: AppPalette.lineBlue.withValues(alpha: 0.75),
                ),
              ),
            );
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}

class _FactBlock extends StatelessWidget {
  const _FactBlock({required this.item});

  final _FactItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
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
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppPalette.textDark,
            fontWeight: FontWeight.w700,
            height: 1.55,
          ),
        ),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppPalette.heroBackground,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppPalette.lineBlue),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppPalette.textDark,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ActionLink {
  const _ActionLink(this.label, this.icon, this.url);

  final String label;
  final IconData icon;
  final String url;
}

class _FactItem {
  const _FactItem(this.label, this.value);

  final String label;
  final String value;
}

class _DetailsBackdropPainter extends CustomPainter {
  const _DetailsBackdropPainter();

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
