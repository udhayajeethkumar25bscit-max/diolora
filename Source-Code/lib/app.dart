import 'package:material_ui/material_ui.dart';

import 'screens/archive_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/phrases_screen.dart';
import 'screens/saved_screen.dart';
import 'services/audio_playback_service.dart';
import 'services/bookmark_service.dart';
import 'theme/app_theme.dart';

class DialoraApp extends StatefulWidget {
  const DialoraApp({super.key});

  @override
  State<DialoraApp> createState() => _DialoraAppState();
}

class _DialoraAppState extends State<DialoraApp> {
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
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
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
      ),
    );
  }
}
