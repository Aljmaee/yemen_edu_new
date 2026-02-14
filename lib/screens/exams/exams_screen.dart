 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../config/theme.dart';
import '../../widgets/custom_card.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الاختبارات والنتائج'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'الاختبارات'),
              Tab(text: 'النتائج'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {},
            ),
          ],
        ),
        body: TabBarView(
          children: [
            _ExamsList(),
            _ResultsList(),
          ],
        ),
      ),
    );
  }
}

class _ExamsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: 5,
      itemBuilder: (context, index) {
        return CustomCard(
          margin: EdgeInsets.only(bottom: 12.h),
          child: ListTile(
            leading: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(Icons.assignment, color: AppTheme.primaryColor),
            ),
            title: Text('اختبار ${index + 1} - الرياضيات'),
            subtitle: Text('الصف العاشر • 15 فبراير 2025'),
            trailing: Chip(
              label: const Text('نشط'),
              backgroundColor: Colors.green.withOpacity(0.1),
              labelStyle: const TextStyle(color: Colors.green),
            ),
          ),
        );
      },
    );
  }
}

class _ResultsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('قائمة النتائج'));
  }
}
