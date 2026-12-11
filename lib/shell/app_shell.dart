import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/account_button.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/help_dialog.dart';

/// Scaffold shared by every page after login/guest entry, adapting between a
/// left Material 3 NavigationRail on wide viewports and CurvedNavigationBar on
/// narrow viewports.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _helpIndex = 4;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final current = navigationShell.currentIndex;
    final width = MediaQuery.sizeOf(context).width;

    if (width >= 840) {
      final extended = width >= 1120;
      return Scaffold(
        body: Row(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: NavigationRail(
                        selectedIndex: current,
                        extended: extended,
                        trailingAtBottom: true,
                        labelType: extended
                            ? NavigationRailLabelType.none
                            : NavigationRailLabelType.selected,
                        onDestinationSelected: (index) =>
                            navigationShell.goBranch(
                              index,
                              initialLocation: index == current,
                            ),
                        destinations: [
                          NavigationRailDestination(
                            icon: const Icon(Icons.sports_esports_rounded),
                            label: Text(l.navPlay),
                          ),
                          NavigationRailDestination(
                            icon: const Icon(Icons.leaderboard_rounded),
                            label: Text(l.navRanking),
                          ),
                          NavigationRailDestination(
                            icon: const Icon(Icons.history_edu_rounded),
                            label: Text(l.navHistory),
                          ),
                          NavigationRailDestination(
                            icon: const Icon(Icons.settings_rounded),
                            label: Text(l.navSettings),
                          ),
                        ],
                        trailing: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (extended)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: TextButton.icon(
                                    onPressed: () => showHelpDialog(context),
                                    icon: const Icon(
                                      Icons.help_outline_rounded,
                                    ),
                                    label: Text(l.navHelp),
                                  ),
                                )
                              else
                                IconButton(
                                  tooltip: l.navHelp,
                                  onPressed: () => showHelpDialog(context),
                                  icon: const Icon(Icons.help_outline_rounded),
                                ),
                              const SizedBox(height: 8),
                              AccountButton(extended: extended),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const VerticalDivider(width: 1, thickness: 1),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    final items = <(IconData, String)>[
      (Icons.sports_esports_rounded, l.navPlay),
      (Icons.leaderboard_rounded, l.navRanking),
      (Icons.history_edu_rounded, l.navHistory),
      (Icons.settings_rounded, l.navSettings),
      (Icons.help_outline_rounded, l.navHelp),
    ];
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: CurvedNavigationBar(
        index: current,
        height: 62,
        color: scheme.primaryContainer,
        buttonBackgroundColor: scheme.primary,
        backgroundColor: scheme.surface,
        animationDuration: const Duration(milliseconds: 350),
        items: [
          for (var i = 0; i < items.length; i++)
            Tooltip(
              message: items[i].$2,
              child: Semantics(
                label: items[i].$2,
                selected: i == current,
                button: true,
                child: Icon(
                  items[i].$1,
                  size: 28,
                  color: i == current
                      ? scheme.onPrimary
                      : scheme.onPrimaryContainer,
                ),
              ),
            ),
        ],
        // The help button opens a dialog instead of switching pages.
        letIndexChange: (index) {
          if (index == _helpIndex) {
            showHelpDialog(context);
            return false;
          }
          return true;
        },
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
