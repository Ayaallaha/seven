// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:test1/Profile/profile_screen.dart';
import 'package:test1/main.dart';
import 'user_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RegisterFormProvider extends ChangeNotifier {
  // Controllers
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Dropdowns
  String? gender;
  String? country;

  bool showPassword = false;
  bool showConfirmPassword = false;
  void togglePasswordVisibility() {
    showPassword = !showPassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    showConfirmPassword = !showConfirmPassword;
    notifyListeners();
  }

  // FormKey
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Errors from api
  Map<String, String?> serverErrors = {};
  bool isLoading = false;

  void setGender(String? value) {
    gender = value;
    notifyListeners();
  }

  void setCountry(String? value) {
    country = value;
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

  User getUser() {
    return User(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
      confirmPassword: confirmPasswordController.text.trim(),
      gender: gender,
      country: country,
    );
  }

  // -----------------------
  // Submit Form Logic
  // -----------------------
  Future<void> submitForm(BuildContext context) async {
    clearServerErrors();
    if (!formKey.currentState!.validate()) return;

    setLoading(true);
    final user = getUser();
    final url = Uri.parse('$baseApi/register');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );

      final data = jsonDecode(response.body);

      if (data['errors'] != null) {
        setServerErrors(Map<String, String>.from(data['errors']));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تأكد من جميع الحقول'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? 'تم التسجيل بنجاح')),
        );

        // مسح الفورم بعد التسجيل الناجح
        formKey.currentState!.reset();
        firstNameController.clear();
        lastNameController.clear();
        emailController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        gender = null;
        country = null;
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
