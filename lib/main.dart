import 'dart:async';
import 'dart:math' as math;

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_options.dart';
import 'package:practice_web/animation/animated_background.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:practice_web/utils/constants.dart';
import 'package:practice_web/views/about_me_view.dart';
import 'package:practice_web/views/contact_me_view.dart';
import 'package:practice_web/views/experience_view.dart';
import 'package:practice_web/views/home_view.dart';
import 'package:practice_web/views/languages_view.dart';
import 'package:practice_web/views/methodology_view.dart';
import 'package:practice_web/views/partners_view.dart';
import 'package:practice_web/views/projects_view.dart';
import 'package:practice_web/views/qualification_view.dart';
import 'package:practice_web/views/reviews_view.dart';
import 'package:practice_web/views/services_view.dart';

late final Future<void> _firebaseInitFuture;

Future<void> _initFirebase() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase asynchronously without blocking initial render.
  _firebaseInitFuture = _initFirebase();
  unawaited(_firebaseInitFuture);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ehsan Portfolio',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      ),
      home: const MyWebApp(),
    );
  }
}

class MyWebApp extends StatefulWidget {
  const MyWebApp({super.key});

  @override
  State<MyWebApp> createState() => _MyWebAppState();
}

class _MyWebAppState extends State<MyWebApp> {
  final ScrollController _scrollController = ScrollController();

  final List<GlobalKey> _keys = List.generate(15, (_) => GlobalKey());
  late final List<ValueNotifier<bool>> _sectionVisible;

  final ValueNotifier<int> _activeIndex = ValueNotifier<int>(0);
  final ValueNotifier<bool> _showBackToTop = ValueNotifier<bool>(false);

  bool _scrollCheckScheduled = false;
  bool _isReady = false;
  bool _setupStarted = false;

