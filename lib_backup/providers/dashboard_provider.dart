 import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../config/constants.dart';

final dashboardStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final api = ApiService();
  final response = await api.get(ApiEndpoints.dashboardStats);
  return response.data;
});

final recentActivitiesProvider = FutureProvider<List<dynamic>>((ref) async {
  final api = ApiService();
  final response = await api.get(ApiEndpoints.recentActivities);
  return response.data;
});
