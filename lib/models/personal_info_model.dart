class PersonalInfoModel {
  final int? userId;
  final String fullName;
  final String birthDate;
  final String gender;

  PersonalInfoModel({
    this.userId,
    required this.fullName,
    required this.birthDate,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'full_name': fullName,
      'birth_date': birthDate,
      'gender': gender,
    };
  }

  factory PersonalInfoModel.fromMap(Map<String, dynamic> map) {
    return PersonalInfoModel(
      userId: map['user_id'] as int?,
      fullName: map['full_name'] as String? ?? '',
      birthDate: map['birth_date'] as String? ?? '',
      gender: map['gender'] as String? ?? '',
    );
  }
}
