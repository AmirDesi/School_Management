import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/phase6_provider.dart';
import '../../providers/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final p6 = context.watch<Phase6Provider>();
    final auth = context.watch<AuthProvider>();
    final theme = context.watch<ThemeProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.student;
    final isAdmin = role == UserRoleType.principal || role == UserRoleType.execVice;
    final actorName = auth.currentUser?.fullName ?? 'کاربر';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Prominent Theme & Appearance Card (For ALL roles)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.25 : 0.05),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      theme.isDarkMode ? Iconsax.moon : Iconsax.sun_1,
                      color: primaryColor,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تنظیمات ظاهر و پوسته برنامه',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          'تغییر بین حالت روز (روشن) و حالت شب (تیره)',
                          style: TextStyle(fontSize: 12, color: AppColors.lightTextSecondary),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: theme.isDarkMode,
                    onChanged: (_) => theme.toggleTheme(),
                    activeColor: primaryColor,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => theme.setThemeMode(ThemeMode.light),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: !theme.isDarkMode
                              ? primaryColor.withOpacity(0.12)
                              : (isDark ? AppColors.darkBg : const Color(0xFFF8FAFC)),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: !theme.isDarkMode ? primaryColor : Colors.transparent,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.sun_1, size: 18, color: !theme.isDarkMode ? primaryColor : AppColors.lightTextMuted),
                            const SizedBox(width: 6),
                            Text(
                              'حالت روز',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: !theme.isDarkMode ? primaryColor : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => theme.setThemeMode(ThemeMode.dark),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: theme.isDarkMode
                              ? primaryColor.withOpacity(0.18)
                              : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: theme.isDarkMode ? primaryColor : Colors.transparent,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.moon, size: 18, color: theme.isDarkMode ? primaryColor : AppColors.lightTextMuted),
                            const SizedBox(width: 6),
                            Text(
                              'حالت شب',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: theme.isDarkMode ? primaryColor : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        if (!isAdmin) ...[
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('حساب کاربری و نشست', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Iconsax.user_tick),
                  title: Text(actorName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  subtitle: Text('نقش: ${role.title}', style: const TextStyle(fontSize: 12)),
                ),
                const Divider(),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: const BorderSide(color: AppColors.danger),
                    ),
                    onPressed: auth.logout,
                    icon: const Icon(Iconsax.logout, size: 18),
                    label: const Text('خروج از حساب کاربری'),
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          // Admin Tabs
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 14,
              runSpacing: 14,
              children: [
                const Text(
                  'تنظیمات کلان مدرسه و امنیت',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _tabChip('سال تحصیلی و کلاس‌ها', 0, Iconsax.tree),
                    _tabChip('نقش‌ها، امنیت و پشتیبان', 1, Iconsax.shield_tick),
                    _tabChip('قالب‌ها و سیاست اعلان', 2, Iconsax.notification),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          if (_selectedTab == 0)
            _buildStructureTab(context, p6, actorName, isDark)
          else if (_selectedTab == 1)
            _buildSecurityAndRolesTab(context, p6, actorName, isDark)
          else
            _buildNotificationsTab(p6, isDark),
        ],
      ],
    );
  }

  Widget _tabChip(String label, int idx, IconData icon) {
    final selected = _selectedTab == idx;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => setState(() => _selectedTab = idx),
      avatar: Icon(icon, size: 16, color: selected ? Colors.white : AppColors.primary),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: selected ? Colors.white : null,
        ),
      ),
      selectedColor: AppColors.primary,
    );
  }

  Widget _buildStructureTab(
    BuildContext context,
    Phase6Provider p6,
    String actorName,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Academic Years
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('سال‌های تحصیلی سامانه', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...p6.academicYears.map((ay) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: ay.isActive ? AppColors.success : Colors.transparent),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('سال تحصیلی ${ay.title}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                          Text('بازه: ${ay.startDate} تا ${ay.endDate}',
                              style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
                        ],
                      ),
                      ay.isActive
                          ? const Chip(
                              label: Text('سال جاری فعال', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.success)),
                              backgroundColor: Color(0x1F10B981),
                              side: BorderSide.none,
                            )
                          : OutlinedButton(
                              onPressed: () => p6.setActiveAcademicYear(ay.id, actorName),
                              child: const Text('فعال‌سازی', style: TextStyle(fontSize: 11.5)),
                            ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Classes Config
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('ساختار پایه‌ها و کلاس‌های فعال', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    onPressed: () => _showAddClassDialog(context, p6),
                    icon: const Icon(Icons.add_rounded, size: 17),
                    label: const Text('افزودن کلاس جدید', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ...p6.classConfigs.map((c) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${c.className} • پایه ${c.grade} (${c.field})',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                          Text('سرپرست/مشاور کلاس: ${c.advisorName}',
                              style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
                        ],
                      ),
                      Chip(
                        label: Text('ظرفیت: ${c.enrolledCount} / ${c.capacity} نفر', style: const TextStyle(fontSize: 11)),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSecurityAndRolesTab(
    BuildContext context,
    Phase6Provider p6,
    String actorName,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Security Policies & Encrypted Backup
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('سیاست‌های امنیتی، نشست‌ها و پشتیبان‌گیری',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              SwitchListTile(
                value: p6.mfaForManagers,
                onChanged: (v) => p6.toggleSecuritySettings(mfa: v),
                title: const Text('احراز هویت چندمرحله‌ای (MFA) برای مدیران و معاونین', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                subtitle: const Text('الزام تأیید پیامکی هنگام ورود از دستگاه جدید', style: TextStyle(fontSize: 11.5)),
              ),
              SwitchListTile(
                value: p6.restrictTechAccess,
                onChanged: (v) => p6.toggleSecuritySettings(restrictTech: v),
                title: const Text('محدودیت پیش‌فرض دسترسی مسئول فناوری به محتوای محرمانه', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                subtitle: const Text('مشاهده پرونده‌های مشاوره و انضباطی تنها با مجوز صریح و ثبت رویداد دسترسی', style: TextStyle(fontSize: 11.5)),
              ),
              const Divider(),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('پشتیبان‌گیری رمزنگاری‌شده و آزمون بازیابی:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      const SizedBox(height: 3),
                      Text(p6.lastBackupTime, style: const TextStyle(fontSize: 11.5, color: AppColors.success)),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      p6.triggerEncryptedBackup(actorName);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('نسخه پشتیبان رمزنگاری‌شده تهیه و بازیابی آزمایشی تأیید شد')),
                      );
                    },
                    icon: const Icon(Icons.backup_rounded, size: 17),
                    label: const Text('تهیه پشتیبان فوری', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // RBAC Overview Matrix
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('نقش‌ها و ماتریس اصل حداقل دسترسی (RBAC)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...UserRoleType.values.map((r) {
                final color = AppColors.getRoleColor(r.code);
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text(r.description, style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationsTab(Phase6Provider p6, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ماتریس سیاست‌های اعلان و کانال‌های ارسال',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          ...p6.notificationPolicies.map((np) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 8,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${np.eventName} (اولویت: ${np.priority})',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('گیرندگان: ${np.recipients}',
                          style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FilterChip(
                        label: const Text('درون‌برنامه‌ای', style: TextStyle(fontSize: 11)),
                        selected: np.inAppEnabled,
                        onSelected: (v) => p6.toggleNotificationPolicy(np.id, inApp: v),
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: const Text('پیامک (SMS)', style: TextStyle(fontSize: 11)),
                        selected: np.smsEnabled,
                        onSelected: (v) => p6.toggleNotificationPolicy(np.id, sms: v),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  void _showAddClassDialog(BuildContext context, Phase6Provider p6) {
    final nameCtrl = TextEditingController(text: 'کلاس ۲۰۲');
    final advisorCtrl = TextEditingController();
    String grade = 'یازدهم';
    String field = 'علوم تجربی';

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تعریف کلاس جدید', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'نام یا شماره کلاس')),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: grade,
                decoration: const InputDecoration(labelText: 'پایه'),
                items: ['دهم', 'یازدهم', 'دوازدهم']
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => grade = v ?? grade,
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: field,
                decoration: const InputDecoration(labelText: 'رشته'),
                items: ['علوم تجربی', 'ریاضی و فیزیک', 'علوم انسانی']
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (v) => field = v ?? field,
              ),
              const SizedBox(height: 8),
              TextField(controller: advisorCtrl, decoration: const InputDecoration(labelText: 'نام دبیر سرپرست کلاس')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (nameCtrl.text.trim().isEmpty) return;
                p6.addClassConfig(
                  grade: grade,
                  field: field,
                  className: nameCtrl.text.trim(),
                  capacity: 28,
                  advisorName: advisorCtrl.text.trim().isEmpty ? 'معاون آموزشی' : advisorCtrl.text.trim(),
                );
                Navigator.pop(ctx);
              },
              child: const Text('ذخیره کلاس'),
            ),
          ],
        ),
      ),
    );
  }
}
