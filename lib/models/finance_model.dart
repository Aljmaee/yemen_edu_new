import 'package:freezed_annotation/freezed_annotation.dart';

part 'finance_model.freezed.dart';
part 'finance_model.g.dart';

@freezed
class Fee with _$Fee {
  const factory Fee({
    required String id,
    required String name,
    required String type, // tuition, registration, exam, activity
    required double amount,
    required String gradeId,
    String? gradeName,
    required String academicYear,
    String? description,
    required DateTime dueDate,
    DateTime? createdAt,
  }) = _Fee;

  factory Fee.fromJson(Map<String, dynamic> json) => _$FeeFromJson(json);
}

@freezed
class Payment with _$Payment {
  const factory Payment({
    required String id,
    required String studentId,
    String? studentName,
    required String feeId,
    String? feeName,
    required double amount,
    required DateTime paymentDate,
    required String paymentMethod, // cash, bank, online
    String? referenceNumber,
    String? notes,
    required String receivedBy,
    DateTime? createdAt,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) => 
      _$PaymentFromJson(json);
}

@freezed
class FinancialStats with _$FinancialStats {
  const factory FinancialStats({
    required double totalExpected,
    required double totalCollected,
    required double totalPending,
    required double todayCollection,
    required double monthlyCollection,
    required int totalTransactions,
  }) = _FinancialStats;

  factory FinancialStats.fromJson(Map<String, dynamic> json) => 
      _$FinancialStatsFromJson(json);
} 
