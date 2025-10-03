import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test1/Register/user_model.dart';
import 'package:test1/main.dart';

class ProfileFormProvider extends ChangeNotifier {
  final int userId;
  ProfileFormProvider({required this.userId});

  final formKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController countryController = TextEditingController();

  bool isLoading = false;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<void> fetchUserData() async {
    setLoading(true);
    final url = Uri.parse('$baseApi/user/$userId');
    try {
      final response = await http.get(url);
      final data = jsonDecode(response.body);

      if (data["user"] != null) {
        final user = User.fromJson(data["user"]);
        firstNameController.text = user.firstName ?? "";
        lastNameController.text = user.firstName ?? "";
        emailController.text = user.email ?? "";
        genderController.text = user.gender ?? "";
        countryController.text = user.country ?? "";
      }
    } catch (e) {
      debugPrint("Error fetching user: $e");
    } finally {
      setLoading(false);
    }
  }

  Future<void> updateUserData(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    setLoading(true);
    final url = Uri.parse('$baseApi/user/$userId');
    try {
      final response = await http.put(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(User(
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
          country: countryController.text.trim(),
          email: emailController.text.trim(),
          gender: genderController.text.trim(),
        ).toJson()),
      );
      final data = jsonDecode(response.body);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data["message"] ?? "تم تحديث البيانات")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("حدث خطأ: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setLoading(false);
    }
  }

  
  Future<void> deleteUser(BuildContext context) async {
  setLoading(true);
  final url = Uri.parse('http://192.168.1.109:8000/user/$userId');
  try {
    final response = await http.delete(url);
    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data["message"] ?? "تم حذف الحساب")),
      );
      Navigator.of(context).pop(); // يرجع للشاشة السابقة (مثلاً AccessScreen)
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(data["error"] ?? "فشل حذف الحساب"),
          backgroundColor: Colors.red,
        ),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("حدث خطأ: $e"),
        backgroundColor: Colors.red,
      ),
    );
  } finally {
    setLoading(false);
  }
}
}
