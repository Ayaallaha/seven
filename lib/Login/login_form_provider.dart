// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test1/Profile/profile_screen.dart';
import 'package:test1/main.dart';

class LoginFormProvider extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool showPassword = false;
  bool isLoading = false;
  Map<String, String?> serverErrors = {};

  void togglePasswordVisibility() {
    showPassword = !showPassword;
    notifyListeners();
  }

  void clearServerErrors() {
    serverErrors = {};
    notifyListeners();
  }

  void setServerErrors(Map<String, String> errors) {
    serverErrors = errors;
    notifyListeners();
  }

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<void> submitForm(BuildContext context) async {
    clearServerErrors();
    if (!formKey.currentState!.validate()) return;

    setLoading(true);
    final url = Uri.parse('$baseApi/login');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': emailController.text.trim(),
          'password': passwordController.text.trim(),
        }),
      );

      final data = jsonDecode(response.body);

      if (data['errors'] != null) {
        setServerErrors(Map<String, String>.from(data['errors']));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تأكد من البيانات المدخلة'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? 'تم تسجيل الدخول بنجاح')),
        );

        // إعادة تهيئة الحقول
        formKey.currentState!.reset();
        emailController.clear();
        passwordController.clear();
        notifyListeners();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ProfileScreen(userId: data["user"]["id"]),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    } finally {
      setLoading(false);
    }
  }
}
