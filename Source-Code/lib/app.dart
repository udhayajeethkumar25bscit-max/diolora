import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/archive_screen.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saved_screen.dart';
import 'services/audio_playback_service.dart';
import 'services/bookmark_service.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_container.dart';

class _SelectTabIntent extends Intent {
  const _SelectTabIntent(this.index);
  final int index;
}

class DialoraApp extends StatefulWidget {
  const DialoraApp({super.key});

  @override
  State<DialoraApp> createState() => _DialoraAppState();
}

class _DialoraAppState extends State<DialoraApp> {
  static const _desktopBreakpoint = 720.0;
  static const _extendedRailBreakpoint = 1100.0;

  final BookmarkService _bookmarks = BookmarkService();
  final AudioPlaybackService _audio = AudioPlaybackService();
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _bookmarks.load();
  }

  @override
  void dispose() {
    _bookmarks.dispose();
    _audio.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        bookmarks: _bookmarks,
        audio: _audio,
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
        onExploreTap: () => _selectTab(1),
      ),
      DialectArchiveScreen(bookmarks: _bookmarks, audio: _audio),
      LearnScreen(bookmarks: _bookmarks, audio: _audio),
      SavedScreen(bookmarks: _bookmarks, audio: _audio),
      ProfileScreen(
        bookmarks: _bookmarks,
        audio: _audio,
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    ];

    return MaterialApp(
      title: 'Dialora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Shortcuts(
        shortcuts: const <ShortcutActivator, Intent>{
          SingleActivator(LogicalKeyboardKey.digit1, alt: true):
              _SelectTabIntent(0),
          SingleActivator(LogicalKeyboardKey.digit2, alt: true):
              _SelectTabIntent(1),
          SingleActivator(LogicalKeyboardKey.digit3, alt: true):
              _SelectTabIntent(2),
          SingleActivator(LogicalKeyboardKey.digit4, alt: true):
              _SelectTabIntent(3),
          SingleActivator(LogicalKeyboardKey.digit5, alt: true):
              _SelectTabIntent(4),
        },
        child: Actions(
          actions: <Type, Action<Intent>>{
            _SelectTabIntent: CallbackAction<_SelectTabIntent>(
              onInvoke: (intent) => _selectTab(intent.index),
            ),
          },
          child: Focus(
            autofocus: true,
            child: FocusTraversalGroup(
              policy: ReadingOrderTraversalPolicy(),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop =
                      constraints.maxWidth >= _desktopBreakpoint;
                  final isExtended =
                      constraints.maxWidth >= _extendedRailBreakpoint;
                  final content = IndexedStack(
                    index: _selectedIndex,
                    children: destinations,
                  );

                  if (isDesktop) {
                    return Scaffold(
                      body: Row(
                        children: [
                          Semantics(
                            label: 'Primary navigation',
                            child: NavigationRail(
                              selectedIndex: _selectedIndex,
                              extended: isExtended,
                              labelType: isExtended
                                  ? NavigationRailLabelType.none
                                  : NavigationRailLabelType.all,
                              onDestinationSelected: _selectTab,
                              leading: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.translate_rounded,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                    if (isExtended) ...[
                                      const SizedBox(width: 8),
                                      Text(
                                        'Dialora',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              destinations: const [
                                NavigationRailDestination(
                                  icon: Icon(Icons.home_outlined),
                                  selectedIcon: Icon(Icons.home),
                                  label: Text('Home'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.explore_outlined),
                                  selectedIcon: Icon(Icons.explore),
                                  label: Text('Explore'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.school_outlined),
                                  selectedIcon: Icon(Icons.school),
                                  label: Text('Learn'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.favorite_outline),
                                  selectedIcon: Icon(Icons.favorite),
                                  label: Text('Favorite'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.person_outline),
                                  selectedIcon: Icon(Icons.person),
                                  label: Text('Profile'),
                                ),
                              ],
                            ),
                          ),
                          const VerticalDivider(width: 1),
                          Expanded(
                            child: ResponsiveContainer(
                              maxWidth: 1080,
                              child: content,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return Scaffold(
                    body: content,
                    bottomNavigationBar: Semantics(
                      label: 'Primary navigation',
                      child: NavigationBar(
                        selectedIndex: _selectedIndex,
                        onDestinationSelected: _selectTab,
                        destinations: const [
                          NavigationDestination(
                            tooltip: 'Home (Alt+1)',
                            icon: Icon(Icons.home_outlined),
                            selectedIcon: Icon(Icons.home),
                            label: 'Home',
                          ),
                          NavigationDestination(
                            tooltip: 'Explore dialects (Alt+2)',
                            icon: Icon(Icons.explore_outlined),
                            selectedIcon: Icon(Icons.explore),
                            label: 'Explore',
                          ),
                          NavigationDestination(
                            tooltip: 'Learn and practice (Alt+3)',
                            icon: Icon(Icons.school_outlined),
                            selectedIcon: Icon(Icons.school),
                            label: 'Learn',
                          ),
                          NavigationDestination(
                            tooltip: 'Favorite dialects and phrases (Alt+4)',
                            icon: Icon(Icons.favorite_outline),
                            selectedIcon: Icon(Icons.favorite),
                            label: 'Favorite',
                          ),
                          NavigationDestination(
                            tooltip: 'User profile (Alt+5)',
                            icon: Icon(Icons.person_outline),
                            selectedIcon: Icon(Icons.person),
                            label: 'Profile',
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
