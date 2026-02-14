 import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_model.freezed.dart';
part 'attendance_model.g.dart';

@freezed
class Attendance with _$Attendance {
  const factory Attendance({
    required String id,
    required String studentId,
    String? studentName,
    required String classId,
    String? className,
    required DateTime date,
    required String status, // present, absent, late, excused
    String? reason,
    String? notes,
    required String recordedBy,
    DateTime? createdAt,
  }) = _Attendance;

  factory Attendance.fromJson(Map<String, dynamic> json) => 
      _$AttendanceFromJson(json);
}

@freezed
class AttendanceStats with _$AttendanceStats {
  const factory AttendanceStats({
    required double presentPercentage,
    required double absentPercentage,
    required double latePercentage,
    required int totalStudents,
    required int presentCount,
    required int absentCount,
    required int lateCount,
  }) = _AttendanceStats;

  factory AttendanceStats.fromJson(Map<String, dynamic> json) => 
      _$AttendanceStatsFromJson(json);
}
