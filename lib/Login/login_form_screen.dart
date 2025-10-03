import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'login_form_provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  InputDecoration _inputDecoration({
    required String label,
    String? errorText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      errorText: errorText,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginFormProvider(),
      child: Consumer<LoginFormProvider>(
        builder: (context, form, _) => Scaffold(
          appBar: AppBar(title: const Text("تسجيل الدخول")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: form.formKey,
              child: ListView(
                children: [
                  // البريد الإلكتروني
                  TextFormField(
                    controller: form.emailController,
                    decoration: _inputDecoration(
                      label: 'البريد الإلكتروني',
                      errorText: form.serverErrors['email'],
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'الحقل مطلوب';
                      }
                      if (!value.contains('@')) {
                        return 'البريد غير صالح';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // كلمة المرور
                  TextFormField(
                    controller: form.passwordController,
                    obscureText: !form.showPassword,
                    decoration: _inputDecoration(
                      label: 'كلمة المرور',
                      errorText: form.serverErrors['password'],
                      suffixIcon: IconButton(
                        icon: Icon(form.showPassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: form.togglePasswordVisibility,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'الحقل مطلوب';
                      }
                      if (value.trim().length < 5) {
                        return 'يجب أن تكون 5 أحرف على الأقل';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // زر تسجيل الدخول أو Loading
                  form.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => form.submitForm(context),
                          child: const Text("دخول"),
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
