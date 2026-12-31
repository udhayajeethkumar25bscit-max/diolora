import 'package:material_ui/material_ui.dart';

import 'screens/archive_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/phrases_screen.dart';
import 'screens/saved_screen.dart';
import 'services/audio_playback_service.dart';
import 'services/bookmark_service.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_container.dart';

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

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        bookmarks: _bookmarks,
        audio: _audio,
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
        onExploreTap: () => setState(() => _selectedIndex = 2),
      ),
      ExploreScreen(
        bookmarks: _bookmarks,
        audio: _audio,
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
      DialectArchiveScreen(bookmarks: _bookmarks, audio: _audio),
      PhrasesScreen(bookmarks: _bookmarks, audio: _audio),
      SavedScreen(bookmarks: _bookmarks, audio: _audio),
    ];

    return MaterialApp(
      title: 'Dialora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= _desktopBreakpoint;
          final isExtended = constraints.maxWidth >= _extendedRailBreakpoint;
          final content = IndexedStack(
            index: _selectedIndex,
            children: destinations,
          );

          if (isDesktop) {
            return Scaffold(
              body: Row(
                children: [
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    extended: isExtended,
                    labelType: isExtended
                        ? NavigationRailLabelType.none
                        : NavigationRailLabelType.all,
                    onDestinationSelected: (index) =>
                        setState(() => _selectedIndex = index),
                    leading: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.translate_rounded,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          if (isExtended) ...[
                            const SizedBox(width: 8),
                            Text(
                              'Dialora',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w800),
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
                        icon: Icon(Icons.archive_outlined),
                        selectedIcon: Icon(Icons.archive),
                        label: Text('Archive'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.forum_outlined),
                        selectedIcon: Icon(Icons.forum),
                        label: Text('Phrases'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.bookmark_border),
                        selectedIcon: Icon(Icons.bookmark),
                        label: Text('Saved'),
                      ),
                    ],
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
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Icon(Icons.archive_outlined),
                  selectedIcon: Icon(Icons.archive),
                  label: 'Archive',
                ),
                NavigationDestination(
                  icon: Icon(Icons.forum_outlined),
                  selectedIcon: Icon(Icons.forum),
                  label: 'Phrases',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bookmark_border),
                  selectedIcon: Icon(Icons.bookmark),
                  label: 'Saved',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
