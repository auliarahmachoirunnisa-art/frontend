import 'package:flutter/material.dart';

import 'screens/akun_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/kamera_screen.dart';
import 'screens/notifikasi_screen.dart';
import 'screens/sensor_screen.dart';
import 'theme.dart';

void main() => runApp(const RimbaApp());

class RimbaApp extends StatelessWidget {
  const RimbaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rimba Monitor',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const MainShell(),
    );
  }
}

/// Kerangka utama: 5 tab di navigasi bawah.
/// 0 Beranda · 1 Sensor · 2 Kamera · 3 Notifikasi · 4 Akun
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _go(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DashboardScreen(onOpenTab: _go),
      const SensorScreen(),
      const KameraScreen(),
      NotifikasiScreen(onOpenTab: _go),
      const AkunScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _index, children: pages),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _go,
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.grid_view_rounded),
              label: 'Beranda',
            ),
            const NavigationDestination(
              icon: Icon(Icons.monitor_heart_outlined),
              label: 'Sensor',
            ),
            const NavigationDestination(
              icon: Icon(Icons.videocam_outlined),
              label: 'Kamera',
            ),
            NavigationDestination(
              icon: Badge(
                label: const Text('3'),
                backgroundColor: AppColors.red,
                textColor: Colors.white,
                child: const Icon(Icons.notifications_none_rounded),
              ),
              label: 'Notifikasi',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              label: 'Akun',
            ),
          ],
        ),
      ),
    );
  }
}
