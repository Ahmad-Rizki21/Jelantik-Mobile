import 'package:flutter/material.dart';
// Impor widget navigasi baru Anda
import 'package:flutter_application_1/widgets/custom_bottom_navigation.dart'; 
import 'home_screen.dart';
import 'history_screen.dart';
import 'pesan_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  int _previousIndex = 0;

  // Daftar halaman utama sesuai dengan navigasi
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    HistoryScreen(),
    PesanScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _previousIndex = _selectedIndex;
      _selectedIndex = index;
    });
  }

  void _onBackPressed() {
    setState(() {
      _selectedIndex = _previousIndex;
    });
  }

  Widget _buildPesanScreen() {
    return PesanScreen(onBackPressed: _onBackPressed);
  }

  Widget _buildHistoryScreen() {
    return HistoryScreen(onBackPressed: _onBackPressed);
  }

  Widget _buildSettingsScreen() {
    return SettingsScreen(onBackPressed: _onBackPressed);
  }

  @override
  Widget build(BuildContext context) {
    // Build current widget dengan callback untuk HistoryScreen, PesanScreen, dan SettingsScreen
    Widget currentWidget;
    if (_selectedIndex == 1) { // Index 1 = HistoryScreen
      currentWidget = _buildHistoryScreen();
    } else if (_selectedIndex == 2) { // Index 2 = PesanScreen
      currentWidget = _buildPesanScreen();
    } else if (_selectedIndex == 3) { // Index 3 = SettingsScreen
      currentWidget = _buildSettingsScreen();
    } else {
      currentWidget = _widgetOptions.elementAt(_selectedIndex);
    }

    return Scaffold(
      body: Center(
        child: currentWidget,
      ),
      // Gunakan widget baru di sini
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}