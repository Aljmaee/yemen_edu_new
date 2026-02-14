 class AppConstants {
  AppConstants._();
  
  // API Configuration
  static const String baseUrl = 'https://api.yemenedu.com/v1';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String settingsKey = 'app_settings';
  
  // Pagination
  static const int defaultPageSize = 20;
  
  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';
  static const String displayDateFormat = 'dd/MM/yyyy';
  
  // App Info
  static const String appName = 'YEMEN EDU NEW';
  static const String appVersion = '1.0.0';
  
  // User Roles
  static const String roleAdmin = 'admin';
  static const String rolePrincipal = 'principal';
  static const String roleTeacher = 'teacher';
  static const String roleAccountant = 'accountant';
  static const String roleParent = 'parent';
}

class ApiEndpoints {
  ApiEndpoints._();
  
  // Auth
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String profile = '/auth/profile';
  
  // Students
  static const String students = '/students';
  static const String studentDetail = '/students/{id}';
  static const String studentAttendance = '/students/{id}/attendance';
  static const String studentGrades = '/students/{id}/grades';
  static const String studentFinance = '/students/{id}/finance';
  
  // Teachers
  static const String teachers = '/teachers';
  static const String teacherDetail = '/teachers/{id}';
  
  // Attendance
  static const String attendance = '/attendance';
  static const String attendanceReport = '/attendance/report';
  
  // Exams
  static const String exams = '/exams';
  static const String examResults = '/exams/{id}/results';
  static const String grades = '/grades';
  
  // Finance
  static const String fees = '/fees';
  static const String payments = '/payments';
  static const String financialReport = '/finance/report';
  
  // Dashboard
  static const String dashboardStats = '/dashboard/stats';
  static const String recentActivities = '/dashboard/activities';
}
