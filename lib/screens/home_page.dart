import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onswitchActiveScreen});

  final void Function(String screen) onswitchActiveScreen;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 130,
            backgroundColor: Colors.grey[300],
            child: ClipOval(
              child: SizedBox(
                width: 260,
                height: 260,
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: Image.asset(
                    "images/p1.jpeg",
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // زر تسجيل الدخول
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: ElevatedButton(
              onPressed: () {
                onswitchActiveScreen('login');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                "تسجيل الدخول",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(height: 15),

          // زر إنشاء حساب
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: OutlinedButton(
              onPressed: () {
                onswitchActiveScreen('register'); // 🆕 يفتح صفحة إنشاء الحساب
              },
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 55),
                side: BorderSide(
                    color: Theme.of(context).colorScheme.primary, width: 1.5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                "إنشاء حساب",
                style: TextStyle(
                    fontSize: 18, color: Theme.of(context).colorScheme.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
