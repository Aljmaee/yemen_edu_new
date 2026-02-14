 import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_model.freezed.dart';
part 'exam_model.g.dart';

@freezed
class Exam with _$Exam {
  const factory Exam({
    required String id,
    required String name,
    required String type, // midterm, final, quiz
    required String subject,
    required String gradeId,
    String? gradeName,
    required DateTime examDate,
    required double totalMarks,
    required double passMarks,
    String? description,
    required String createdBy,
    DateTime? createdAt,
  }) = _Exam;

  factory Exam.fromJson(Map<String, dynamic> json) => _$ExamFromJson(json);
}

@freezed
class ExamResult with _$ExamResult {
  const factory ExamResult({
    required String id,
    required String examId,
    required String studentId,
    String? studentName,
    required double marks,
    required double percentage,
    String? grade, // A, B, C, D, F
    String? status, // pass, fail
    String? notes,
    DateTime? createdAt,
  }) = _ExamResult;

  factory ExamResult.fromJson(Map<String, dynamic> json) => 
      _$ExamResultFromJson(json);
}
