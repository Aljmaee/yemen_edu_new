 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          // Profile Section
          CustomCard(
            child: ListTile(
              leading: CircleAvatar(
                radius: 30.r,
                backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                child: Icon(Icons.person, color: AppTheme.primaryColor),
              ),
              title: const Text('مدير النظام'),
              subtitle: const Text('admin@yemenedu.com'),
              trailing: TextButton(
                onPressed: () {},
                child: const Text('تعديل'),
              ),
            ),
          ),
          
          SizedBox(height: 24.h),
          
          // General Settings
          Text(
            'الإعدادات العامة',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12.h),
          
          CustomCard(
            child: Column(
              children: [
                _SettingTile(
                  icon: Icons.notifications_outlined,
                  title: 'الإشعارات',
                  subtitle: 'تفعيل الإشعارات',
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {},
                  ),
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'الوضع الداكن',
                  subtitle: 'تغيير مظهر التطبيق',
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.language,
                  title: 'اللغة',
                  subtitle: 'العربية',
                  onTap: () {},
                ),
              ],
            ),
          ),
          
          SizedBox(height: 24.h),
          
          // Security
          Text(
            'الأمان',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12.h),
          
          CustomCard(
            child: Column(
              children: [
                _SettingTile(
                  icon: Icons.lock_outline,
                  title: 'تغيير كلمة المرور',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.fingerprint,
                  title: 'القفل البيومتري',
                  subtitle: 'تفعيل البصمة',
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {},
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 24.h),
          
          // About
          Text(
            'حول التطبيق',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12.h),
          
          CustomCard(
            child: Column(
              children: [
                _SettingTile(
                  icon: Icons.info_outline,
                  title: 'عن النظام',
                  subtitle: 'الإصدار 1.0.0',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.help_outline,
                  title: 'المساعدة والدعم',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.privacy_tip_outlined,
                  title: 'سياسة الخصوصية',
                  onTap: () {},
                ),
              ],
            ),
          ),
          
          SizedBox(height: 24.h),
          
          // Logout
          CustomCard(
            color: Colors.red.withOpacity(0.1),
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'تسجيل الخروج',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                _showLogoutDialog(context, ref);
              },
            ),
          ),
          
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(authProvider.notifier).logout();
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_left) : null),
      onTap: onTap,
    );
  }
}
