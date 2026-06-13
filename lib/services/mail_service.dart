import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

import '../models/user.dart';
import '../utils/constants.dart';

class MailService {
  static Future<void> _sendEmail({
    required String toEmail,
    required String subject,
    required String body,
  }) async {

    final smtpServer = gmail(
      AppConstants.smtpEmail,
      AppConstants.smtpAppPassword,
    );

    final message = Message()
      ..from = Address(AppConstants.smtpEmail, 'UTC2')
      ..recipients.add(toEmail)
      ..subject = subject
      ..text = body;

    await send(message, smtpServer);
  }

  static Future<void> sendWelcomeEmail(UserModel user) async {
    await _sendEmail(
      toEmail: user.email,
      subject: 'Chào mừng đến với UTC2',
      body: 'Chào mừng ${user.fullName} đã đăng ký tài khoản tại UTC2!',
    );
  }

  static Future<void> sendPasswordEmail(UserModel user) async {
    await _sendEmail(
      toEmail: user.email,
      subject: 'Thông tin tài khoản UTC2',
      body:
          '''
Thông tin tài khoản của bạn:

Email: ${user.email}
Mật khẩu: ${user.password}

Vui lòng bảo mật thông tin tài khoản của bạn.
''',
    );
  }
}
