import 'package:flutter/material.dart';
import 'package:gym_access/constants/app_constants.dart';
import 'package:gym_access/providers/auth_provider.dart';
import 'package:gym_access/providers/profile_provider.dart';
import 'package:gym_access/screens/auth/login_screen.dart';
import 'package:gym_access/screens/membership_screen.dart';
import 'package:gym_access/screens/personal_info_screen.dart';
import 'package:gym_access/widgets/app_card.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final auth = context.read<AuthProvider>();
    final user = auth.currentUser;
    if (user?.id != null) {
      context.read<ProfileProvider>().loadPersonalInfo(user!.id!, user.fullName);
    }
  }

  void _showLanguageSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          const Text('Language', style: AppTextStyles.sectionTitle),
          ListTile(title: const Text('Turkish'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Arabic'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('English'), onTap: () => Navigator.pop(context)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    await context.read<AuthProvider>().logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Profile', style: AppTextStyles.title),
          const SizedBox(height: 14),
          _item(
            icon: Icons.badge_outlined,
            label: 'Personal Info',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PersonalInfoScreen())),
          ),
          const SizedBox(height: 10),
          _item(
            icon: Icons.workspace_premium_outlined,
            label: 'Membership Info',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MembershipScreen())),
          ),
          const SizedBox(height: 10),
          _item(icon: Icons.language_outlined, label: 'Language', onTap: _showLanguageSheet),
          const SizedBox(height: 10),
          _item(icon: Icons.logout_rounded, label: 'Logout', onTap: _logout, danger: true),
        ],
      ),
    );
  }

  Widget _item({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool danger = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radius),
      child: AppCard(
        child: Row(
          children: [
            Icon(icon, color: danger ? AppColors.accent : AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: danger ? AppColors.accent : AppColors.textPrimary,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 15, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
