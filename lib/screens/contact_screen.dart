import 'package:flutter/material.dart';
import 'package:gym_access/constants/app_constants.dart';
import 'package:gym_access/widgets/app_card.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  void _showCallModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Call Gym'),
        content: const Text('Call +90 555 123 45 67 ?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () => Navigator.pop(context),
            child: const Text('Call', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Contact', style: AppTextStyles.title),
          const SizedBox(height: 14),
          InkWell(
            onTap: () => _showCallModal(context),
            borderRadius: BorderRadius.circular(AppSizes.radius),
            child: const AppCard(
              child: Row(
                children: [
                  Icon(Icons.call, color: AppColors.primary),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text('+90 555 123 45 67', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 15, color: AppColors.textSecondary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
