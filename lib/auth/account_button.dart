import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/user_repository.dart';
import '../l10n/generated/app_localizations.dart';
import '../routing/routes.dart';
import '../widgets/common.dart';
import 'guest_provider.dart';

/// AppBar / NavigationRail account trigger showing the player's avatar or guest
/// badge and opening an account dialog.
class AccountButton extends ConsumerWidget {
  const AccountButton({super.key, this.extended = false});

  final bool extended;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final user = ref.watch(currentUserProvider);
    final scheme = Theme.of(context).colorScheme;
    final avatar = _UserAvatar(user: user, scheme: scheme);

    if (extended) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Tooltip(
          message: l.accountTooltip,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 200),
            child: OutlinedButton.icon(
              onPressed: () => showAccountDialog(context),
              icon: avatar,
              label: Text(
                user == null ? l.guestModeTitle : l.accountTooltip,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      );
    }

    return IconButton(
      tooltip: l.accountTooltip,
      onPressed: () => showAccountDialog(context),
      icon: avatar,
    );
  }
}

class _UserAvatar extends StatelessWidget {
  const _UserAvatar({required this.user, required this.scheme});

  final User? user;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final source = user?.displayName?.trim().isNotEmpty == true
        ? user!.displayName!.trim()
        : (user?.email?.trim() ?? '');
    final initial = source.isNotEmpty ? source[0].toUpperCase() : null;
    if (user == null) {
      return CircleAvatar(
        radius: 14,
        backgroundColor: scheme.secondaryContainer,
        foregroundColor: scheme.onSecondaryContainer,
        child: const Icon(Icons.person_outline_rounded, size: 18),
      );
    }
    return CircleAvatar(
      radius: 14,
      backgroundColor: scheme.primaryContainer,
      foregroundColor: scheme.onPrimaryContainer,
      child: initial != null
          ? Text(
              initial,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
            )
          : const Icon(Icons.person_rounded, size: 18),
    );
  }
}

/// Opens the account management dialog (signed-in profile or guest prompt).
Future<void> showAccountDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _AccountDialog(),
  );
}

class _AccountDialog extends ConsumerStatefulWidget {
  const _AccountDialog();

  @override
  ConsumerState<_AccountDialog> createState() => _AccountDialogState();
}

class _AccountDialogState extends ConsumerState<_AccountDialog> {
  final _nickname = TextEditingController();
  Future<void>? _loadFuture;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(currentUserProvider);
    if (user != null) {
      _loadFuture = _loadNickname(user);
    }
  }

  Future<void> _loadNickname(User user) async {
    final profile = await ref.read(userRepositoryProvider).loadProfile(user);
    if (mounted) {
      _nickname.text = profile.nickname;
    }
  }

  Future<void> _saveNickname(User user) async {
    final name = _nickname.text.trim();
    if (name.isEmpty) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(userRepositoryProvider).updateNickname(user.uid, name);
      ref.read(dataVersionProvider.notifier).bump();
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l.nicknameSaved)));
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l.saveFailed('$e'))));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _nickname.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return AlertDialog(
        icon: Icon(
          Icons.person_outline_rounded,
          color: scheme.primary,
          size: 36,
        ),
        title: Text(l.guestModeTitle),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Text(l.guestModeDesc),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.close),
          ),
          FilledButton.icon(
            onPressed: () {
              final router = GoRouter.of(context);
              final guest = ref.read(guestModeProvider.notifier);
              Navigator.of(context).pop();
              guest.exit();
              router.go(Routes.login);
            },
            icon: const Icon(Icons.login_rounded),
            label: Text(l.signInToSync),
          ),
        ],
      );
    }

    return AlertDialog(
      icon: Icon(Icons.account_circle_rounded, color: scheme.primary, size: 36),
      title: Text(l.account),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.signedInAs(user.email ?? user.displayName ?? user.uid)),
            const SizedBox(height: 16),
            FutureBuilder<void>(
              future: _loadFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: GraveLoader(size: 32),
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _nickname,
                        maxLength: 24,
                        decoration: InputDecoration(
                          labelText: l.nickname,
                          border: const OutlineInputBorder(),
                        ),
                        onSubmitted: (_) => _saveNickname(user),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: FilledButton(
                        onPressed: _saving ? null : () => _saveNickname(user),
                        child: Text(l.save),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
        FilledButton.tonalIcon(
          onPressed: () async {
            final auth = ref.read(firebaseAuthProvider);
            Navigator.of(context).pop();
            await auth.signOut();
          },
          icon: const Icon(Icons.logout_rounded),
          label: Text(l.signOut),
        ),
      ],
    );
  }
}
