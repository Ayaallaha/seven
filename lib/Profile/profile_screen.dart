import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'profile_form_provider.dart';

class ProfileScreen extends StatelessWidget {
  final int userId;
  const ProfileScreen({super.key, required this.userId});

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileFormProvider(userId: userId)..fetchUserData(),
      child: Consumer<ProfileFormProvider>(
        builder: (context, form, _) => Scaffold(
          appBar: AppBar(title: const Text("الملف الشخصي")),
          body: form.isLoading
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: form.formKey,
                    child: ListView(
                      children: [
                        TextFormField(
                          controller: form.firstNameController,
                          decoration: _inputDecoration("الاسم الأول"),
                          validator: (value) =>
                              value!.isEmpty ? "الحقل مطلوب" : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: form.lastNameController,
                          decoration: _inputDecoration("الاسم الثاني"),
                          validator: (value) =>
                              value!.isEmpty ? "الحقل مطلوب" : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: form.emailController,
                          decoration: _inputDecoration("البريد الإلكتروني"),
                          validator: (value) =>
                              value!.isEmpty ? "الحقل مطلوب" : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: form.genderController,
                          decoration: _inputDecoration("النوع"),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: form.countryController,
                          decoration: _inputDecoration("الدولة"),
                        ),
                        const SizedBox(height: 24),
                        form.isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : Column(
                                children: [
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () =>
                                        form.updateUserData(context),
                                    child: const Text("حفظ التعديلات"),
                                  ),
                                  const SizedBox(height: 12),
                                  OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.red,
                                      side: const BorderSide(color: Colors.red),
                                      padding: const EdgeInsets.all(5),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (ctx) => AlertDialog(
                                          title: const Text("تأكيد الحذف"),
                                          content: const Text(
                                              "هل أنت متأكد من حذف الحساب؟"),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(ctx),
                                              child: const Text("إلغاء"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(ctx);
                                                form.deleteUser(context);
                                              },
                                              child: const Padding(
                                                padding: EdgeInsets.all(5),
                                                child: Text(
                                                  "حذف",
                                                  style: TextStyle(
                                                      color: Colors.red),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    child: const Text("حذف الحساب"),
                                  ),
                                ],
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
