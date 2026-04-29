import 'package:flutter/material.dart';
import 'package:gym_access/constants/app_constants.dart';
import 'package:gym_access/providers/auth_provider.dart';
import 'package:gym_access/widgets/app_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userName = context.watch<AuthProvider>().currentUser?.fullName ?? 'Member';
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome, $userName', style: AppTextStyles.title),
          const SizedBox(height: 18),
          const Text('Clubs', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 10),
          const Row(
            children: [
              Expanded(child: _ClubCard(title: 'Main Club', subTitle: 'Open 06:00 - 23:00')),
              SizedBox(width: 10),
              Expanded(child: _ClubCard(title: 'VIP Club', subTitle: 'Open 24/7')),
            ],
          ),
          const SizedBox(height: 18),
          const Text('Group Classes', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 10),
          const _ClassCard(title: 'Yoga', days: 'Mon - Wed - Fri', time: '08:00 - 09:00'),
          const SizedBox(height: 10),
          const _ClassCard(title: 'Crossfit', days: 'Tue - Thu', time: '18:30 - 19:30'),
          const SizedBox(height: 10),
          const _ClassCard(title: 'Pilates', days: 'Sat', time: '11:00 - 12:00'),
        ],
      ),
    );
  }
}

class _ClubCard extends StatelessWidget {
  const _ClubCard({required this.title, required this.subTitle});
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.apartment_rounded, color: AppColors.primary),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(subTitle, style: AppTextStyles.muted),
        ],
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({required this.title, required this.days, required this.time});
  final String title;
  final String days;
  final String time;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0x1A0E8F88),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.groups_2_rounded, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(days, style: AppTextStyles.muted),
                Text(time, style: AppTextStyles.muted),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
