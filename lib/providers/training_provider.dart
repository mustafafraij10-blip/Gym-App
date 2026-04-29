import 'package:flutter/material.dart';
import 'package:gym_access/models/exercise_model.dart';
import 'package:gym_access/services/database_service.dart';

class TrainingProvider extends ChangeNotifier {
  final List<ExerciseModel> _defaultExercises = [
    ExerciseModel(
        name: 'Cardio', sets: '4', repsOrDuration: '12 reps', isDefault: true),
  ];

  List<ExerciseModel> _customExercises = [];

  List<ExerciseModel> get allExercises =>
      [..._defaultExercises, ..._customExercises];

  Future<void> loadCustomExercises() async {
    _customExercises = await DatabaseService.instance.getExercises();
    notifyListeners();
  }

  Future<void> addExercise({
    required String name,
    required String sets,
    required String repsOrDuration,
  }) async {
    await DatabaseService.instance.addExercise(
      ExerciseModel(
          name: name.trim(),
          sets: sets.trim(),
          repsOrDuration: repsOrDuration.trim()),
    );
    await loadCustomExercises();
  }

  Future<void> updateExercise(ExerciseModel exercise) async {
    await DatabaseService.instance.updateExercise(exercise);
    await loadCustomExercises();
  }

  Future<void> deleteExercise(int id) async {
    await DatabaseService.instance.deleteExercise(id);
    await loadCustomExercises();
  }
}
