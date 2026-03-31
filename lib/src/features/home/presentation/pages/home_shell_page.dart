import 'package:flutter/material.dart';
import 'package:my_app/src/core/services/local_storage_service.dart';
import 'package:my_app/src/core/utils/app_logger.dart';
import 'package:my_app/src/features/home/presentation/widgets/home_tab.dart';
import 'package:my_app/src/features/home/presentation/widgets/profile_tab.dart';
import 'package:my_app/src/features/home/presentation/widgets/settings_tab.dart';
import 'package:my_app/src/shared/extensions/build_context_x.dart';

class HomeShellPage extends StatefulWidget {
  const HomeShellPage({super.key});

  @override
  State<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends State<HomeShellPage> {
  int currentIndex = 0;

  late final List<Widget> pages = const [
    HomeTab(),
    ProfileTab(),
    SettingsTab(),
  ];

  @override
  void initState() {
    super.initState();
    currentIndex =
        int.tryParse(
          LocalStorageService.getString(
            StorageKeys.selectedTab,
            defaultValue: '0',
          ),
        ) ??
        0;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (value) {
          setState(() => currentIndex = value);
          final labels = [l10n.homeTab, l10n.profileTab, l10n.settingsTab];
          LocalStorageService.setString(StorageKeys.selectedTab, '$value');
          AppLogger.debug('Bottom navigation changed', data: labels[value]);
          context.showToast(l10n.switchedTo(labels[value]));
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: l10n.homeTab,
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: l10n.profileTab,
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: l10n.settingsTab,
          ),
        ],
      ),
    );
  }
}
