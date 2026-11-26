import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../collections/presentation/collections_panel.dart';
import '../../collections/presentation/template_catalog_sheet.dart';
import '../../request_builder/presentation/request_editor_screen.dart';
import '../../settings/presentation/settings_screen.dart';
import '../application/active_tabs_provider.dart';
import '../application/request_tab_controller.dart';

class WorkspaceScreen extends ConsumerStatefulWidget {
  const WorkspaceScreen({super.key});

  @override
  ConsumerState<WorkspaceScreen> createState() => _WorkspaceScreenState();
}

class _WorkspaceScreenState extends ConsumerState<WorkspaceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final collectionsAsync = ref.read(collectionsStreamProvider);
      collectionsAsync.whenData((collections) {
        if (collections.isNotEmpty || !mounted) return;
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => const FractionallySizedBox(
            heightFactor: 0.86,
            child: TemplateCatalogSheet(),
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final index = ref.watch(workspacePageIndexProvider);
    final pages = [
      const _RequestWorkspacePane(),
      const Padding(padding: EdgeInsets.all(12), child: CollectionsPanel()),
      const SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Natorix')),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) =>
            ref.read(workspacePageIndexProvider.notifier).setPage(value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.send), label: 'Workspace'),
          NavigationDestination(icon: Icon(Icons.folder), label: 'Collections'),
          NavigationDestination(icon: Icon(Icons.tune), label: 'Settings'),
        ],
      ),
    );
  }
}

class _RequestWorkspacePane extends ConsumerWidget {
  const _RequestWorkspacePane();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabState = ref.watch(requestTabControllerProvider);
    final tabController = ref.read(requestTabControllerProvider.notifier);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 720;

        return Column(
          children: [
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                itemCount: tabState.tabs.length + 1,
                itemBuilder: (context, index) {
                  if (index == tabState.tabs.length) {
                    return ActionChip(
                      label: const Text('+ New Tab'),
                      onPressed: () => tabController.addTab(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: 'Request ${tabState.tabs.length + 1}',
                      ),
                    );
                  }

                  final tab = tabState.tabs[index];
                  final selected = index == tabState.activeIndex;
                  return InputChip(
                    label: Text(tab.title),
                    selected: selected,
                    onPressed: () => tabController.activate(index),
                    onDeleted: tabState.tabs.length > 1
                        ? () => tabController.closeTab(index)
                        : null,
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: 6),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 6 : 12),
                child: const RequestEditorScreen(),
              ),
            ),
          ],
        );
      },
    );
  }
}
