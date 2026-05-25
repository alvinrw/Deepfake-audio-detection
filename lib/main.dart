import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/theme.dart';
import 'features/auth/login_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/detection/select_method_screen.dart';
import 'features/results/analysis_report_screen.dart';
import 'features/settings/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light; // Default to light mode matching figma
  bool _isLoggedIn = false; // Controls authentication state

  void _changeTheme(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  void _setLoggedIn(bool loggedIn) {
    setState(() {
      _isLoggedIn = loggedIn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DeepGuard AI',
      debugShowCheckedModeBanner: false,
      theme: DeepGuardTheme.lightTheme,
      darkTheme: DeepGuardTheme.darkTheme,
      themeMode: _themeMode,
      home: _isLoggedIn
          ? MainShell(
              onThemeChanged: _changeTheme,
              onLogout: () => _setLoggedIn(false),
            )
          : LoginScreen(
              onThemeChanged: _changeTheme,
              onLoginSuccess: () => _setLoggedIn(true),
            ),
    );
  }
}

class MainShell extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged;
  final VoidCallback onLogout;

  const MainShell({
    Key? key,
    required this.onThemeChanged,
    required this.onLogout,
  }) : super(key: key);

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Build subpages dynamically
    final List<Widget> pages = [
      DashboardScreen(
        onStartDetection: () {
          // Open direct upload selection
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SelectMethodScreen(
                onBack: () => Navigator.pop(context),
                onThemeChanged: widget.onThemeChanged,
              ),
            ),
          );
        },
        onViewReport: (fileName, score, isAuthentic) {
          // Open specific completed reports
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AnalysisReportScreen(
                fileName: fileName,
                fileFormat: fileName.split('.').last.toUpperCase(),
                fileSize: fileName.contains('wawancara') ? '3.2 MB' : '12.4 MB',
                fileDuration: '02:45',
                aiModel: 'NeuralSync v4',
                onBackToDashboard: () => Navigator.pop(context),
                onThemeChanged: widget.onThemeChanged,
              ),
            ),
          );
        },
        onThemeChanged: widget.onThemeChanged,
      ),
      // Tab 1 is direct detection flow
      SelectMethodScreen(
        onBack: () {
          setState(() {
            _currentIndex = 0; // Return home
          });
        },
        onThemeChanged: widget.onThemeChanged,
      ),
      // Tab 2 is settings
      SettingsScreen(
        onThemeChanged: widget.onThemeChanged,
        onLogout: widget.onLogout,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.shield_outlined, color: theme.primaryColor, size: 24),
            const SizedBox(width: 8),
            Text(
              'DeepGuard',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: theme.primaryColor,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: theme.colorScheme.onSurface,
            ),
            onPressed: () {
              widget.onThemeChanged(isDark ? ThemeMode.light : ThemeMode.dark);
            },
          ),
          const SizedBox(width: 8),
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.primaryColor.withOpacity(0.15),
              border: Border.all(color: theme.primaryColor.withOpacity(0.3)),
            ),
            child: Icon(Icons.person_outline, size: 16, color: theme.primaryColor),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth <= 650;

          if (isMobile) {
            // Mobile layout has BottomNavigationBar
            return pages[_currentIndex];
          } else {
            // Desktop / Tablet layout has left NavigationRail
            return Row(
              children: [
                NavigationRail(
                  selectedIndex: _currentIndex,
                  onDestinationSelected: (int index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  labelType: NavigationRailLabelType.all,
                  backgroundColor: theme.brightness == Brightness.dark
                      ? const Color(0xFF171F33).withOpacity(0.8)
                      : Colors.white,
                  selectedIconTheme: IconThemeData(color: theme.primaryColor),
                  selectedLabelTextStyle: GoogleFonts.geist(
                    color: theme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                  unselectedLabelTextStyle: GoogleFonts.geist(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24.0),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: theme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.shield, color: theme.primaryColor),
                    ),
                  ),
                  trailing: Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 24.0),
                        child: IconButton(
                          icon: const Icon(Icons.logout, color: Colors.redAccent),
                          onPressed: widget.onLogout,
                        ),
                      ),
                    ),
                  ),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Beranda'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.radar),
                      selectedIcon: Icon(Icons.radar),
                      label: Text('Deteksi'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: Text('Setelan'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1, thickness: 1, color: Colors.white10),
                Expanded(child: pages[_currentIndex]),
              ],
            );
          }
        },
      ),
      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth <= 650;
          if (!isMobile) return const SizedBox.shrink();

          return Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: theme.primaryColor.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, -4),
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: BottomNavigationBar(
                currentIndex: _currentIndex,
                onTap: (int index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                backgroundColor: theme.brightness == Brightness.dark
                    ? const Color(0xFF171F33).withOpacity(0.9)
                    : Colors.white,
                selectedItemColor: theme.primaryColor,
                unselectedItemColor: theme.colorScheme.onSurfaceVariant,
                selectedLabelStyle: GoogleFonts.geist(
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
                unselectedLabelStyle: GoogleFonts.geist(
                  fontSize: 10,
                ),
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined),
                    activeIcon: Icon(Icons.home),
                    label: 'Beranda',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.radar),
                    activeIcon: Icon(Icons.radar),
                    label: 'Deteksi',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.settings_outlined),
                    activeIcon: Icon(Icons.settings),
                    label: 'Setelan',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
