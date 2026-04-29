import 'package:flutter/material.dart';
import 'package:gym_access/models/personal_info_model.dart';
import 'package:gym_access/services/database_service.dart';

class ProfileProvider extends ChangeNotifier {
  PersonalInfoModel? _personalInfo;

  PersonalInfoModel? get personalInfo => _personalInfo;

  Future<void> loadPersonalInfo(int userId, String fallbackName) async {
    final fromDb = await DatabaseService.instance.getPersonalInfo(userId);
    _personalInfo = fromDb ??
        PersonalInfoModel(
          userId: userId,
          fullName: fallbackName,
          birthDate: '01.01.1995',
          gender: 'Male',
        );
    notifyListeners();
  }

  Future<void> savePersonalInfo({
    required int userId,
    required String fullName,
    required String birthDate,
    required String gender,
  }) async {
    final info = PersonalInfoModel(
      userId: userId,
      fullName: fullName.trim(),
      birthDate: birthDate.trim(),
      gender: gender.trim(),
    );
    await DatabaseService.instance.upsertPersonalInfo(info);
    _personalInfo = info;
    notifyListeners();
  }
}
