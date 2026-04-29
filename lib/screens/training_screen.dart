import 'package:flutter/material.dart';
import 'package:gym_access/constants/app_constants.dart';
import 'package:gym_access/models/exercise_model.dart';
import 'package:gym_access/providers/training_provider.dart';
import 'package:gym_access/widgets/app_card.dart';
import 'package:gym_access/widgets/app_text_field.dart';
import 'package:provider/provider.dart';

class TrainingScreen extends StatefulWidget {
  const TrainingScreen({super.key});

  @override
  State<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<TrainingProvider>().loadCustomExercises();
    });
  }

  void _openExerciseForm({ExerciseModel? exercise}) {
    final nameController = TextEditingController(text: exercise?.name ?? '');
    final setsController = TextEditingController(text: exercise?.sets ?? '');
    final repsController = TextEditingController(text: exercise?.repsOrDuration ?? '');
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(exercise == null ? 'Add Exercise' : 'Update Exercise', style: AppTextStyles.sectionTitle),
                const SizedBox(height: 12),
                AppTextField(
                  controller: nameController,
                  hint: 'Exercise Name',
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 10),
                AppTextField(
                  controller: setsController,
                  hint: 'Sets',
                  keyboardType: TextInputType.number,
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 10),
                AppTextField(
                  controller: repsController,
                  hint: 'Reps or Duration',
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;
                      final provider = context.read<TrainingProvider>();
                      if (exercise == null) {
                        await provider.addExercise(
                          name: nameController.text,
                          sets: setsController.text,
                          repsOrDuration: repsController.text,
                        );
                      } else {
                        await provider.updateExercise(
                          ExerciseModel(
                            id: exercise.id,
                            name: nameController.text,
                            sets: setsController.text,
                            repsOrDuration: repsController.text,
                          ),
                        );
                      }
                      if (mounted) Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    child: const Text('Save', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final exercises = context.watch<TrainingProvider>().allExercises;
    return Padding(
      padding: const EdgeInsets.all(AppSizes.screenPadding),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(child: Text('Training Plan', style: AppTextStyles.title)),
              ElevatedButton.icon(
                onPressed: () => _openExerciseForm(),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('Add Exercise', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: exercises.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = exercises[i];
                return AppCard(
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(color: Color(0x1A0E8F88), shape: BoxShape.circle),
                        child: const Icon(Icons.fitness_center, color: AppColors.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                            const SizedBox(height: 2),
                            Text(item.subtitle, style: AppTextStyles.muted),
                          ],
                        ),
                      ),
                      if (item.isDefault)
                        const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textSecondary)
                      else
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => _openExerciseForm(exercise: item),
                              icon: const Icon(Icons.edit_outlined, size: 20),
                            ),
                            IconButton(
                              onPressed: () => context.read<TrainingProvider>().deleteExercise(item.id!),
                              icon: const Icon(Icons.delete_outline, color: AppColors.accent, size: 20),
                            ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
