import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/authenticated_storage_image.dart';
import '../../../shared/widgets/primary_button.dart';
import '../providers/family_provider.dart';

/// Profil Görseli, Kullanıcı Adı, Ev Adı & Rol Düzenleme Modalı.
class ProfileEditBottomSheet extends ConsumerStatefulWidget {
  const ProfileEditBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => const ProfileEditBottomSheet(),
      ),
    );
  }

  @override
  ConsumerState<ProfileEditBottomSheet> createState() =>
      _ProfileEditBottomSheetState();
}

class _ProfileEditBottomSheetState
    extends ConsumerState<ProfileEditBottomSheet> {
  late TextEditingController _nameController;
  late TextEditingController _roleController;
  late TextEditingController _homeNameController;
  String? _selectedAvatarUrl;
  bool _isLoading = false;

  // Hızlı Seçim Rol Önerileri
  List<String> _roleSuggestions(AppLocalizations l10n) => [
        '👑 ${l10n.roleHouseOwner}',
        '👨‍👩‍👧 ${l10n.roleMother}',
        '👨‍👩‍👦 ${l10n.roleFather}',
        '👶 ${l10n.roleChild}',
        '🏠 ${l10n.roleRoommate}',
        '🐾 ${l10n.roleOtherResident}',
      ];

  // Yerel Assets PNG Avatar Listesi
  static const List<String> _presetAvatars = [
    'assets/avatars/critters-1786448610540.png',
    'assets/avatars/critters-1786448624909.png',
    'assets/avatars/critters-1786448628488.png',
    'assets/avatars/critters-1786448632066.png',
    'assets/avatars/critters-1786448635139.png',
    'assets/avatars/critters-1786448638050.png',
    'assets/avatars/critters-1786448641398.png',
    'assets/avatars/critters-1786448645288.png',
    'assets/avatars/critters-1786449230352.png',
    'assets/avatars/critters-1786449238167.png',
    'assets/avatars/critters-1786449241376.png',
    'assets/avatars/critters-1786449246792.png',
    'assets/avatars/critters-1786449254090.png',
    'assets/avatars/dylan-1786448716806.png',
    'assets/avatars/dylan-1786448728280.png',
  ];

  @override
  void initState() {
    super.initState();
    final user = ref.read(userProvider).valueOrNull;
    final family = ref.read(currentFamilyProvider).valueOrNull;

    _nameController = TextEditingController(text: user?.displayName ?? '');
    _roleController = TextEditingController(text: user?.familyRole ?? '');
    _homeNameController = TextEditingController(text: family?.name ?? '');
    _selectedAvatarUrl = user?.effectiveAvatarUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    _homeNameController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.read(userProvider).valueOrNull;
    if (user == null) return;

    final newName = _nameController.text.trim();
    if (newName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.enterValidNameWarning)),
      );
      return;
    }

    final newRole = _roleController.text.trim();
    final newHomeName = _homeNameController.text.trim();

    setState(() => _isLoading = true);

    try {
      final firestoreService = ref.read(firestoreServiceProvider);

      // Kullanıcı profilini güncelle
      await firestoreService.updateUserProfile(user.uid, {
        'name': newName,
        'displayName': newName,
        'avatarUrl': _selectedAvatarUrl,
        'avatarType': AvatarType.presetAvatar.name,
        'photoUrl': _selectedAvatarUrl,
        'familyRole': newRole,
      });

      // Ev adını da güncelle (varsa)
      final hasFamily = ref.read(hasRealFamilyProvider);
      if (hasFamily && newHomeName.isNotEmpty) {
        await ref
            .read(familyNotifierProvider.notifier)
            .updateFamilyName(newHomeName);
      }

      if (mounted) {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.pop(context);
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.profileUpdatedToast)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorWithDetails(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _buildAvatarImage(String? url, {required double size}) {
    if (url == null || url.isEmpty) {
      return Icon(Icons.person_rounded, size: size * 0.6, color: AppColors.primary);
    }

    if (url.startsWith('http://') ||
        url.startsWith('https://') ||
        url.startsWith('users/') ||
        url.startsWith('families/')) {
      return ClipOval(
        child: AuthenticatedStorageImage(
          pathOrUrl: url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          fallback: Icon(
            Icons.person_rounded,
            size: size * 0.55,
            color: AppColors.primary,
          ),
        ),
      );
    }

    return ClipOval(
      child: Image.asset(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.person_rounded,
          size: size * 0.55,
          color: AppColors.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final hasFamily = ref.watch(hasRealFamilyProvider);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          l10n.editProfileHomeTitle,
          style: AppTypography.titleLarge.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: colorScheme.surface,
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
              // ── Üst Avatar Önizlemesi ───────────────────────────────────────
              Center(
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colorScheme.surfaceContainerLow,
                    boxShadow: AppShadows.md,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 3,
                    ),
                  ),
                  child: _buildAvatarImage(
                    _selectedAvatarUrl ?? _presetAvatars.first,
                    size: 90,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // ── 1. KULLANICI & EV BİLGİLERİ ───────────────────────────────
              _buildSectionTitle(colorScheme, l10n.userAndHomeInfoSection),
              const SizedBox(height: AppSpacing.md),

              // İsim Girişi
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: l10n.nameNicknameLabel,
                  hintText: l10n.nameExampleHint,
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder(
                    borderRadius: AppRadius.borderLg,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Ev Adı Girişi (Aileye bağlıysa göster)
              if (hasFamily) ...[
                TextFormField(
                  controller: _homeNameController,
                  decoration: InputDecoration(
                    labelText: l10n.editHomeNameLabel,
                    hintText: l10n.editHomeNameHint,
                    prefixIcon: const Icon(Icons.home_work_outlined),
                    border: OutlineInputBorder(
                      borderRadius: AppRadius.borderLg,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],

              // Aile İçi Rol Girişi (TextFormField)
              TextFormField(
                controller: _roleController,
                decoration: InputDecoration(
                  labelText: l10n.familyRoleLabel,
                  hintText: l10n.familyRoleHint,
                  prefixIcon: const Icon(Icons.badge_outlined),
                  border: OutlineInputBorder(
                    borderRadius: AppRadius.borderLg,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs + 2),

              // Hızlı Seçim Rol Çipleri
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _roleSuggestions(l10n).map((role) {
                    final isSelected = _roleController.text.trim() == role;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(
                          role,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            color: isSelected
                                ? colorScheme.onPrimaryContainer
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: colorScheme.primaryContainer,
                        backgroundColor: colorScheme.surfaceContainerLow,
                        onSelected: (_) {
                          setState(() {
                            _roleController.text = role;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ── 2. YEREL AVATAR SEÇENEKLERİ (YATAY KAYDIRMA) ──────────────
              _buildSectionTitle(colorScheme, l10n.avatarOptionsSection),
              const SizedBox(height: AppSpacing.md),

              SizedBox(
                height: 76,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _presetAvatars.length,
                  itemBuilder: (context, index) {
                    final url = _presetAvatars[index];
                    final isSelected = _selectedAvatarUrl == url;

                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedAvatarUrl = url;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colorScheme.surfaceContainerLow,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : colorScheme.outlineVariant.withValues(alpha: 0.3),
                              width: isSelected ? 3 : 1.5,
                            ),
                            boxShadow: isSelected ? AppShadows.sm : null,
                          ),
                          child: Center(
                            child: _buildAvatarImage(url, size: 66),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              // ── Kaydet Butonu ──────────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  text: l10n.saveProfileBtn,
                  isLoading: _isLoading,
                  onPressed: _saveProfile,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(ColorScheme colorScheme, String title) {
    return Text(
      title,
      style: AppTypography.labelMedium.copyWith(
        color: colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.8,
      ),
    );
  }
}
