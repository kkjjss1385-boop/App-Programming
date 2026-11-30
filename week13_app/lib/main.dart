import 'package:flutter/material.dart';

import 'package:week13_app/models/tarot_card.dart';
import 'package:week13_app/services/fortune_network_service.dart';
import 'package:week13_app/widgets/fortune_bottom_sheet.dart';
import 'package:week13_app/widgets/tarot_card_widget.dart';

void main() {
  runApp(const DailyTarotApp());
}

/// The root application widget for Daily Tarot.
class DailyTarotApp extends StatelessWidget {
  /// Creates the [DailyTarotApp].
  const DailyTarotApp({super.key, this.networkService});

  /// Optional injected [FortuneNetworkService] for testing.
  final FortuneNetworkService? networkService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '오늘의 타로',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF131424),
        fontFamily: 'Pretendard',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD6D0FA),
          surface: Color(0xFF1E1F35),
        ),
      ),
      home: TarotHomeScreen(networkService: networkService),
    );
  }
}

/// Main tarot drawing screen replicating the uploaded design.
class TarotHomeScreen extends StatefulWidget {
  /// Creates the [TarotHomeScreen].
  const TarotHomeScreen({super.key, this.networkService});

  /// Optional injected [FortuneNetworkService] for testing.
  final FortuneNetworkService? networkService;

  @override
  State<TarotHomeScreen> createState() => _TarotHomeScreenState();
}

class _TarotHomeScreenState extends State<TarotHomeScreen>
    with SingleTickerProviderStateMixin {
  late final FortuneNetworkService _networkService;
  int _currentIndex = 0;
  bool _isLoadingAdvice = false;
  NetworkAdvice? _currentAdvice;

  late final AnimationController _cardAnimController;
  late final Animation<double> _cardScaleAnimation;
  late final Animation<double> _cardSlideAnimation;

  @override
  void initState() {
    super.initState();
    _networkService = widget.networkService ?? const FortuneNetworkService();

    _cardAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _cardScaleAnimation = CurvedAnimation(
      parent: _cardAnimController,
      curve: Curves.easeOutBack,
    );

    _cardSlideAnimation = Tween<double>(begin: 20.0, end: 0.0).animate(
      CurvedAnimation(parent: _cardAnimController, curve: Curves.easeOutCubic),
    );

    _cardAnimController.forward();
    _fetchNetworkAdvice();
  }

  @override
  void dispose() {
    _cardAnimController.dispose();
    super.dispose();
  }

  Future<void> _fetchNetworkAdvice() async {
    if (!mounted) {
      return;
    }
    setState(() {
      _isLoadingAdvice = true;
    });

    final NetworkAdvice advice = await _networkService.fetchDailyAdvice();

    if (!mounted) {
      return;
    }
    setState(() {
      _currentAdvice = advice;
      _isLoadingAdvice = false;
    });
  }

  void _drawNextCard() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % sampleTarotCards.length;
    });
    _cardAnimController.reset();
    _cardAnimController.forward();
    _fetchNetworkAdvice();
  }

  void _saveToLog() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '오늘의 카드 [${sampleTarotCards[_currentIndex].name}]가 보관함에 저장되었습니다.',
        ),
        backgroundColor: const Color(0xFF2C2F52),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TarotCard activeCard = sampleTarotCards[_currentIndex];

    return Scaffold(
      body: Stack(
        children: <Widget>[
          // Background subtle star glow
          Positioned(
            top: 220,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 280,
                height: 280,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: <Color>[Color(0x334E5496), Color(0x00131424)],
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Top App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Row(
                        children: const <Widget>[
                          Icon(
                            Icons.auto_awesome,
                            color: Color(0xFFE2B773),
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            '오늘의 타로',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFE2B773),
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24, width: 1),
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          color: Colors.white70,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Greeting & Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const <Widget>[
                      Text(
                        '마음을 가다듬고\n오늘의 카드를 뽑아보세요',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          height: 1.35,
                          letterSpacing: -0.5,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '깊게 숨을 쉬고, 직관에 귀 기울여보세요.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF8B8FA8),
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),

                // Cards Fan Area
                Expanded(
                  child: GestureDetector(
                    onTap: _drawNextCard,
                    behavior: HitTestBehavior.opaque,
                    child: Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: <Widget>[
                          // Background Card 1 (Left fan tilt)
                          Transform.rotate(
                            angle: -0.20,
                            origin: const Offset(0, 150),
                            child: const TarotCardBack(width: 175, height: 285),
                          ),

                          // Background Card 2 (Subtle left fan)
                          Transform.rotate(
                            angle: -0.09,
                            origin: const Offset(0, 150),
                            child: const TarotCardBack(width: 180, height: 295),
                          ),

                          // Background Card 3 (Right fan tilt)
                          Transform.rotate(
                            angle: 0.16,
                            origin: const Offset(0, 150),
                            child: const TarotCardBack(width: 175, height: 285),
                          ),

                          // Sparkle accents
                          Positioned(
                            right: -25,
                            top: 40,
                            child: const Icon(
                              Icons.auto_awesome,
                              color: Color(0xFFE2B773),
                              size: 22,
                            ),
                          ),

                          // Foreground Active Card (Interactive & Animated)
                          AnimatedBuilder(
                            animation: _cardAnimController,
                            builder: (BuildContext context, Widget? child) {
                              return Transform.translate(
                                offset: Offset(0, _cardSlideAnimation.value),
                                child: Transform.scale(
                                  scale:
                                      0.95 + 0.05 * _cardScaleAnimation.value,
                                  child: Transform.rotate(
                                    angle: 0.02,
                                    child: TarotCardFront(
                                      card: activeCard,
                                      width: 195,
                                      height: 315,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Card Divider indicator
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(width: 40, height: 1, color: Colors.white24),
                      const SizedBox(width: 12),
                      const Text(
                        '당신에게 찾아온 오늘의 카드',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8B8FA8),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(width: 40, height: 1, color: Colors.white24),
                    ],
                  ),
                ),

                // Bottom Sheet with Network Advice
                FortuneBottomSheet(
                  card: activeCard,
                  networkAdvice: _currentAdvice,
                  isLoadingAdvice: _isLoadingAdvice,
                  onRefreshAdvice: _fetchNetworkAdvice,
                  onSave: _saveToLog,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
