class ExerciseModel {
  final int? id;
  final String name;
  final String sets;
  final String repsOrDuration;
  final bool isDefault;

  ExerciseModel({
    this.id,
    required this.name,
    required this.sets,
    required this.repsOrDuration,
    this.isDefault = false,
  });

  String get subtitle => '$sets set - $repsOrDuration';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'sets': sets,
      'reps_or_duration': repsOrDuration,
    };
  }

  factory ExerciseModel.fromMap(Map<String, dynamic> map) {
    return ExerciseModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      sets: map['sets'] as String,
      repsOrDuration: map['reps_or_duration'] as String,
    );
  }
}
