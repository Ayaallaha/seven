import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'register_form_provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
      create: (_) => RegisterFormProvider(),
      child: Consumer<RegisterFormProvider>(
        builder: (context, form, _) => Scaffold(
          appBar: AppBar(title: const Text("إنشاء حساب")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: form.formKey,
              child: ListView(
                children: [
                  // الاسم الأول
                  TextFormField(
                    controller: form.firstNameController,
                    decoration: _inputDecoration(
                      label: 'الاسم الأول',
                      errorText: form.serverErrors['first_name'],
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? 'الحقل مطلوب'
                            : null,
                  ),
                  const SizedBox(height: 16),

                  // الاسم الثاني
                  TextFormField(
                    controller: form.lastNameController,
                    decoration: _inputDecoration(
                      label: 'الاسم الثاني',
                      errorText: form.serverErrors['last_name'],
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'الحقل مطلوب';
                      }
                      if (value.trim().length < 2) {
                        return 'يجب أن يكون على الأقل حرفين';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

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

                  // كلمة السر
                  TextFormField(
                    controller: form.passwordController,
                    obscureText: !form.showPassword,
                    decoration: _inputDecoration(
                      label: 'كلمة السر',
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
                  const SizedBox(height: 16),

                  // تأكيد كلمة السر
                  TextFormField(
                    controller: form.confirmPasswordController,
                    obscureText: !form.showConfirmPassword,
                    decoration: _inputDecoration(
                      label: 'تأكيد كلمة السر',
                      errorText: form.serverErrors['confirm_password'],
                      suffixIcon: IconButton(
                        icon: Icon(form.showConfirmPassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: form.toggleConfirmPasswordVisibility,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'الحقل مطلوب';
                      }
                      if (value != form.passwordController.text) {
                        return 'كلمة السر وتأكيدها غير متطابقين';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // اختيار النوع
                  DropdownButtonFormField<String>(
                    value: form.gender,
                    decoration: _inputDecoration(label: "اختر النوع"),
                    items: ['ذكر', 'أنثى']
                        .map((g) =>
                            DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: form.setGender,
                  ),
                  const SizedBox(height: 16),

                  // اختيار الدولة
                  DropdownButtonFormField<String>(
                    value: form.country,
                    decoration: _inputDecoration(label: "اختر الدولة"),
                    items: ['سوريا', 'لبنان', 'مصر', 'الأردن']
                        .map((c) =>
                            DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: form.setCountry,
                  ),
                  const SizedBox(height: 24),

                  // زر التسجيل أو Loading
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
                          child: const Text("تسجيل"),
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
