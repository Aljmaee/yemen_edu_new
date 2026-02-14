 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../config/theme.dart';
import '../../widgets/custom_card.dart';

class StudentDetailScreen extends StatelessWidget {
  final String studentId;

  const StudentDetailScreen({
    super.key,
    required this.studentId,
  });

  @override
  Widget build(BuildContext context) {
    // Mock data
    final student = {
      'id': studentId,
      'name': 'محمد أحمد عبدالله',
      'code': 'STU2025001',
      'email': 'student@example.com',
      'phone': '777123456',
      'address': 'صنعاء - حدة',
      'birthDate': '2008-05-15',
      'gender': 'ذكر',
      'grade': 'الصف العاشر',
      'class': 'فصل 2',
      'school': 'مدرسة النور',
      'guardianName': 'أحمد عبدالله',
      'guardianPhone': '777999888',
      'enrollmentDate': '2020-09-01',
      'status': 'نشط',
    };

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 200.h,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppTheme.primaryColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100.w,
                      height: 100.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: Center(
                        child: Text(
                          student['name']!.toString().substring(0, 1),
                          style: TextStyle(
                            fontSize: 40.sp,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      student['name']!,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      student['code']!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Actions
                  Row(
                    children: [
                      _QuickAction(
                        icon: Icons.edit,
                        label: 'تعديل',
                        color: Colors.blue,
                        onTap: () {},
                      ),
                      SizedBox(width: 12.w),
                      _QuickAction(
                        icon: Icons.print,
                        label: 'طباعة',
                        color: Colors.green,
                        onTap: () {},
                      ),
                      SizedBox(width: 12.w),
                      _QuickAction(
                        icon: Icons.share,
                        label: 'مشاركة',
                        color: Colors.orange,
                        onTap: () {},
                      ),
                      SizedBox(width: 12.w),
                      _QuickAction(
                        icon: Icons.delete,
                        label: 'حذف',
                        color: Colors.red,
                        onTap: () {},
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 24.h),
                  
                  // Personal Info
                  _SectionTitle('المعلومات الشخصية'),
                  SizedBox(height: 12.h),
                  CustomCard(
                    child: Column(
                      children: [
                        _InfoRow('الاسم الكامل', student['name']!),
                        _Divider(),
                        _InfoRow('تاريخ الميلاد', student['birthDate']!),
                        _Divider(),
                        _InfoRow('الجنس', student['gender']!),
                        _Divider(),
                        _InfoRow('البريد الإلكتروني', student['email']!),
                        _Divider(),
                        _InfoRow('رقم الهاتف', student['phone']!),
                        _Divider(),
                        _InfoRow('العنوان', student['address']!),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24.h),
                  
                  // Academic Info
                  _SectionTitle('المعلومات الأكاديمية'),
                  SizedBox(height: 12.h),
                  CustomCard(
                    child: Column(
                      children: [
                        _InfoRow('المدرسة', student['school']!),
                        _Divider(),
                        _InfoRow('الصف', student['grade']!),
                        _Divider(),
                        _InfoRow('الفصل', student['class']!),
                        _Divider(),
                        _InfoRow('تاريخ التسجيل', student['enrollmentDate']!),
                        _Divider(),
                        _InfoRow('الحالة', student['status']!, isStatus: true),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24.h),
                  
                  // Guardian Info
                  _SectionTitle('معلومات ولي الأمر'),
                  SizedBox(height: 12.h),
                  CustomCard(
                    child: Column(
                      children: [
                        _InfoRow('الاسم', student['guardianName']!),
                        _Divider(),
                        _InfoRow('رقم الهاتف', student['guardianPhone']!),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24.h),
                  
                  // Tabs for Attendance, Grades, Finance
                  DefaultTabController(
                    length: 3,
                    child: Column(
                      children: [
                        TabBar(
                          labelColor: AppTheme.primaryColor,
                          unselectedLabelColor: AppTheme.textSecondary,
                          tabs: const [
                            Tab(text: 'الحضور'),
                            Tab(text: 'الدرجات'),
                            Tab(text: 'المالية'),
                          ],
                        ),
                        SizedBox(
                          height: 200.h,
                          child: const TabBarView(
                            children: [
                              _AttendanceTab(),
                              _GradesTab(),
                              _FinanceTab(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: [
              Icon(icon, color: color),
              SizedBox(height: 4.h),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: AppTheme.textPrimary,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isStatus;

  const _InfoRow(this.label, this.value, {this.isStatus = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppTheme.textSecondary,
            ),
          ),
          isStatus
              ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: value == 'نشط' ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white,
                    ),
                  ),
                )
              : Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(height: 1.h, color: Colors.grey[200]);
  }
}

class _AttendanceTab extends StatelessWidget {
  const _AttendanceTab();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('سجل الحضور'));
  }
}

class _GradesTab extends StatelessWidget {
  const _GradesTab();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('الدرجات'));
  }
}

class _FinanceTab extends StatelessWidget {
  const _FinanceTab();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('الحساب المالي'));
  }
}
