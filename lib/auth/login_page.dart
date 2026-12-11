import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import '../data/user_repository.dart';
import '../game/widgets/zombie_scene.dart';
import '../l10n/generated/app_localizations.dart';
import '../routing/routes.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'guest_provider.dart';

enum _AuthMode { signIn, register }

/// Unified sign-in / create-account / Google / guest-mode page with all 23
/// selectable language flags and group credits.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  _AuthMode _mode = _AuthMode.signIn;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _busy = false;
  String? _error;
  String? _info;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  String _mapAuthError(AppLocalizations l, Object error) {
    if (error is FirebaseAuthException) {
      return switch (error.code) {
        'invalid-email' => l.authInvalidEmail,
        'weak-password' => l.authWeakPassword,
        _ => l.authErrorGeneric(error.message ?? error.code),
      };
    }
    return l.authErrorGeneric('$error');
  }

  Future<void> _submitEmailAuth() async {
    final l = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _busy = true;
      _error = null;
      _info = null;
    });
    final auth = ref.read(firebaseAuthProvider);
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;
    try {
      if (_mode == _AuthMode.signIn) {
        await auth.signInWithEmailAndPassword(email: email, password: password);
      } else {
        await auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      }
      ref.read(guestModeProvider.notifier).exit();
    } catch (e) {
      if (e is FirebaseAuthException &&
          (e.code == 'popup-closed-by-user' ||
              e.code == 'cancelled-popup-request')) {
        return;
      }
      if (mounted) {
        setState(() => _error = _mapAuthError(l, e));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _forgotPassword() async {
    final l = AppLocalizations.of(context);
    final email = _emailCtrl.text.trim();
    if (!_emailPattern.hasMatch(email)) {
      setState(() {
        _error = l.authInvalidEmail;
        _info = null;
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _info = null;
    });
    try {
      await ref.read(firebaseAuthProvider).sendPasswordResetEmail(email: email);
      if (mounted) {
        setState(() => _info = l.resetPasswordSent);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.resetPasswordSent)));
      }
    } catch (e) {
      if (e is FirebaseAuthException &&
          (e.code == 'popup-closed-by-user' ||
              e.code == 'cancelled-popup-request')) {
        return;
      }
      if (mounted) {
        setState(() => _error = _mapAuthError(l, e));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    final l = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
      _info = null;
    });
    final auth = ref.read(firebaseAuthProvider);
    final provider = GoogleAuthProvider();
    try {
      if (kIsWeb) {
        await auth.signInWithPopup(provider);
      } else {
        await auth.signInWithProvider(provider);
      }
      ref.read(guestModeProvider.notifier).exit();
    } catch (e) {
      if (e is FirebaseAuthException &&
          (e.code == 'popup-closed-by-user' ||
              e.code == 'cancelled-popup-request')) {
        return;
      }
      if (mounted) {
        setState(() => _error = _mapAuthError(l, e));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _continueAsGuest() {
    ref.read(guestModeProvider.notifier).enter();
    context.go(Routes.play);
  }

  Widget _buildAuthPanel(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedButton<_AuthMode>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(
                        value: _AuthMode.signIn,
                        icon: const Icon(Icons.login_rounded),
                        label: Text(
                          l.signIn,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      ButtonSegment(
                        value: _AuthMode.register,
                        icon: const Icon(Icons.person_add_alt_1_rounded),
                        label: Text(
                          l.createAccount,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                    selected: {_mode},
                    onSelectionChanged: _busy
                        ? null
                        : (next) => setState(() {
                            _mode = next.first;
                            _error = null;
                            _info = null;
                          }),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l.signInSubtitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _emailCtrl,
                    enabled: !_busy,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: l.emailLabel,
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final trimmed = value?.trim() ?? '';
                      if (!_emailPattern.hasMatch(trimmed)) {
                        return l.authInvalidEmail;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _passwordCtrl,
                    enabled: !_busy,
                    obscureText: _obscurePassword,
                    autofillHints: [
                      _mode == _AuthMode.signIn
                          ? AutofillHints.password
                          : AutofillHints.newPassword,
                    ],
                    textInputAction: _mode == _AuthMode.signIn
                        ? TextInputAction.done
                        : TextInputAction.next,
                    onFieldSubmitted: _mode == _AuthMode.signIn && !_busy
                        ? (_) => _submitEmailAuth()
                        : null,
                    decoration: InputDecoration(
                      labelText: l.passwordLabel,
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return l.authWeakPassword;
                      }
                      return null;
                    },
                  ),
                  if (_mode == _AuthMode.register) ...[
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _confirmCtrl,
                      enabled: !_busy,
                      obscureText: _obscureConfirm,
                      autofillHints: const [AutofillHints.newPassword],
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: _busy
                          ? null
                          : (_) => _submitEmailAuth(),
                      decoration: InputDecoration(
                        labelText: l.confirmPasswordLabel,
                        prefixIcon: const Icon(Icons.lock_reset_rounded),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          onPressed: () => setState(
                            () => _obscureConfirm = !_obscureConfirm,
                          ),
                          icon: Icon(
                            _obscureConfirm
                                ? Icons.visibility_rounded
                                : Icons.visibility_off_rounded,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value != _passwordCtrl.text) {
                          return l.authPasswordsMismatch;
                        }
                        return null;
                      },
                    ),
                  ],
                  if (_mode == _AuthMode.signIn)
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: _busy ? null : _forgotPassword,
                        child: Text(l.forgotPassword),
                      ),
                    )
                  else
                    const SizedBox(height: 12),
                  if (_error != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: scheme.errorContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _error!,
                        style: TextStyle(color: scheme.onErrorContainer),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (_info != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _info!,
                        style: TextStyle(color: scheme.onPrimaryContainer),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  FilledButton(
                    onPressed: _busy ? null : _submitEmailAuth,
                    child: _busy
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: scheme.onPrimary,
                            ),
                          )
                        : Text(
                            _mode == _AuthMode.signIn
                                ? l.signIn
                                : l.createAccount,
                          ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          l.orDivider,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _signInWithGoogle,
                    icon: const _GoogleBadge(),
                    label: Text(l.signInWithGoogle),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.tonalIcon(
                    onPressed: _busy ? null : _continueAsGuest,
                    icon: const Icon(Icons.sports_esports_rounded),
                    label: Text(l.continueAsGuest),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l.language,
          textAlign: TextAlign.center,
          style: theme.textTheme.labelLarge,
        ),
        const SizedBox(height: 6),
        const LanguagePicker(compact: true),
        const SizedBox(height: 12),
        const _GroupMembersCard(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= 860) {
              return Row(
                children: [
                  const Expanded(flex: 5, child: _Brand(compact: false)),
                  Expanded(
                    flex: 6,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 520),
                          child: _buildAuthPanel(context),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _Brand(compact: true),
                      const SizedBox(height: 12),
                      _buildAuthPanel(context),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _GoogleBadge extends StatelessWidget {
  const _GoogleBadge();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: 11,
      backgroundColor: scheme.primaryContainer,
      child: Text(
        'G',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w900,
          color: scheme.onPrimaryContainer,
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final title = Text(
      l.appTitle,
      textAlign: TextAlign.center,
      style: horrorTitleStyle(size: compact ? 34 : 56, color: scheme.primary),
    );
    if (compact) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const SizedBox(
              height: 120,
              width: 180,
              child: ZombieScene.still(plate: '8131', progress: 0.55),
            ),
          ),
          const SizedBox(height: 10),
          FittedBox(child: title),
          const SizedBox(height: 6),
          Text(
            l.tagline,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          MathView(
            r'\sqrt{8 + 1} = 3^{1}',
            fontSize: 20,
            color: scheme.primary,
          ),
        ],
      );
    }
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520, maxHeight: 360),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: const AspectRatio(
                  aspectRatio: 4 / 3,
                  child: ZombieScene.still(plate: '8131', progress: 0.7),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          title,
          const SizedBox(height: 12),
          Text(
            l.tagline,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          MathView(
            r'\sqrt{8 + 1} = 3^{1}',
            fontSize: 26,
            color: scheme.primary,
          ),
        ],
      ),
    );
  }
}

class _GroupMembersCard extends StatelessWidget {
  const _GroupMembersCard();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.groups_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(l.developedBy, style: theme.textTheme.titleSmall),
              ],
            ),
            const SizedBox(height: 6),
            for (final (i, member) in AppConfig.groupMembers.indexed)
              Text(
                l.groupMember(i + 1, member),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 6),
            Text(
              l.professorCredit,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
