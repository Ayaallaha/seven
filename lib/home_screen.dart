import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _optionButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label, style: const TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مرحبا'),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'اختر عملية',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _optionButton(
              context: context,
              label: 'إنشاء حساب',
              icon: Icons.person_add,
              onTap: () {
                // طريقة 1: استخدام المسار المسمي
                Navigator.pushNamed(context, '/register');

                // أو طريقة 2: مباشرة بواسطة الـ Widget
                // Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
              },
            ),
            const SizedBox(height: 12),
            _optionButton(
              context: context,
              label: 'تسجيل دخول',
              icon: Icons.login,
              onTap: () {
                Navigator.pushNamed(context, '/login');
                // أو Navigator.push(... => const LoginScreen())
              },
            ),
            const SizedBox(height: 24),
          
          ],
        ),
      ),
    );
  }
}
