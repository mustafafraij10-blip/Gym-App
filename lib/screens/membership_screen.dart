import 'package:flutter/material.dart';
import 'package:gym_access/constants/app_constants.dart';
import 'package:gym_access/widgets/app_card.dart';

class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.background, title: const Text('Membership Info')),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        child: AppCard(
          child: Column(
            children: const [
              _RowInfo(label: 'Membership Type', value: 'Premium'),
              _RowInfo(label: 'Status', value: 'Active'),
              _RowInfo(label: 'Start Date', value: '01.01.2026'),
              _RowInfo(label: 'End Date', value: '31.12.2026'),
              _RowInfo(label: 'Remaining Days', value: '247 days', isLast: true),
            ],
          ),
        ),
      ),
    );
  }
}

class _RowInfo extends StatelessWidget {
  const _RowInfo({required this.label, required this.value, this.isLast = false});
  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.muted),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
