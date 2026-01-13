import 'package:flutter/material.dart';
import 'package:tickethub_scanner/scanner_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentPageIndex = 0;

  // The list of pages to switch between
  final List<Widget> pages = [
    const ScannerPage(),
    const Center(child: Text("History Page")),
    const Center(child: Text("Settings Page")),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: pages[currentPageIndex],
      
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        selectedIndex: currentPageIndex,
        indicatorColor: theme.colorScheme.onPrimary,
        destinations: const <Widget>[
          NavigationDestination(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Scanner',
          ),
          NavigationDestination(
            icon: Icon(Icons.history), 
            label: 'History'
          ),
          NavigationDestination(
            icon: Icon(Icons.settings), 
            label: 'Settings'
          ),
        ],
      ),
    );
  }
}