import 'package:flutter/material.dart';
import 'package:gym_access/constants/app_constants.dart';
import 'package:gym_access/providers/auth_provider.dart';
import 'package:gym_access/providers/profile_provider.dart';
import 'package:gym_access/widgets/app_text_field.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _birthController = TextEditingController();
  final _genderController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final info = context.read<ProfileProvider>().personalInfo;
    if (info != null && _nameController.text.isEmpty) {
      _nameController.text = info.fullName;
      _birthController.text = info.birthDate;
      _genderController.text = info.gender;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _birthController.dispose();
    _genderController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      firstDate: DateTime(1960),
      lastDate: now,
      initialDate: DateTime(now.year - 20),
    );
    if (selected != null) {
      _birthController.text = DateFormat('dd.MM.yyyy').format(selected);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final userId = context.read<AuthProvider>().currentUser?.id;
    if (userId == null) return;
    await context.read<ProfileProvider>().savePersonalInfo(
          userId: userId,
          fullName: _nameController.text,
          birthDate: _birthController.text,
          gender: _genderController.text,
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.background, title: const Text('Personal Info')),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                controller: _nameController,
                hint: 'Full Name',
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _birthController,
                hint: 'Birth Date',
                readOnly: true,
                onTap: _pickDate,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _genderController,
                hint: 'Gender',
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  child: const Text('Save', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
