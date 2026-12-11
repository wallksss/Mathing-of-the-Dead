import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../auth/account_button.dart';
import '../auth/guest_provider.dart';
import '../data/local_guest_store.dart';
import '../data/models.dart';
import '../data/user_repository.dart';
import '../game/engine/difficulty.dart';
import '../l10n/generated/app_localizations.dart';
import '../routing/routes.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// Every plate the player solved (Firestore or local guest store), with its
/// LaTeX rendering.
class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  late Future<List<SolveRecord>> _future = _load();
  Difficulty? _filter;

  Future<List<SolveRecord>> _load() {
    final user = ref.read(currentUserProvider);
    if (user != null) {
      return ref.read(userRepositoryProvider).history(user.uid);
    }
    return ref.read(localGuestStoreProvider).history();
  }

  void _reload() => setState(() => _future = _load());

  @override
  Widget build(BuildContext context) {
    ref.listen(dataVersionProvider, (_, _) => _reload());
    ref.listen(currentUserProvider, (_, _) => _reload());
    ref.listen(guestModeProvider, (_, _) => _reload());
    final l = AppLocalizations.of(context);
    final isGuest = ref.watch(currentUserProvider) == null;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.historyTitle),
        actions: [
          IconButton(
            tooltip: l.retry,
            onPressed: _reload,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const AccountButton(),
        ],
      ),
      body: Column(
        children: [
          if (isGuest)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Card(
                margin: EdgeInsets.zero,
                color: scheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final textScale =
                          MediaQuery.textScalerOf(context).scale(16) / 16;
                      final compact = constraints.maxWidth / textScale < 460;
                      final notice = Row(
                        children: [
                          Icon(
                            Icons.cloud_off_rounded,
                            color: scheme.onSecondaryContainer,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              l.guestHistoryNotice,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSecondaryContainer),
                            ),
                          ),
                        ],
                      );
                      final action = FilledButton.tonal(
                        onPressed: () {
                          ref.read(guestModeProvider.notifier).exit();
                          context.go(Routes.login);
                        },
                        child: Text(l.signInToSync),
                      );
                      if (compact) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            notice,
                            const SizedBox(height: 8),
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: action,
                            ),
                          ],
                        );
                      }
                      return Row(
                        children: [
                          Expanded(child: notice),
                          const SizedBox(width: 10),
                          action,
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  ChoiceChip(
                    label: Text(l.allLevels),
                    selected: _filter == null,
                    onSelected: (_) => setState(() => _filter = null),
                  ),
                  for (final d in Difficulty.values)
                    ChoiceChip(
                      avatar: Icon(levelIcon(d), size: 18),
                      label: Text(levelName(l, d)),
                      selected: _filter == d,
                      onSelected: (_) => setState(() => _filter = d),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<SolveRecord>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return ErrorRetry(error: snapshot.error!, onRetry: _reload);
                }
                if (!snapshot.hasData) {
                  return GraveLoader(message: l.loadingGraveyard);
                }
                final records = snapshot.data!
                    .where((r) => _filter == null || r.level == _filter)
                    .toList();
                if (records.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(l.historyEmpty, textAlign: TextAlign.center),
                    ),
                  );
                }
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = (constraints.maxWidth / 420).floor().clamp(
                      1,
                      3,
                    );
                    final textScale =
                        (MediaQuery.textScalerOf(context).scale(16) / 16).clamp(
                          1.0,
                          1.5,
                        );
                    return GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisExtent: 156 * textScale,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: records.length,
                      itemBuilder: (context, i) =>
                          _RecordCard(record: records[i]),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordCard extends StatelessWidget {
  const _RecordCard({required this.record});

  final SolveRecord record;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final dateLocale = DateFormat.localeExists(locale) ? locale : 'en';
    final solvedAt = record.solvedAt?.toLocal();
    var date = '';
    if (solvedAt != null) {
      try {
        date = DateFormat.yMMMd(dateLocale).add_Hm().format(solvedAt);
      } catch (_) {
        date = DateFormat.yMMMd('en').add_Hm().format(solvedAt);
      }
    }
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final textScale =
                    MediaQuery.textScalerOf(context).scale(16) / 16;
                final plateBadge = Directionality(
                  textDirection: TextDirection.ltr,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F7F2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: const Color(0xFF1F1F1F),
                        width: 2,
                      ),
                    ),
                    child: Text(
                      record.plate.split('').join(' '),
                      style: plateTextStyle(
                        size: 18,
                        color: const Color(0xFF111111),
                      ),
                    ),
                  ),
                );
                final pointsText = Text(
                  l.pointsShort(record.points),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                );
                if (constraints.maxWidth / textScale < 260) {
                  return Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      plateBadge,
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            levelIcon(record.level),
                            size: 18,
                            color: scheme.primary,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              levelName(l, record.level),
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                        ],
                      ),
                      pointsText,
                    ],
                  );
                }
                return Row(
                  children: [
                    plateBadge,
                    const SizedBox(width: 8),
                    Icon(
                      levelIcon(record.level),
                      size: 18,
                      color: scheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        levelName(l, record.level),
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelLarge,
                      ),
                    ),
                    const SizedBox(width: 8),
                    pointsText,
                  ],
                );
              },
            ),
            Expanded(
              child: Center(child: MathView(record.latex, fontSize: 22)),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    date,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                if (record.usedHint)
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb_rounded,
                        size: 14,
                        color: scheme.tertiary,
                      ),
                      const SizedBox(width: 2),
                      Text(l.withHint, style: theme.textTheme.bodySmall),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