  @override
  void initState() {
    super.initState();
    _sectionVisible = List.generate(
      15,
      (index) => ValueNotifier<bool>(index == 0),
    );
    _scrollController.addListener(_scheduleScrollCheck);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_setupStarted) {
      _setupStarted = true;
      _preparePortfolio();
    }
  }

  Future<void> _preparePortfolio() async {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    await Future.wait([
      _firebaseInitFuture.timeout(
        const Duration(milliseconds: 800),
        onTimeout: () {},
      ),
      precacheImage(
        const AssetImage('assets/images/main.pic.png'),
        context,
      ).catchError((_) {}),
      if (!reduceMotion) Future.delayed(const Duration(milliseconds: 450)),
    ]);

    if (!mounted) return;
    setState(() => _isReady = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _updateScrollState();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scheduleScrollCheck);
    _scrollController.dispose();
    _activeIndex.dispose();
    _showBackToTop.dispose();
    for (final notifier in _sectionVisible) {
      notifier.dispose();
    }
    super.dispose();
  }

  /// Coalesces scroll events to at most one layout inspection per frame.
  void _scheduleScrollCheck() {
    if (_scrollCheckScheduled) return;
    _scrollCheckScheduled = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _scrollCheckScheduled = false;
      if (mounted) _updateScrollState();
    });
  }

  void _updateScrollState() {
    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    final shouldShowBackToTop = offset > 500;
    if (_showBackToTop.value != shouldShowBackToTop) {
      _showBackToTop.value = shouldShowBackToTop;
    }

    final viewportHeight = _scrollController.position.viewportDimension;
    final revealThreshold = viewportHeight * 0.85;
    final activeThreshold = viewportHeight * 0.3;
    int closestIndex = 0;

    for (int i = 0; i < _keys.length; i++) {
      final ctx = _keys[i].currentContext;
      if (ctx == null) continue;
      final renderObj = ctx.findRenderObject();
      if (renderObj is! RenderBox || !renderObj.attached) continue;

      final position = renderObj.localToGlobal(Offset.zero).dy;

      if (!_sectionVisible[i].value && position <= revealThreshold) {
        _sectionVisible[i].value = true;
      }

      if (position <= activeThreshold) {
        closestIndex = i;
      }
    }

    final navIndex = _getNavIndex(closestIndex);
    if (_activeIndex.value != navIndex) {
      _activeIndex.value = navIndex;
    }
  }

  int _getNavIndex(int internalIndex) {
    if (internalIndex <= 0) return 0; // Home
    if (internalIndex <= 2) return 1; // About
    if (internalIndex == 3) return 2; // Journey
    if (internalIndex <= 6) return 3; // Projects
    if (internalIndex == 7) return 4; // Services
    if (internalIndex <= 10) return 5; // Skills
    if (internalIndex == 11) return 6; // Education
    if (internalIndex == 12) return 7; // Reviews
    return 8; // Contact
  }

  void _onMenuClick(int navIndex) {
    int internalIndex = 0;
    switch (navIndex) {
      case 0:
        internalIndex = 0;
        break;
      case 1:
        internalIndex = 1;
        break;
      case 2:
        internalIndex = 3;
        break;
      case 3:
        internalIndex = 4;
        break;
      case 4:
        internalIndex = 7;
        break;
      case 5:
        internalIndex = 8;
        break;
      case 6:
        internalIndex = 11;
        break;
      case 7:
        internalIndex = 12;
        break;
      case 8:
        internalIndex = 13;
        break;
    }

    final targetContext = _keys[internalIndex].currentContext;
    if (targetContext != null) {
      final reduceMotion = AppMotion.reduceMotion(context);
      Scrollable.ensureVisible(
        targetContext,
        duration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 650),
        curve: AppMotion.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.sizeOf(context).width < 900;
    final bool reduceMotion = AppMotion.reduceMotion(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: !_isReady
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: RepaintBoundary(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: AppColors.background.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(20),
                    border:
                        Border.all(color: Colors.white.withValues(alpha: 0.1)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ValueListenableBuilder<int>(
                    valueListenable: _activeIndex,
                    builder: (context, activeIndex, _) {
                      return AppBar(
                        backgroundColor: Colors.transparent,
                        elevation: 0,
                        scrolledUnderElevation: 0,
                        centerTitle: false,
                        title: _buildLogo(),
                        actions: isMobile
                            ? null
                            : [
                                _navItem("Home", 0, activeIndex),
                                _navItem("About", 1, activeIndex),
                                _navItem("Journey", 2, activeIndex),
                                _navItem("Projects", 3, activeIndex),
                                _navItem("Services", 4, activeIndex),
                                _navItem("Skills", 5, activeIndex),
                                _navItem("Education", 6, activeIndex),
                                _navItem("Reviews", 7, activeIndex),
                                _navItem("Contact", 8, activeIndex),
                                const SizedBox(width: 20),
                              ],
                      );
                    },
                  ),
                ),
              ),
            ),
      drawer: (isMobile && _isReady) ? _buildDrawer() : null,
      floatingActionButton: !_isReady
          ? null
          : ValueListenableBuilder<bool>(
              valueListenable: _showBackToTop,
              builder: (context, show, _) {
                if (!show) return const SizedBox.shrink();
                return FloatingActionButton(
                  mini: true,
                  onPressed: () => _onMenuClick(0),
                  backgroundColor: AppColors.surface,
                  tooltip: 'Back to top',
                  child:
                      const Icon(Icons.keyboard_arrow_up, color: Colors.white),
                );
              },
            ),
      body: Stack(
        children: [
          // Global Persistent Background
          const DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
            child: SizedBox.expand(),
          ),
          const AnimatedBackground(),

          // Smooth transition from centered startup loader to portfolio
          AnimatedSwitcher(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 350),
            switchInCurve: AppMotion.easeOut,
            switchOutCurve: AppMotion.easeOut,
            child: !_isReady
                ? const _StartupLoader(key: ValueKey('startup_loader'))
                : SingleChildScrollView(
                    key: const ValueKey('portfolio_content'),
                    controller: _scrollController,
            child: Column(
              children: [
                RepaintBoundary(child: HomeView(key: _keys[0])),
                const SizedBox(height: 100),

                // About Section with Stats tracked separately
                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[1],
                    builder: (context, animateAbout, _) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _sectionVisible[2],
                        builder: (context, animateStats, _) {
                          return AboutMeView(
                            key: _keys[1],
                            animate: animateAbout,
                            statsKey: _keys[2],
                            animateStats: animateStats,
                          );
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 100),

                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[3],
                    builder: (context, animate, _) {
                      return ExperienceView(key: _keys[3], animate: animate);
                    },
                  ),
                ),
                const SizedBox(height: 100),

                // Projects Section with rows tracked separately
                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[4],
                    builder: (context, animateRow1, _) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _sectionVisible[5],
                        builder: (context, animateRow2, _) {
                          return ValueListenableBuilder<bool>(
                            valueListenable: _sectionVisible[6],
                            builder: (context, animateRow3, _) {
                              return ProjectsView(
                                key: _keys[4],
                                animateRow1: animateRow1,
                                row2Key: _keys[5],
                                animateRow2: animateRow2,
                                row3Key: _keys[6],
                                animateRow3: animateRow3,
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 100),

                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[7],
                    builder: (context, animate, _) {
                      return ServicesView(key: _keys[7], animate: animate);
                    },
                  ),
                ),
                const SizedBox(height: 100),

                // Methodology Section with Core and Tools tracked separately
                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[8],
                    builder: (context, animateCore, _) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _sectionVisible[9],
                        builder: (context, animateTools, _) {
                          return MethodologyView(
                            key: _keys[8],
                            animateCore: animateCore,
                            toolsKey: _keys[9],
                            animateTools: animateTools,
                          );
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 100),

                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[10],
                    builder: (context, animate, _) {
                      return LanguagesView(key: _keys[10], animate: animate);
                    },
                  ),
                ),
                const SizedBox(height: 50),

                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[11],
                    builder: (context, animate, _) {
                      return QualificationView(key: _keys[11], animate: animate);
                    },
                  ),
                ),
                const SizedBox(height: 50),

                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[12],
                    builder: (context, animate, _) {
                      return ReviewsView(key: _keys[12], animate: animate);
                    },
                  ),
                ),
                const SizedBox(height: 50),

                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[14],
                    builder: (context, animate, _) {
                      return PartnersView(key: _keys[14], animate: animate);
                    },
                  ),
                ),
                const SizedBox(height: 50),

                RepaintBoundary(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _sectionVisible[13],
                    builder: (context, animate, _) {
                      return ContactMeView(
                        key: _keys[13],
                        animate: animate,
                        onFooterNav: _onMenuClick,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text(
            "E",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 20,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text("Ehsan", style: AppStyles.logo),
      ],
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: AppColors.background,
      child: ValueListenableBuilder<int>(
        valueListenable: _activeIndex,
        builder: (context, activeIndex, _) {
          return ListView(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("EHSAN", style: AppStyles.logo.copyWith(fontSize: 24)),
                      Text(
                        "PORTFOLIO",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _drawerItem("Home", 0, Icons.home_outlined, activeIndex),
              _drawerItem("About", 1, Icons.person_outline, activeIndex),
              _drawerItem("Journey", 2, Icons.trending_up, activeIndex),
              _drawerItem("Projects", 3, Icons.work_outline, activeIndex),
              _drawerItem("Services", 4, Icons.bolt_outlined, activeIndex),
              _drawerItem("Skills", 5, Icons.code_outlined, activeIndex),
              _drawerItem("Education", 6, Icons.history_outlined, activeIndex),
              _drawerItem("Reviews", 7, Icons.star_outline, activeIndex),
              _drawerItem("Contact", 8, Icons.mail_outline, activeIndex),
            ],
          );
        },
      ),
    );
  }

  Widget _drawerItem(String title, int index, IconData icon, int activeIndex) {
    final bool isActive = activeIndex == index;
    return ListTile(
      leading: Icon(icon, color: isActive ? AppColors.primary : Colors.white),
      title: Text(
        title,
        style: TextStyle(
          color: isActive ? AppColors.primary : Colors.white,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        _onMenuClick(index);
      },
    );
  }

  Widget _navItem(String title, int index, int activeIndex) {
    final bool isActive = activeIndex == index;
    final duration = AppMotion.reduceMotion(context)
        ? Duration.zero
        : AppMotion.hoverDuration;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: InkWell(
        onTap: () => _onMenuClick(index),
        borderRadius: BorderRadius.circular(8),
        hoverColor: AppColors.primary.withValues(alpha: 0.08),
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primary.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: AppStyles.navItem.copyWith(
                  color: isActive ? AppColors.primary : Colors.white,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                ),
              ),
              AnimatedContainer(
                duration: duration,
                curve: AppMotion.easeOut,
                height: 2,
                width: isActive ? 20 : 0,
                margin: const EdgeInsets.only(top: 4),
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StartupLoader extends StatefulWidget {
  const _StartupLoader({super.key});

  @override
  State<_StartupLoader> createState() => _StartupLoaderState();
}

class _StartupLoaderState extends State<_StartupLoader>
    with SingleTickerProviderStateMixin {
  static const List<Color> _dotColors = [
    AppColors.primary,
    Color(0xFF818CF8),
    AppColors.secondary,
    AppColors.accent,
  ];

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduceMotion(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = AppMotion.reduceMotion(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 24,
            child: reduceMotion
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_dotColors.length, (i) {
                      return Padding(
                        padding: EdgeInsets.only(
                          right: i == _dotColors.length - 1 ? 0 : 8,
                        ),
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _dotColors[i],
                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    }),
                  )
                : AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(_dotColors.length, (i) {
                          final double phase =
                              (_controller.value * 2 * math.pi) - (i * 0.75);
                          final double wave = (math.sin(phase) + 1) * 0.5;
                          final double dy = -7.0 * wave;
                          final double opacity = 0.45 + 0.55 * wave;

                          return Padding(
                            padding: EdgeInsets.only(
                              right: i == _dotColors.length - 1 ? 0 : 8,
                            ),
                            child: Transform.translate(
                              offset: Offset(0, dy),
                              child: Opacity(
                                opacity: opacity,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: _dotColors[i],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 14),
          Text(
            "EHSAN",
            style: AppStyles.sectionTag.copyWith(
              color: AppColors.textSecondary.withValues(alpha: 0.85),
              letterSpacing: 3,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
