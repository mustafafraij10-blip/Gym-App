import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:gym_access/constants/app_constants.dart';
import 'package:gym_access/screens/contact_screen.dart';
import 'package:gym_access/screens/home_screen.dart';
import 'package:gym_access/screens/profile_screen.dart';
import 'package:gym_access/screens/training_screen.dart';
import 'package:qr_flutter/qr_flutter.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _index = 0;
  final _screens = const [
    HomeScreen(),
    ProfileScreen(),
    TrainingScreen(),
    ContactScreen(),
  ];

  void _openQrModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _QrModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: _screens[_index]),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: _openQrModal,
        backgroundColor: AppColors.accent,
        shape: const CircleBorder(),
        child: const Icon(Icons.qr_code_2, color: Colors.white),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: Colors.white,
        child: SizedBox(
          height: 66,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _item(0, Icons.home_rounded, 'Anasayfa'),
              _item(1, Icons.person_outline_rounded, 'Profil'),
              const SizedBox(width: 28),
              _item(2, Icons.fitness_center_rounded, 'Antrenmanlar'),
              _item(3, Icons.call_outlined, 'İletişim'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(int i, IconData icon, String label) {
    final active = _index == i;
    return InkWell(
      onTap: () => setState(() => _index = i),
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: active ? AppColors.primary : AppColors.textSecondary),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: active ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QrModal extends StatefulWidget {
  const _QrModal();

  @override
  State<_QrModal> createState() => _QrModalState();
}

class _QrModalState extends State<_QrModal> {
  int _seconds = 30;
  late String _qrData;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _generate();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds == 0) {
        _generate();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  void _generate() {
    final random = Random().nextInt(999999);
    setState(() {
      _qrData = 'GYM-${DateTime.now().millisecondsSinceEpoch}-$random';
      _seconds = 30;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Gym Access QR', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 14),
          QrImageView(data: _qrData, size: 210),
          const SizedBox(height: 12),
          Text('Refresh in $_seconds s', style: AppTextStyles.muted),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
