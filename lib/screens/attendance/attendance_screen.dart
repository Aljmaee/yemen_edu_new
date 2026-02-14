 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../config/theme.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_card.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  DateTime selectedDate = DateTime.now();
  String? selectedClass;
  List<Map<String, dynamic>> students = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الحضور'),
      ),
      body: Column(
        children: [
          // Filters
          Container(
            padding: EdgeInsets.all(16.w),
            color: Colors.white,
            child: Column(
              children: [
                // Date Picker
                GestureDetector(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2025),
                    );
                    if (date != null) {
                      setState(() => selectedDate = date);
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today),
                        SizedBox(width: 12.w),
                        Text(
                          DateFormat('EEEE، d MMMM yyyy', 'ar').format(selectedDate),
                          style: TextStyle(fontSize: 16.sp),
                        ),
                        const Spacer(),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),
                
                SizedBox(height: 12.h),
                
                // Class Selector
                DropdownButtonFormField<String>(
                  value: selectedClass,
                  hint: const Text('اختر الفصل'),
                  items: ['فصل 1', 'فصل 2', 'فصل 3', 'فصل 4']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedClass = value;
                      _loadStudents();
                    });
                  },
                ),
              ],
            ),
          ),
          
          // Stats
          if (students.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  _AttendanceStat(
                    label: 'الحاضرون',
                    count: students.where((s) => s['status'] == 'present').length,
                    color: Colors.green,
                  ),
                  SizedBox(width: 12.w),
                  _AttendanceStat(
                    label: 'الغائبون',
                    count: students.where((s) => s['status'] == 'absent').length,
                    color: Colors.red,
                  ),
                  SizedBox(width: 12.w),
                  _AttendanceStat(
                    label: 'المتأخرون',
                    count: students.where((s) => s['status'] == 'late').length,
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
          
          // Students List
          Expanded(
            child: students.isEmpty
                ? const Center(child: Text('اختر الفصل لعرض الطلاب'))
                : ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      final student = students[index];
                      return _AttendanceCard(
                        student: student,
                        onStatusChanged: (status) {
                          setState(() {
                            student['status'] = status;
                          });
                        },
                      );
                    },
                  ),
          ),
          
          // Save Button
          if (students.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(16.w),
              child: CustomButton(
                text: 'حفظ الحضور',
                onPressed: _saveAttendance,
              ),
            ),
        ],
      ),
    );
  }

  void _loadStudents() {
    // Mock data
    setState(() {
      students = List.generate(
        25,
        (index) => {
          'id': '$index',
          'name': 'طالب ${index + 1}',
          'status': 'present', // present, absent, late, excused
        },
      );
    });
  }

  void _saveAttendance() {
    // TODO: Save to API
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ الحضور بنجاح')),
    );
  }
}

class _AttendanceStat extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _AttendanceStat({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                color: color.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttendanceCard extends StatelessWidget {
  final Map<String, dynamic> student;
  final Function(String) onStatusChanged;

  const _AttendanceCard({
    required this.student,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
            child: Text(
              student['name'].toString().substring(0, 1),
              style: TextStyle(color: AppTheme.primaryColor),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              student['name'],
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
            ),
          ),
          _StatusButton(
            icon: Icons.check_circle,
            color: Colors.green,
            isActive: student['status'] == 'present',
            onTap: () => onStatusChanged('present'),
          ),
          SizedBox(width: 8.w),
          _StatusButton(
            icon: Icons.cancel,
            color: Colors.red,
            isActive: student['status'] == 'absent',
            onTap: () => onStatusChanged('absent'),
          ),
          SizedBox(width: 8.w),
          _StatusButton(
            icon: Icons.watch_later,
            color: Colors.orange,
            isActive: student['status'] == 'late',
            onTap: () => onStatusChanged('late'),
          ),
        ],
      ),
    );
  }
}

class _StatusButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;

  const _StatusButton({
    required this.icon,
    required this.color,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: isActive ? color : Colors.grey[200],
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.white : Colors.grey,
          size: 20.sp,
        ),
      ),
    );
  }
}
