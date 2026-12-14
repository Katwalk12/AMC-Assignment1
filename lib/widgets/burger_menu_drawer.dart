import 'package:flutter/material.dart';
import 'package:myapp/models/nav_item.dart';

/// Left-side navigation drawer opened by the AppBar's burger menu button.
class BurgerMenuDrawer extends StatelessWidget {
  const BurgerMenuDrawer({
    super.key,
    required this.selectedSection,
    required this.onSelectSection,
  });

  final NavSection selectedSection;
  final ValueChanged<NavSection> onSelectSection;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(color: colorScheme.primaryContainer),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      child: const Icon(Icons.person, size: 28),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Welcome, Explorer',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Navigation Study App',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colorScheme.onPrimaryContainer),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  for (final section in NavSection.values)
                    ListTile(
                      leading: Icon(
                        section == selectedSection
                            ? section.selectedIcon
                            : section.icon,
                      ),
                      title: Text(section.label),
                      selected: section == selectedSection,
                      selectedTileColor: colorScheme.secondaryContainer
                          .withValues(alpha: 0.5),
                      onTap: () {
                        // Close the drawer before switching the active section.
                        Navigator.of(context).pop();
                        onSelectSection(section);
                      },
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 18,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Need help? Tap the chat icon below.',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colorScheme.onSurfaceVariant),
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
