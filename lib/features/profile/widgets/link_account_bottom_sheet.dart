import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../providers/family_provider.dart';

class LinkAccountBottomSheet extends ConsumerStatefulWidget {
  const LinkAccountBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => const LinkAccountBottomSheet(),
      ),
    );
  }

  @override
  ConsumerState<LinkAccountBottomSheet> createState() =>
      _LinkAccountBottomSheetState();
}

class _LinkAccountBottomSheetState
    extends ConsumerState<LinkAccountBottomSheet> {
  bool _isLinkingGoogle = false;
  bool _isLinkingApple = false;

  Future<void> _handleGoogleLink() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLinkingGoogle = true);
    try {
      final repository = ref.read(authRepositoryProvider);
      final credential = await repository.linkWithGoogle();

      if (mounted) {
        if (credential != null) {
          final messenger = ScaffoldMessenger.of(context);
          Navigator.of(context).pop();
          messenger.showSnackBar(
            SnackBar(
              content: Text(l10n.googleLinkedToast),
              backgroundColor: AppColors.primary,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.linkError(e.toString())),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLinkingGoogle = false);
    }
  }

  Future<void> _handleAppleLink() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLinkingApple = true);
    try {
      final repository = ref.read(authRepositoryProvider);
      final credential = await repository.linkWithApple();

      if (mounted) {
        if (credential != null) {
          final messenger = ScaffoldMessenger.of(context);
          Navigator.of(context).pop();
          messenger.showSnackBar(
            SnackBar(
              content: Text(l10n.appleLinkedToast),
              backgroundColor: AppColors.primary,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.linkError(e.toString())),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLinkingApple = false);
    }
  }

  Future<void> _showEmailLinkDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    bool isLinking = false;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(l10n.linkWithEmail),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    label: l10n.emailAddress,
                    hintText: l10n.emailHint,
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return l10n.requiredField;
                      if (!v.contains('@')) return l10n.invalidEmailShort;
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: l10n.passwordMinHint,
                    controller: passwordController,
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.trim().length < 6) return l10n.registerPasswordHint;
                      return null;
                    },
                  ),
                ],
              ),
            ),
            actions: [
              if (!isLinking)
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(l10n.cancel),
                ),
              FilledButton(
                onPressed: isLinking
                    ? null
                    : () async {
                        if (!formKey.currentState!.validate()) return;
                        setDialogState(() => isLinking = true);
                        try {
                          Navigator.of(ctx).pop({'email': emailController.text.trim(), 'password': passwordController.text});
                        } finally {
                          setDialogState(() => isLinking = false);
                        }
                      },
                child: isLinking
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : Text(l10n.linkBtn),
              ),
            ],
          );
        },
      ),
    ).then((result) async {
      if (result != null && result is Map) {
         try {
           final repository = ref.read(authRepositoryProvider);
           final credential = await repository.linkWithEmailAndPassword(
             email: result['email'],
             password: result['password'],
           );
           
           if (mounted && credential != null) {
             await showDialog<void>(
               context: context,
               builder: (ctx) => AlertDialog(
                 title: Text(l10n.emailVerificationTitle),
                 content: Text(l10n.emailVerificationSentBody),
                 actions: [
                   TextButton(
                     onPressed: () => Navigator.of(ctx).pop(),
                     child: Text(l10n.okBtn),
                   ),
                 ],
               ),
             );
             if (mounted) Navigator.of(context).pop();
           }
         } catch (e) {
           if (mounted) {
             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text(l10n.errorWithDetails(e.toString())), backgroundColor: AppColors.error),
             );
           }
         }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isBusy = _isLinkingGoogle || _isLinkingApple;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          l10n.linkAccountTitle,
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.guestModeBottomSheetDesc,
                style: AppTypography.bodyMedium.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl),

              // Google Button
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.borderFull,
                  ),
                ),
                icon: _isLinkingGoogle
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.onPrimary,
                        ),
                      )
                    : const Icon(Icons.g_mobiledata_rounded, size: 28),
                label: Text(
                  _isLinkingGoogle ? l10n.connecting : l10n.linkWithGoogle,
                  style: AppTypography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimary,
                  ),
                ),
                onPressed: isBusy ? null : _handleGoogleLink,
              ),
              const SizedBox(height: AppSpacing.md),

              if (!kIsWeb && Platform.isIOS) ...[
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: colorScheme.onSurface,
                    foregroundColor: colorScheme.surface,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    shape: const RoundedRectangleBorder(
                      borderRadius: AppRadius.borderFull,
                    ),
                  ),
                  icon: _isLinkingApple
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colorScheme.surface,
                          ),
                        )
                      : const Icon(Icons.apple_rounded, size: 24),
                  label: Text(
                    _isLinkingApple ? l10n.connecting : l10n.linkWithApple,
                    style: AppTypography.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.surface,
                    ),
                  ),
                  onPressed: isBusy ? null : _handleAppleLink,
                ),
                const SizedBox(height: AppSpacing.md),
              ],

              // E-posta Button
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.borderFull,
                  ),
                ),
                icon: const Icon(Icons.email_rounded, size: 20),
                label: Text(
                  l10n.linkWithEmail,
                  style: AppTypography.titleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: isBusy ? null : _showEmailLinkDialog,
              ),

              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
