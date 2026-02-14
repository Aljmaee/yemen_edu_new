 import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_model.freezed.dart';
part 'teacher_model.g.dart';

@freezed
class Teacher with _$Teacher {
  const factory Teacher({
    required String id,
    required String fullName,
    required String teacherCode,
    String? email,
    String? phone,
    String? address,
    required DateTime birthDate,
    String? gender,
    String? photoUrl,
    required String qualification,
    required String specialization,
    required DateTime hireDate,
    String? status,
    double? salary,
    String? schoolId,
    String? schoolName,
    List<String>? subjects,
    List<String>? classes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Teacher;

  factory Teacher.fromJson(Map<String, dynamic> json) => 
      _$TeacherFromJson(json);
}
