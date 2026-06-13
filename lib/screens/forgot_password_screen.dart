import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../services/database_service.dart';
import '../services/mail_service.dart';
import '../utils/constants.dart';
import '../utils/validators.dart';
import 'login_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  static const String routeName = '/forgot-password';

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendPassword() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final email = _emailController.text.trim();

      final user = await DatabaseService.instance.getUserByEmail(email);

      if (!mounted) return;

      if (user == null) {
        _showSnackBar(
          message: 'Email không tồn tại trong hệ thống',
          isSuccess: false,
        );
        return;
      }

      await MailService.sendPasswordEmail(user);

      if (!mounted) return;

      _showSnackBar(
        message: 'Gửi mật khẩu thành công. Vui lòng kiểm tra email.',
        isSuccess: true,
      );

      _emailController.clear();
    } catch (e) {
      if (!mounted) return;

      _showSnackBar(
        message: 'Gửi email thất bại. Vui lòng kiểm tra mạng hoặc SMTP.',
        isSuccess: false,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSnackBar({required String message, required bool isSuccess}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: isSuccess ? Colors.green : Colors.redAccent,
        content: Row(
          children: [
            FaIcon(
              isSuccess
                  ? FontAwesomeIcons.circleCheck
                  : FontAwesomeIcons.circleExclamation,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Image.asset(
      AppConstants.logoPath,
      height: 100,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(
          Icons.school,
          size: 100,
          color: AppConstants.primaryColor,
        );
      },
    );
  }

  Widget _buildSecurityTips() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppConstants.primaryColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppConstants.primaryColor.withValues(alpha: 0.35),
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FaIcon(
            FontAwesomeIcons.shieldHalved,
            color: AppConstants.primaryColor,
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Bảo mật tài khoản: không chia sẻ mật khẩu cho người khác.',
              style: TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSendButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : _sendPassword,
        icon: _isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const FaIcon(FontAwesomeIcons.paperPlane, size: 18),
        label: Text(
          _isLoading ? 'Đang gửi...' : 'Gửi Mật Khẩu',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildLogo(),

                  const SizedBox(height: 16),

                  const Text(
                    'Quên Mật Khẩu',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Row(
                    children: [
                      FaIcon(
                        FontAwesomeIcons.circleInfo,
                        size: 18,
                        color: AppConstants.primaryColor,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Nhập email đã đăng ký để nhận lại mật khẩu',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Nhập email đã đăng ký',
                      prefixIcon: const Padding(
                        padding: EdgeInsets.all(14),
                        child: FaIcon(FontAwesomeIcons.envelope, size: 18),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  _buildSendButton(),

                  const SizedBox(height: 18),

                  _buildSecurityTips(),

                  const SizedBox(height: 18),

                  TextButton.icon(
                    onPressed: _isLoading
                        ? null
                        : () {
                            Navigator.pushReplacementNamed(
                              context,
                              LoginScreen.routeName,
                            );
                          },
                    icon: const FaIcon(FontAwesomeIcons.arrowLeft, size: 16),
                    label: const Text('Quay lại Đăng nhập'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
