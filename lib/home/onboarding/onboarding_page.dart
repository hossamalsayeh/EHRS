import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/first_screen.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  static const String _seenKey = 'onboarding_seen';

  static Future<bool> hasSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_seenKey) ?? false;
  }

  static Future<void> _markSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_seenKey, true);
  }

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  late final List<_OnboardingSlide> _slides = [
    _OnboardingSlide(
      image: 'assets/images/onboarding/onboard_1.jpg',
      titleKey: 'onboard_title_1',
      descKey: 'onboard_desc_1',
    ),
    _OnboardingSlide(
      image: 'assets/images/onboarding/onboard_2.jpg',
      titleKey: 'onboard_title_2',
      descKey: 'onboard_desc_2',
    ),
    _OnboardingSlide(
      image: 'assets/images/onboarding/onboard_3.jpg',
      titleKey: 'onboard_title_3',
      descKey: 'onboard_desc_3',
    ),
  ];

  void _goNext() {
    if (_currentPage < _slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    await OnboardingPage._markSeen();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const FirstScreen()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final bool isLast = _currentPage == _slides.length - 1;
    final screenH = MediaQuery.of(context).size.height;
    final bool isArabic = LocaleHelper.currentLanguage == 'ar';

    return ValueListenableBuilder<String?>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              children: [
                // ── Background image slider (top ~60% of screen) ──
                SizedBox(
                  height: screenH * 0.6,
                  width: double.infinity,
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _slides.length,
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    itemBuilder: (context, index) {
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            _slides[index].image,
                            fit: BoxFit.cover,
                          ),
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.transparent,
                                    Colors.white.withOpacity(0.0),
                                    Colors.white,
                                  ],
                                  stops: const [0.0, 0.6, 0.85, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // ── Language toggle (top right, instead of Skip) ──
                SafeArea(
                  child: Align(
                    alignment:
                        isArabic ? Alignment.topLeft : Alignment.topRight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: r.w(16),
                        left: r.w(16),
                        top: r.h(8),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          LocaleHelper.toggleLanguage();
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: r.w(14),
                            vertical: r.h(6),
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(r.w(20)),
                          ),
                          child: Text(
                            isArabic ? 'English' : 'العربية',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: r.sp(13),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Bottom white card: title, desc, dots, button ──
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(
                      r.w(28),
                      r.h(28),
                      r.w(28),
                      r.h(28),
                    ),
                    decoration: const BoxDecoration(color: Colors.white),
                    child: SafeArea(
                      top: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // بدون AnimatedSwitcher - تغيير فوري بدون لاج
                          Text(
                            LocaleHelper.tr(_slides[_currentPage].titleKey),
                            style: TextStyle(
                              fontSize: r.sp(24),
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: r.h(10)),
                          Text(
                            LocaleHelper.tr(_slides[_currentPage].descKey),
                            style: TextStyle(
                              fontSize: r.sp(14),
                              color: Colors.grey.shade600,
                              height: 1.5,
                            ),
                          ),
                          SizedBox(height: r.h(24)),

                          // dots
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(_slides.length, (i) {
                                final active = i == _currentPage;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  margin:
                                      EdgeInsets.symmetric(horizontal: r.w(4)),
                                  width: active ? r.w(22) : r.w(8),
                                  height: r.h(8),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? AppTheme.primaryColor
                                        : Colors.grey.shade300,
                                    borderRadius:
                                        BorderRadius.circular(r.w(10)),
                                  ),
                                );
                              }),
                            ),
                          ),
                          SizedBox(height: r.h(20)),

                          _buildButtonsRow(r, isLast),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildButtonsRow(Responsive r, bool isLast) {
    if (isLast) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _finish,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: r.h(16)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(r.w(14)),
            ),
            elevation: 0,
          ),
          child: Text(
            LocaleHelper.tr('onboard_get_started'),
            style: TextStyle(
              fontSize: r.sp(15),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _finish,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black87,
              padding: EdgeInsets.symmetric(vertical: r.h(15)),
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(r.w(14)),
              ),
            ),
            child: Text(
              LocaleHelper.tr('onboard_skip'),
              style: TextStyle(
                fontSize: r.sp(15),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        SizedBox(width: r.w(12)),
        Expanded(
          child: ElevatedButton(
            onPressed: _goNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: r.h(15)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(r.w(14)),
              ),
              elevation: 0,
            ),
            child: Text(
              LocaleHelper.tr('onboard_next'),
              style: TextStyle(
                fontSize: r.sp(15),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OnboardingSlide {
  final String image;
  final String titleKey;
  final String descKey;

  _OnboardingSlide({
    required this.image,
    required this.titleKey,
    required this.descKey,
  });
}
