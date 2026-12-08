import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ev_asistani/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/currency_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/config/ad_config.dart';
import '../../../core/controllers/purchase_controller.dart';
import '../../../core/providers/ad_provider.dart';
import '../../../core/providers/purchase_provider.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/models/family_model.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/app_header.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/authenticated_storage_image.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/user_avatar.dart';
import '../providers/family_provider.dart';
import '../repository/family_repository.dart';
import '../widgets/link_account_bottom_sheet.dart';
import '../widgets/profile_edit_bottom_sheet.dart';
import '../widgets/profile_setting_tile.dart';
import '../../finance/widgets/account_form_bottom_sheet.dart';
import '../../finance/widgets/quick_notes_management_page.dart';
import '../../finance/screens/category_budgets_screen.dart';
import '../../../core/utils/l10n_helper.dart';
import '../../premium/widgets/paywall_bottom_sheet.dart';

/// Profil ve Evim Aile Yönetimi Ekranı (ProfileScreen).
/// Real-time Firestore & Firebase Auth senkronizasyonu ile.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _isAccountActionInProgress = false;

  // ── Ev Adını Düzenle Diyaloğu ──────────────────────────────────────────

  Future<void> _showEditHomeNameDialog(String currentName) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: currentName);
    final formKey = GlobalKey<FormState>();

    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.editHomeNameTitle),
        content: Form(
          key: formKey,
          child: AppTextField(
            label: l10n.editHomeNameLabel,
            hintText: l10n.editHomeNameHint,
            controller: controller,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? l10n.homeNameRequired
                : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(null),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(ctx).pop(controller.text.trim());
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );

    if (newName != null && newName.isNotEmpty && mounted) {
      await ref
          .read(familyNotifierProvider.notifier)
          .updateFamilyName(newName);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.homeNameUpdatedToast),
            backgroundColor: AppColors.primary,
          ),
        );
      }
    }
  }

  // ── Tema Seçimi Diyaloğu ─────────────────────────────────────────────

  void _showThemeSelectorDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentThemeMode = ref.read(themeModeProvider);

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(
            l10n.themeSelection,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildThemeOption(ctx, ThemeMode.system, l10n.themeSystem, currentThemeMode == ThemeMode.system),
              const Divider(height: 1),
              _buildThemeOption(ctx, ThemeMode.light, l10n.themeLight, currentThemeMode == ThemeMode.light),
              const Divider(height: 1),
              _buildThemeOption(ctx, ThemeMode.dark, l10n.themeDark, currentThemeMode == ThemeMode.dark),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.cancel),
            ),
          ],
        );
      },
    );
  }

  Widget _buildThemeOption(
    BuildContext context,
    ThemeMode mode,
    String label,
    bool isSelected,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: colorScheme.onSurface,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle_rounded, color: colorScheme.primary)
          : null,
      onTap: () {
        ref.read(themeModeProvider.notifier).setThemeMode(mode);
        Navigator.of(context).pop();
      },
    );
  }

  String _translateRole(BuildContext context, String? rawRole, bool isOwner) {
    final l10n = AppLocalizations.of(context)!;
    if (rawRole == null || rawRole.isEmpty) {
      return isOwner ? l10n.roleHouseOwner : l10n.userRoleLabel;
    }
    String cleanRole = rawRole;
    if (cleanRole.contains(' ')) {
      final parts = cleanRole.split(' ');
      if (parts.length > 1 && !RegExp(r'^[a-zA-ZğüşıöçĞÜŞİÖÇ]').hasMatch(parts.first)) {
        cleanRole = parts.sublist(1).join(' ');
      }
    }
    final lower = cleanRole.toLowerCase();
    if (lower.contains('ev sahibi') || lower.contains('house owner') || lower == 'owner') {
      return l10n.roleHouseOwner;
    } else if (lower.contains('anne') || lower.contains('mother')) {
      return l10n.roleMother;
    } else if (lower.contains('baba') || lower.contains('father')) {
      return l10n.roleFather;
    } else if (lower.contains('çocuk') || lower.contains('child')) {
      return l10n.roleChild;
    } else if (lower.contains('arkadaşı') || lower.contains('roommate')) {
      return l10n.roleRoommate;
    } else if (lower.contains('sakini') || lower.contains('other') || lower.contains('diğer')) {
      return l10n.roleOtherResident;
    }
    return cleanRole;
  }

  // ── Çıkış Yap / Misafir Çıkışı ───────────────────────────────────────────

  Future<void> _handleSignOut() async {
    if (_isAccountActionInProgress) return;
    final l10n = AppLocalizations.of(context)!;
    final user = ref.read(firebaseAuthProvider).currentUser;
    if (user == null) return;

    final isAnonymous = user.isAnonymous;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          isAnonymous ? l10n.signOutAnonymousTitle : l10n.signOut,
        ),
        content: Text(
          isAnonymous ? l10n.signOutAnonymousDesc : l10n.signOutConfirmDesc,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          if (isAnonymous)
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop(false);
                LinkAccountBottomSheet.show(context);
              },
              child: Text(l10n.linkAccountBtn),
            ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.signOut),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final activeUser = ref.read(firebaseAuthProvider).currentUser;
    if (activeUser == null) return;

    final authRepo = ref.read(authRepositoryProvider);
    final currentFamily = ref.read(currentFamilyProvider).valueOrNull;

    setState(() => _isAccountActionInProgress = true);
    try {
      if (activeUser.isAnonymous) {
        await authRepo.deleteAccount(
          uid: activeUser.uid,
          currentFamily: currentFamily,
        );
      } else {
        await authRepo.signOut();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.accountDeleteFailed(e.toString()),
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isAccountActionInProgress = false);
      }
    }
  }

  // ── Hesabımı Sil ──────────────────────────────────────────────────────────

  Future<void> _deleteAccount() async {
    if (_isAccountActionInProgress) return;
    final l10n = AppLocalizations.of(context)!;
    final user = ref.read(firebaseAuthProvider).currentUser;
    if (user == null) return;

    final providers = user.providerData.map((p) => p.providerId).toSet();
    final needsPassword = !user.isAnonymous &&
        !providers.contains('google.com') &&
        !providers.contains('apple.com') &&
        providers.contains('password');
    final passwordController = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteAccount),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.deleteAccountConfirmDesc),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.deleteAccountSubNotice,
              style: AppTypography.bodySmall.copyWith(
                color: Theme.of(ctx).colorScheme.onSurfaceVariant,
              ),
            ),
            if (needsPassword) ...[
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: l10n.currentPasswordLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.deleteAccountConfirmBtn),
          ),
        ],
      ),
    );

    final password = passwordController.text;
    passwordController.dispose();

    if (confirmed == true && mounted) {
      final authRepo = ref.read(authRepositoryProvider);
      final currentFamily = ref.read(currentFamilyProvider).valueOrNull;
      setState(() => _isAccountActionInProgress = true);
      try {
        await authRepo.deleteAccount(
          uid: user.uid,
          currentFamily: currentFamily,
          password: needsPassword ? password : null,
        );
      } catch (e) {
        final errStr = e.toString();
        if (errStr.contains('reauth-cancelled')) {
          return;
        }
        if (errStr.contains('requires-recent-login')) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.deleteAccountReauthNotice),
                backgroundColor: AppColors.error,
                duration: const Duration(seconds: 5),
              ),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.accountDeleteFailed(e.toString())),
                backgroundColor: AppColors.error,
              ),
            );
          }
        }
      } finally {
        if (mounted) {
          setState(() => _isAccountActionInProgress = false);
        }
      }
    }
  }

  // ── Dil Seçimi Diyaloğu ───────────────────────────────────────────────────

  void _showLanguageSelectorDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.read(localeProvider);

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(
            l10n.selectLanguage,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < LocaleNotifier.activeLanguages.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  _buildLanguageOption(
                    ctx,
                    LocaleNotifier.activeLanguages[i].code,
                    LocaleNotifier.activeLanguages[i].displayLabel,
                    currentLocale.languageCode == LocaleNotifier.activeLanguages[i].code,
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.cancel),
            ),
          ],
        );
      },
    );
  }

  // ── Para Birimi Seçimi Diyaloğu ──────────────────────────────────────────────

  void _showCurrencySelectorDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentCurrency = ref.read(currencyProvider);

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(
            l10n.currencySelection,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: AppCurrency.values.map((currency) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildCurrencyOption(
                      ctx,
                      currency,
                      '${currency.name} (${currency.symbol})',
                      currentCurrency == currency,
                    ),
                    if (currency != AppCurrency.values.last) const Divider(height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.cancel),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCurrencyOption(
    BuildContext context,
    AppCurrency currency,
    String label,
    bool isSelected,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: colorScheme.onSurface,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle_rounded, color: colorScheme.primary)
          : null,
      onTap: () {
        ref.read(currencyProvider.notifier).setCurrency(currency);
        Navigator.of(context).pop();
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String code,
    String name,
    bool isSelected,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      title: Text(
        name,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: colorScheme.onSurface,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle_rounded, color: colorScheme.primary)
          : null,
      onTap: () {
        ref.read(localeProvider.notifier).setLocale(code);
        Navigator.of(context).pop();
      },
    );
  }

  // ── Davet Kodunu Kopyala ──────────────────────────────────────────────────

  void _copyInviteCode(String code) {
    final l10n = AppLocalizations.of(context)!;
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.inviteCodeCopiedToast(code)),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ── Aile Oluşturma Diyaloğu ───────────────────────────────────────────────

  Future<void> _showCreateFamilyDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final roleController = TextEditingController(text: l10n.roleHouseOwner);
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<Map<String, String>?>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text(l10n.createNewHomeTitle),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.createNewHomeDesc),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: l10n.homeNameLabel,
                    hintText: l10n.homeNameHint,
                    controller: controller,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? l10n.homeNameRequired : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // Rol Adı — serbest metin girişi + hızlı öneri chip'leri
                  TextFormField(
                    controller: roleController,
                    decoration: InputDecoration(
                      labelText: l10n.roleInHomeLabel,
                      hintText: l10n.roleHouseOwner,
                      border: OutlineInputBorder(
                        borderRadius: AppRadius.borderMd,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  // Hızlı Seçim Chip'leri
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      l10n.roleHouseOwner,
                      l10n.roleMother,
                      l10n.roleFather,
                      l10n.roleChild,
                      l10n.roleRoommate,
                    ].map((role) => ActionChip(
                      label: Text(role, style: AppTypography.labelSmall),
                      onPressed: () => setState(() => roleController.text = role),
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                    )).toList(),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(null),
                child: Text(l10n.cancel),
              ),
              FilledButton.icon(
                icon: const Icon(Icons.add_home_rounded, size: 18),
                label: Text(l10n.createHome),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.of(ctx).pop({'name': controller.text.trim(), 'role': roleController.text.trim().isEmpty ? l10n.roleHouseOwner : roleController.text.trim()});
                  }
                },
              ),
            ],
          );
        },
      ),
    );

    if (result != null && mounted) {
      final familyName = result['name']!;
      final familyRole = result['role']!;

      final isPro = ref.read(isProUserProvider);

      Future<void> executeCreate() async {
        if (!mounted) return;
        await ref
            .read(familyNotifierProvider.notifier)
            .createFamily(familyName);
            
        // Rolü güncelle
        final user = ref.read(userProvider).valueOrNull;
        if (user != null) {
          await ref.read(firestoreServiceProvider).updateUserProfile(user.uid, {'familyRole': familyRole});
        }

        final state = ref.read(familyNotifierProvider);
        if (state.hasError && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.errorWithDetails(state.error.toString())),
              backgroundColor: AppColors.error,
            ),
          );
        } else {
          // Başarılıysa geçiş reklamı göster
          if (AdConfig.enableFamilyCreationInterstitial && !isPro) {
            unawaited(ref.read(adServiceProvider).showInterstitialAd());
          }
        }
      }

      await executeCreate();
    }
  }

  String _mapInviteError(AppLocalizations l10n, Object error) {
    if (error is FamilyInviteException) {
      switch (error.reason) {
        case 'invite-expired':
          return l10n.inviteCodeExpiredError;
        case 'invite-used':
        case 'invite-revoked':
          return l10n.inviteCodeUsedError;
        case 'invite-invalid':
          return l10n.inviteCodeInvalidError;
        case 'already-in-family':
          return l10n.inviteAlreadyInFamilyError;
        case 'already-member':
          return l10n.inviteAlreadyMemberError;
        case 'rate-limited':
          return l10n.inviteRateLimitedError;
        case 'permission-denied':
          return l10n.inviteOwnerOnlyError;
      }
    }
    return l10n.errorWithDetails(error.toString());
  }

  // ── Davet Kodu İle Katılma Diyaloğu ───────────────────────────────────────

  Future<void> _showJoinFamilyDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String? selectedRole = '🏠 ${l10n.roleRoommate}'; // Varsayılan

    final result = await showDialog<Map<String, String>?>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text(l10n.joinFamilyTitle),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.joinFamilyDesc),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: l10n.inviteCode,
                    hintText: l10n.inviteCodeExampleHint,
                    controller: controller,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return l10n.inviteCodeRequired;
                      if (v.trim().length != 10) return l10n.inviteCodeInvalid;
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    value: selectedRole,
                    decoration: InputDecoration(
                      labelText: l10n.roleInHomeLabel,
                      border: OutlineInputBorder(
                        borderRadius: AppRadius.borderMd,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: [
                      DropdownMenuItem(value: '👑 ${l10n.roleHouseOwner}', child: Text('👑 ${l10n.roleHouseOwner}')),
                      DropdownMenuItem(value: '👨‍👩‍👧 ${l10n.roleMother}', child: Text('👨‍👩‍👧 ${l10n.roleMother}')),
                      DropdownMenuItem(value: '👨‍👩‍👦 ${l10n.roleFather}', child: Text('👨‍👩‍👦 ${l10n.roleFather}')),
                      DropdownMenuItem(value: '👶 ${l10n.roleChild}', child: Text('👶 ${l10n.roleChild}')),
                      DropdownMenuItem(value: '🏠 ${l10n.roleRoommate}', child: Text('🏠 ${l10n.roleRoommate}')),
                      DropdownMenuItem(value: '🐾 ${l10n.roleOtherResident}', child: Text('🐾 ${l10n.roleOtherResident}')),
                    ],
                    onChanged: (val) {
                      setState(() => selectedRole = val);
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(null),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.of(ctx).pop({
                      'code': controller.text.trim().toUpperCase(),
                      'role': selectedRole ?? '🏠 ${l10n.roleRoommate}',
                    });
                  }
                },
                child: Text(l10n.joinBtn),
              ),
            ],
          );
        },
      ),
    );

    if (result != null && mounted) {
      final code = result['code']!;
      final familyRole = result['role']!;

      await ref
          .read(familyNotifierProvider.notifier)
          .joinFamilyWithCode(code, familyRole: familyRole);

      final state = ref.read(familyNotifierProvider);
      if (state.hasError && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _mapInviteError(l10n, state.error!),
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: AppColors.error,
          ),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.joinedFamilyToast,
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: AppColors.primary,
          ),
        );
      }
    }
  }



  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    final userAsync = ref.watch(userProvider);
    final familyAsync = ref.watch(currentFamilyProvider);
    final membersAsync = ref.watch(familyMembersProvider);
    final hasRealFamily = ref.watch(hasRealFamilyProvider);
    final firebaseUser = ref.watch(firebaseAuthProvider).currentUser;
    final isAnonymous = firebaseUser?.isAnonymous ?? false;

    final currentUser = userAsync.valueOrNull;
    final currentFamily = familyAsync.valueOrNull;
    final members = membersAsync.valueOrNull ?? [];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppHeader(title: l10n.appName, showNotificationBell: false),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Google Hesap Bağlama Kartı (Anonim Kullanıcılar İçin) ───
              if (isAnonymous) ...[
                _buildGoogleLinkCard(colorScheme),
                const SizedBox(height: AppSpacing.lg),
              ],

              // ── Reklamları Kaldır (Ad-Free) Seçeneği ───────────────────────
              Builder(builder: (ctx) {
                final card = _buildAdFreeCard(context, colorScheme);
                final isVisible = !(card is SizedBox);
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    card,
                    if (isVisible) const SizedBox(height: AppSpacing.lg),
                  ],
                );
              }),

              // ── Kullanıcı Bilgi Kartı ─────────────────────────────────────
              _buildUserProfileCard(colorScheme, currentUser),

              const SizedBox(height: AppSpacing.sectionGap),

              // ── Ev & Aile Yönetimi Bölümü ─────────────────────────────────
              _buildSectionHeader(colorScheme, l10n.myHomeAndFamily),
              const SizedBox(height: AppSpacing.sm),

              if (hasRealFamily && currentFamily != null) ...[
                // Gerçek bir aileye bağlıysa aile kartı ve davet kodu
                _buildFamilyCard(colorScheme, currentFamily, currentUser),
                const SizedBox(height: AppSpacing.md),
                _buildMembersSection(colorScheme, currentFamily, members, currentUser),
              ] else ...[
                // Aileye henüz katılmamışsa davet/oluşturma kartı
                _buildNoFamilyCard(colorScheme),
              ],



              const SizedBox(height: AppSpacing.sectionGap),

              // ── Kategoriler ve Hesaplar ─────────────────────────────
              _buildSectionHeader(colorScheme, l10n.categoriesAndAccounts),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.account_balance_wallet_rounded,
                title: l10n.myAccounts,
                subtitle: l10n.myAccountsDesc,
                onTap: () => AccountFormBottomSheet.show(context),
              ),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.tips_and_updates_rounded,
                title: l10n.recurringExpenses,
                subtitle: l10n.recurringExpensesDescSetting,
                onTap: () => QuickNotesManagementPage.show(context),
              ),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.track_changes_rounded,
                title: l10n.categoryBudgets,
                subtitle: l10n.categoryBudgetsDesc,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CategoryBudgetsScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: AppSpacing.sectionGap),

              // ── Tercihler ve Ayarlar ──────────────────────────────────────
              _buildSectionHeader(colorScheme, l10n.preferencesAndSettings),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.palette_outlined,
                title: l10n.themeSelection,
                subtitle: l10n.themeSelectionSubtitle,
                onTap: () => _showThemeSelectorDialog(context),
              ),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.notifications_active_rounded,
                title: l10n.notificationSettings,
                subtitle: l10n.notificationSettingsSubtitle,
                onTap: () async {
                  await openAppSettings();
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.language_rounded,
                title: l10n.languageSelection,
                subtitle: l10n.languageSelectionSubtitle,
                onTap: () => _showLanguageSelectorDialog(context),
              ),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.attach_money_rounded,
                title: l10n.currencySelection,
                subtitle: l10n.currencySelectionSubtitle,
                onTap: () => _showCurrencySelectorDialog(context),
              ),

              const SizedBox(height: AppSpacing.sectionGap),

              // ── Yasal ve Bilgi ────────────────────────────────────────────
              _buildSectionHeader(colorScheme, l10n.legalAndInfo),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.info_outline_rounded,
                title: l10n.about,
                subtitle: l10n.aboutSubtitle,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(l10n.about),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.appName, style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(l10n.aboutSubtitle),
                          const SizedBox(height: 4),
                          Text(l10n.aboutDeveloper),
                          const SizedBox(height: 8),
                          Text(l10n.aboutDescription),
                          const SizedBox(height: 8),
                          Text(l10n.aboutCopyright, style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(l10n.cancel),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.gavel_outlined,
                title: l10n.privacyPolicy,
                subtitle: l10n.privacyPolicySubtitle,
                onTap: () async {
                  final Uri url = Uri.parse('https://samedkalayci.github.io/ev-asistani-privacy/');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  } else {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.linkCouldNotOpen)),
                    );
                  }
                },
              ),

              const SizedBox(height: AppSpacing.sectionGap),

              // ── Hesap İşlemleri ───────────────────────────────────────────
              _buildSectionHeader(colorScheme, l10n.accountActions),
              const SizedBox(height: AppSpacing.sm),
              ProfileSettingTile(
                icon: Icons.logout_rounded,
                title: l10n.signOut,
                subtitle: l10n.signOutSubtitle,
                iconColor: AppColors.error,
                onTap: _isAccountActionInProgress ? null : _handleSignOut,
              ),
              const SizedBox(height: 16),
              ProfileSettingTile(
                icon: Icons.delete_forever_rounded,
                title: l10n.deleteAccount,
                subtitle: l10n.deleteAccountSubtitle,
                iconColor: AppColors.error,
                iconBackgroundColor: AppColors.error.withValues(alpha: 0.1),
                onTap: _isAccountActionInProgress ? null : _deleteAccount,
              ),

              const SizedBox(height: AppSpacing.xxl),

              // Alt boşluk
              const SizedBox(height: AppSpacing.xxl * 2),
            ],
          ),
        ),
      ),
    );
  }

  // ── Kullanıcı Profil Kartı ─────────────────────────────────────────────────

  Widget _buildUserProfileCard(ColorScheme colorScheme, UserModel? user) {
    final l10n = AppLocalizations.of(context)!;
    final displayName = user?.displayName.isNotEmpty == true
        ? user!.displayName
        : (user?.isAnonymous == true ? l10n.guestUser : l10n.userRoleLabel);
    final email = user?.email.isNotEmpty == true ? user!.email : l10n.anonymousSession;

    final avatarUrl = user?.effectiveAvatarUrl ?? '';
    final avatarType = user?.safeAvatarType ?? AvatarType.presetAvatar;
    final isEmoji = avatarType == AvatarType.emoji && avatarUrl.isNotEmpty;
    final isRemoteImage = (avatarUrl.startsWith('http') ||
            avatarUrl.startsWith('users/') ||
            avatarUrl.startsWith('families/')) &&
        !isEmoji;
    final isLocalAsset = avatarUrl.startsWith('assets/') && !isEmoji;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.cardPadding,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.borderXl,
        boxShadow: AppShadows.sm,
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Avatar & Düzenle
          Stack(
            children: [
              GestureDetector(
                onTap: () => ProfileEditBottomSheet.show(context),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: AppShadows.sm,
                  ),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: colorScheme.primaryContainer,
                    child: isRemoteImage
                        ? ClipOval(
                            child: AuthenticatedStorageImage(
                              pathOrUrl: avatarUrl,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              fallback: Text(
                                displayName.isNotEmpty
                                    ? displayName[0].toUpperCase()
                                    : 'K',
                                style: AppTypography.displayMedium.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                        : isLocalAsset
                            ? ClipOval(
                                child: Image.asset(
                                  avatarUrl,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Text(
                                    displayName.isNotEmpty
                                        ? displayName[0].toUpperCase()
                                        : 'K',
                                    style: AppTypography.displayMedium.copyWith(
                                      color: colorScheme.onPrimaryContainer,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              )
                            : isEmoji
                                ? Text(
                                    avatarUrl,
                                    style: const TextStyle(fontSize: 38),
                                  )
                                : Text(
                                    displayName.isNotEmpty
                                        ? displayName[0].toUpperCase()
                                        : 'K',
                                    style: AppTypography.displayMedium.copyWith(
                                      color: colorScheme.onPrimaryContainer,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: InkWell(
                  onTap: () => ProfileEditBottomSheet.show(context),
                  borderRadius: AppRadius.borderFull,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: colorScheme.surface, width: 2),
                    ),
                    child: Icon(
                      Icons.edit_rounded,
                      size: 13,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            displayName,
            style: AppTypography.titleLarge.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            email,
            style: AppTypography.bodyMedium.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }

  // ── Reklamları Kaldır (Ad-Free) Kartı ──────────────────────────────────────

  Widget _buildAdFreeCard(BuildContext context, ColorScheme colorScheme) {
    final l10n = AppLocalizations.of(context)!;
    final isAdFree = ref.watch(isAdFreeProvider);
    final isEntitlementResolved = ref.watch(isEntitlementResolvedProvider);
    final hasFamily = ref.watch(hasRealFamilyProvider);

    // Ailesi olmayan veya entitlement henüz çözümlenmemiş kullanıcıya satın alma kartını gösterme
    if (!hasFamily || !isEntitlementResolved) return const SizedBox.shrink();

    // Bireysel veya aile kaynaklı reklamsız erişim aktifse kartı tamamen gizle
    if (isAdFree) return const SizedBox.shrink();


    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.borderLg,
        boxShadow: AppShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFF38BDF8),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.block_rounded, color: Colors.white, size: 22),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.buyAdFreeTitle,
                      style: AppTypography.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.buyAdFreeDesc,
                      style: AppTypography.bodySmall.copyWith(
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: AppRadius.borderMd,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.stars_rounded, color: Color(0xFFFBBF24), size: 16),
                const SizedBox(width: 6),
                Text(
                  l10n.monthlyYearlyFlexiblePlans,
                  style: AppTypography.bodySmall.copyWith(
                    color: const Color(0xFFFBBF24),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38BDF8),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.borderMd,
                  ),
                ),
                icon: const Icon(Icons.payment_rounded, size: 18),
                label: Text(l10n.inspectAndBuyPlans, style: const TextStyle(fontWeight: FontWeight.bold)),
                onPressed: () => PaywallBottomSheet.show(context),
              ),
              const SizedBox(height: AppSpacing.xs),
              Center(
                child: TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white.withValues(alpha: 0.7),
                  ),
                  child: Text(l10n.restorePurchases, style: const TextStyle(decoration: TextDecoration.underline)),
                  onPressed: () => _restoreRemoveAds(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }



  Future<void> _restoreRemoveAds(BuildContext context) async {
    bool overlayOpen = false;

    void closeOverlay() {
      if (overlayOpen && context.mounted) {
        overlayOpen = false;
        Navigator.of(context, rootNavigator: true).pop();
      }
    }

    overlayOpen = true;
    if (context.mounted) {
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.black38,
        builder: (ctx) => const PopScope(
          canPop: false,
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    try {
      final isEntitled = await ref
          .read(purchaseControllerProvider.notifier)
          .restorePurchases();

      closeOverlay();

      if (context.mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isEntitled
                ? l10n.purchasesRestoredToast
                : l10n.noPurchasesToRestore),
            backgroundColor: isEntitled ? AppColors.primary : AppColors.error,
          ),
        );
      }
    } catch (e) {
      closeOverlay();
      if (context.mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.restoreError(e.toString())),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  // ── Aile Henüz Yoksa Kartı ────────────────────────────────────────────────

  Widget _buildNoFamilyCard(ColorScheme colorScheme) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.borderLg,
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(Icons.home_outlined, color: colorScheme.primary, size: 28),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.notMemberOfFamilyYet,
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.noHomeSyncDesc,
                      style: AppTypography.bodySmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 340;
              if (isNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    PrimaryButton(
                      text: l10n.createHome,
                      icon: Icons.add_home_rounded,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.md,
                      ),
                      onPressed: _showCreateFamilyDialog,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    OutlinedButton.icon(
                      onPressed: _showJoinFamilyDialog,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md,
                          horizontal: AppSpacing.sm,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.borderFull,
                        ),
                      ),
                      icon: const Icon(Icons.qr_code_rounded, size: 18),
                      label: Text(
                        l10n.enterCode,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      text: l10n.createHome,
                      icon: Icons.add_home_rounded,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs,
                        vertical: AppSpacing.md,
                      ),
                      onPressed: _showCreateFamilyDialog,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _showJoinFamilyDialog,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md,
                          horizontal: AppSpacing.xs,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.borderFull,
                        ),
                      ),
                      icon: const Icon(Icons.qr_code_rounded, size: 18),
                      label: Text(
                        l10n.enterCode,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // ── Aile Kartı & Davet Kodu ───────────────────────────────────────────────

  Widget _buildFamilyCard(
    ColorScheme colorScheme,
    FamilyModel family,
    UserModel? currentUser,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: AppRadius.borderLg,
        boxShadow: AppShadows.sm,
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.home_work_rounded,
                      color: colorScheme.primary, size: 24),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    family.name,
                    style: AppTypography.titleMedium.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 4),
                  InkWell(
                    onTap: () => _showEditHomeNameDialog(family.name),
                    borderRadius: AppRadius.borderFull,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Icon(
                        Icons.edit_rounded,
                        size: 16,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: AppRadius.borderSm,
                ),
                child: Text(
                  l10n.memberCount(family.memberCount),
                  style: AppTypography.labelSmall.copyWith(
                    color: colorScheme.onSecondaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          // Dinamik (15 dk, tek kullanımlık) Davet Kodu Bölümü
          _FamilyInviteSection(
            family: family,
            currentUser: currentUser,
            onCopyCode: _copyInviteCode,
            mapInviteError: _mapInviteError,
          ),
        ],
      ),
    );
  }

  // ── Aile Üyeleri Listesi & Yönetimi ──────────────────────────────────────

  void _handleManageMembers(
    BuildContext context,
    FamilyModel family,
    List<UserModel> members,
    bool isCurrentOwner,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (!isCurrentOwner) {
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.permissionRequiredAuthTitle),
          content: Text(l10n.manageMembersOwnerOnlyDesc),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.understoodBtn),
            ),
          ],
        ),
      );
      return;
    }

    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => _ManageMembersScreen(family: family),
      ),
    );
  }

  Widget _buildMembersSection(
    ColorScheme colorScheme,
    FamilyModel family,
    List<UserModel> members,
    UserModel? currentUser,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final isCurrentOwner = family.createdBy == currentUser?.uid;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${l10n.familyMembers} (${members.length})',
              style: AppTypography.titleSmall.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
            InkWell(
              onTap: () => _handleManageMembers(context, family, members, isCurrentOwner),
              borderRadius: AppRadius.borderFull,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit_rounded,
                      size: 16,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.manage,
                      style: AppTypography.labelSmall.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: members.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.xs),
          itemBuilder: (context, index) {
            final member = members[index];
            final isOwner = family.createdBy == member.uid;

            final displayRole = _translateRole(context, member.familyRole, isOwner);

            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: AppRadius.borderMd,
              ),
              child: Row(
                children: [
                  UserAvatar(
                    user: member,
                    radius: 16,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      member.displayName,
                      style: AppTypography.bodyMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  // —— Üye Rozeti ——————————
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isOwner
                          ? colorScheme.primaryContainer
                          : colorScheme.surfaceContainerHighest,
                      borderRadius: AppRadius.borderSm,
                    ),
                    child: Text(
                      displayRole,
                      style: AppTypography.labelSmall.copyWith(
                        color: isOwner
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildGoogleLinkCard(ColorScheme colorScheme) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: AppRadius.borderXl,
        boxShadow: AppShadows.xs,
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.xs + 2),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.link_rounded,
                  size: 32,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.linkAccountTitle,
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.guestModeDesc,
                      style: AppTypography.bodySmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.primary,
                foregroundColor: colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 4),
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.borderFull,
                ),
              ),
              icon: const Icon(Icons.account_circle_rounded, size: 20),
              label: Text(
                l10n.connectionOptions,
                style: AppTypography.labelLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimary,
                ),
              ),
              onPressed: () => LinkAccountBottomSheet.show(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(ColorScheme colorScheme, String title) {
    return Text(
      title,
      style: AppTypography.titleSmall.copyWith(
        color: colorScheme.primary,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _ManageMembersScreen extends ConsumerWidget {
  const _ManageMembersScreen({required this.family});

  final FamilyModel family;

  Future<void> _confirmRemoveMember(
    BuildContext context,
    WidgetRef ref,
    UserModel member,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.removeMemberConfirmTitle),
        content: Text(l10n.removeMemberConfirmDesc(member.displayName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.confirmRemoveMemberBtn),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      try {
        await ref
            .read(familyNotifierProvider.notifier)
            .removeMember(member.uid);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.memberRemovedToast(member.displayName)),
              backgroundColor: AppColors.primary,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.removeMemberError(e.toString())),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final activeFamily = ref.watch(currentFamilyProvider).valueOrNull ?? family;
    final members = ref.watch(familyMembersProvider).valueOrNull ?? const [];
    final otherMembers =
        members.where((m) => m.uid != activeFamily.createdBy).toList();

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        title: Text(
          l10n.manageMembersTitle,
          style: AppTypography.titleLarge.copyWith(
            color: cs.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: cs.surface,
        elevation: 0,
        scrolledUnderElevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.manageMembersSubtitle,
                style: AppTypography.bodySmall.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (otherMembers.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
                  child: Center(
                    child: Text(
                      l10n.noOtherMembersDesc,
                      style: AppTypography.bodyMedium.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: otherMembers.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final member = otherMembers[index];
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerLow,
                        borderRadius: AppRadius.borderLg,
                        border: Border.all(
                          color: cs.outlineVariant.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          UserAvatar(user: member, radius: 18),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              member.displayName,
                              style: AppTypography.bodyMedium.copyWith(
                                fontWeight: FontWeight.bold,
                                color: cs.onSurface,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.person_remove_rounded,
                              color: AppColors.error,
                              size: 22,
                            ),
                            tooltip: l10n.removeFromFamilyTooltip,
                            onPressed: () =>
                                _confirmRemoveMember(context, ref, member),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

class _FamilyInviteSection extends ConsumerStatefulWidget {
  const _FamilyInviteSection({
    required this.family,
    required this.currentUser,
    required this.onCopyCode,
    required this.mapInviteError,
  });

  final FamilyModel family;
  final UserModel? currentUser;
  final void Function(String code) onCopyCode;
  final String Function(AppLocalizations l10n, Object error) mapInviteError;

  @override
  ConsumerState<_FamilyInviteSection> createState() =>
      _FamilyInviteSectionState();
}

class _FamilyInviteSectionState extends ConsumerState<_FamilyInviteSection> {
  Timer? _countdownTimer;
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    _syncTimer();
  }

  @override
  void didUpdateWidget(covariant _FamilyInviteSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.family.activeInviteCode != widget.family.activeInviteCode ||
        oldWidget.family.activeInviteExpiresAtMs !=
            widget.family.activeInviteExpiresAtMs) {
      _syncTimer();
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _syncTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    if (!widget.family.hasActiveInviteAt(DateTime.now())) {
      return;
    }
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (!widget.family.hasActiveInviteAt(DateTime.now())) {
        timer.cancel();
        _countdownTimer = null;
      }
      setState(() {});
    });
  }

  String _formatRemaining(Duration remaining) {
    final totalSeconds = remaining.inSeconds < 0 ? 0 : remaining.inSeconds;
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Future<void> _handleGenerateInvite() async {
    if (_isGenerating) return;
    setState(() => _isGenerating = true);
    try {
      final l10n = AppLocalizations.of(context)!;
      final generated = await ref
          .read(familyNotifierProvider.notifier)
          .generateInviteCode();
      final state = ref.read(familyNotifierProvider);
      if (!mounted) return;
      if (state.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.mapInviteError(l10n, state.error!),
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: AppColors.error,
          ),
        );
      } else if (generated != null && generated.code.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.inviteCodeGeneratedToast,
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isGenerating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final currentUid = widget.currentUser?.uid ?? '';
    final isOwner = currentUid.isNotEmpty && widget.family.isOwner(currentUid);

    if (!isOwner) {
      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHigh,
          borderRadius: AppRadius.borderMd,
        ),
        child: Row(
          children: [
            Icon(Icons.key_rounded, size: 18, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                l10n.inviteCodeOwnerOnlyHint,
                style: AppTypography.bodySmall.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final now = DateTime.now();
    final hasActiveInvite = widget.family.hasActiveInviteAt(now);
    final activeCode = widget.family.activeInviteCode ?? '';
    final remaining = widget.family.remainingInviteDurationAt(now);
    final wasExpired =
        !hasActiveInvite && widget.family.activeInviteExpiresAtMs != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHigh,
            borderRadius: AppRadius.borderMd,
          ),
          child: hasActiveInvite
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.key_rounded,
                          size: 18,
                          color: colorScheme.tertiary,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Wrap(
                            spacing: AppSpacing.xs,
                            runSpacing: 2,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                '${l10n.inviteCode}:',
                                style: AppTypography.bodySmall.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: SelectableText(
                                  activeCode,
                                  maxLines: 1,
                                  style: AppTypography.titleSmall.copyWith(
                                    fontSize: 14,
                                    color: colorScheme.onSurface,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        IconButton(
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          tooltip: l10n.copyInviteCode,
                          color: colorScheme.primary,
                          visualDensity: VisualDensity.compact,
                          constraints:
                              const BoxConstraints(minWidth: 36, minHeight: 36),
                          padding: EdgeInsets.zero,
                          onPressed: () => widget.onCopyCode(activeCode),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.timer_outlined,
                          size: 14,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            l10n.inviteCodeExpiresIn(
                              _formatRemaining(remaining),
                            ),
                            style: AppTypography.labelSmall.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.inviteCodeSingleUseHint,
                      style: AppTypography.labelSmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Icon(
                      wasExpired
                          ? Icons.timer_off_outlined
                          : Icons.key_off_rounded,
                      size: 18,
                      color: wasExpired
                          ? colorScheme.error
                          : colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        wasExpired
                            ? l10n.inviteCodeExpiredLabel
                            : l10n.noActiveInviteCode,
                        style: AppTypography.bodySmall.copyWith(
                          color: wasExpired
                              ? colorScheme.error
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
        const SizedBox(height: AppSpacing.sm),
        FilledButton.tonalIcon(
          onPressed: _isGenerating ? null : _handleGenerateInvite,
          icon: _isGenerating
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh_rounded, size: 18),
          label: Text(l10n.generateNewInviteCode),
        ),
      ],
    );
  }
}
