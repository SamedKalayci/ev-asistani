import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/app_localizations.dart';
import '../providers/onboarding_provider.dart';

/// Uygulamayı ilk kez yükleyen kullanıcılar için modern ve şık tanıtım ekranı.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  static const int _totalPages = 4;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    HapticFeedback.mediumImpact();
    await ref.read(onboardingProvider.notifier).completeOnboarding();
  }

  void _nextPage() {
    HapticFeedback.lightImpact();
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    final slides = [
      _SlideData(
        icon: Icons.cottage_rounded,
        color: const Color(0xFF10B981),
        accentColor: const Color(0xFF059669),
        title: l10n.onboardingTitle1,
        description: l10n.onboardingDesc1,
        chips: [
          '👨‍👩‍👧‍👦 ${l10n.onboardingChip1A}',
          '⚡ ${l10n.onboardingChip1B}',
        ],
      ),
      _SlideData(
        icon: Icons.verified_user_rounded,
        color: const Color(0xFF3B82F6),
        accentColor: const Color(0xFF2563EB),
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDesc2,
        chips: [
          '📄 ${l10n.onboardingChip2A}',
          '⏰ ${l10n.onboardingChip2B}',
        ],
      ),
      _SlideData(
        icon: Icons.account_balance_wallet_rounded,
        color: const Color(0xFFF59E0B),
        accentColor: const Color(0xFFD97706),
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDesc3,
        chips: [
          '📊 ${l10n.onboardingChip3A}',
          '🍎 ${l10n.onboardingChip3B}',
        ],
      ),
      _SlideData(
        icon: Icons.shopping_bag_rounded,
        color: const Color(0xFF8B5CF6),
        accentColor: const Color(0xFF7C3AED),
        title: l10n.onboardingTitle4,
        description: l10n.onboardingDesc4,
        chips: [
          '🛒 ${l10n.onboardingChip4A}',
          '⚡ ${l10n.onboardingChip4B}',
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // ── Üst Bar (Logo & Geç Butonu) ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageHorizontal,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            borderRadius: AppRadius.borderMd,
                          ),
                          child: const Icon(
                            Icons.home_work_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: Text(
                            l10n.appName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.titleMedium.copyWith(
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _finishOnboarding,
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                    ),
                    child: Text(
                      l10n.onboardingSkip,
                      style: AppTypography.labelLarge.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Sayfa İçeriği (PageView) ─────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return _SlideView(
                    slide: slide,
                    isDark: isDark,
                  );
                },
              ),
            ),

            // ── Alt Kontrol Alanı (Noktalar & Buton) ──────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.md,
                AppSpacing.pageHorizontal,
                AppSpacing.xl,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Sayfa Noktacıkları (Dots Indicator)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_totalPages, (i) {
                      final isSelected = i == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isSelected ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : colorScheme.outlineVariant.withValues(alpha: 0.5),
                          borderRadius: AppRadius.borderFull,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Ana Eylem Butonu (İleri / Başla)
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shadowColor: AppColors.primary.withValues(alpha: 0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.borderLg,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _currentPage == _totalPages - 1
                                ? l10n.onboardingStart
                                : l10n.onboardingNext,
                            style: AppTypography.titleMedium.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Icon(
                            _currentPage == _totalPages - 1
                                ? Icons.rocket_launch_rounded
                                : Icons.arrow_forward_rounded,
                            size: 20,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideData {
  const _SlideData({
    required this.icon,
    required this.color,
    required this.accentColor,
    required this.title,
    required this.description,
    required this.chips,
  });

  final IconData icon;
  final Color color;
  final Color accentColor;
  final String title;
  final String description;
  final List<String> chips;
}

class _SlideView extends StatelessWidget {
  const _SlideView({
    required this.slide,
    required this.isDark,
  });

  final _SlideData slide;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.pageHorizontal),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // İkon ve Çember Halosu
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      slide.color.withValues(alpha: isDark ? 0.28 : 0.20),
                      slide.color.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      slide.color,
                      slide.accentColor,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: slide.accentColor.withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon(
                  slide.icon,
                  size: 54,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Başlık
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: AppTypography.headlineMedium.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
              height: 1.25,
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Açıklama
          Text(
            slide.description,
            textAlign: TextAlign.center,
            style: AppTypography.bodyLarge.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Özellik Etiketleri (Pill Chips)
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            alignment: WrapAlignment.center,
            children: slide.chips.map((chipText) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.65),
                  borderRadius: AppRadius.borderFull,
                  border: Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  chipText,
                  style: AppTypography.labelMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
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
