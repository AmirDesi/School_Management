import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();
  final _newPassController = TextEditingController();

  int _step = 1; // 1: Enter Phone, 2: Enter Code, 3: Success
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    _newPassController.dispose();
    super.dispose();
  }

  void _nextStep() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    setState(() {
      _isLoading = false;
      _step++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('بازیابی رمز عبور'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Step Indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildStepNode(1, 'شماره تماس'),
                        _buildStepLine(1),
                        _buildStepNode(2, 'کد تأیید'),
                        _buildStepLine(2),
                        _buildStepNode(3, 'اتمام'),
                      ],
                    ),
                    const SizedBox(height: 28),

                    if (_step == 1) ...[
                      const Text(
                        'شماره تلفن همراه متصل به پرونده خود را وارد کنید:',
                        style: TextStyle(fontSize: 13),
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _phoneController,
                        label: 'شماره تلفن همراه',
                        hint: '۰۹۱۲XXXXXXX',
                        prefixIcon: Icons.phone_android_rounded,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _nextStep,
                        child: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text('ارسال کد یکبارمصرف'),
                      ),
                    ] else if (_step == 2) ...[
                      const Text(
                        'کد ۶ رقمی ارسال‌شده به شماره همراه خود را وارد کنید:',
                        style: TextStyle(fontSize: 13),
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _codeController,
                        label: 'کد تأیید پیامکی',
                        hint: '۱۲۳۴۵۶',
                        prefixIcon: Icons.sms_outlined,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _newPassController,
                        label: 'رمز عبور جدید',
                        hint: 'حداقل ۸ کاراکتر',
                        prefixIcon: Icons.lock_reset_rounded,
                        isPassword: true,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _nextStep,
                        child: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text('تأیید و ذخیره رمز جدید'),
                      ),
                    ] else ...[
                      const Center(
                        child: Icon(
                          Icons.check_circle_rounded,
                          size: 64,
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          'رمز عبور با موفقیت به‌روزرسانی شد',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Center(
                        child: Text(
                          'اکنون می‌توانید با رمز جدید وارد حساب کاربری شوید.',
                          style: TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('بازگشت به صفحه ورود'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepNode(int index, String title) {
    final isActive = _step >= index;
    return Column(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: isActive ? AppColors.primary : AppColors.lightBorder,
          child: Text(
            '$index',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isActive ? Colors.white : AppColors.lightTextSecondary,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? AppColors.primary : AppColors.lightTextMuted,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(int index) {
    final isActive = _step > index;
    return Container(
      width: 36,
      height: 2,
      margin: const EdgeInsets.only(bottom: 16, left: 4, right: 4),
      color: isActive ? AppColors.primary : AppColors.lightBorder,
    );
  }
}
