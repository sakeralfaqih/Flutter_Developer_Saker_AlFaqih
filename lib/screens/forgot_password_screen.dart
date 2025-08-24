import 'package:flutter/material.dart';

import '../widgets/background_container.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/style.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        backgroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        title: Text('ForgotPassword', style: titleStyle()),
        centerTitle: true,
      ),
      body: BackgroundContainer(
        child: Container(
          margin: EdgeInsets.all(24),
          padding: EdgeInsets.all(24),
          decoration: cardStyle(context),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Reset Password", style: titleStyle()),
                SizedBox(height: 30),
                Text(
                  "Enter your email to receive password reset link",
                  style: TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),

                // Email
                CustomTextField(
                  controller: emailController,
                  hint: "Email",
                  icon: Icons.email,
                  textInputType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email is required";
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),

                // زر إرسال الطلب
                CustomButton("Send Request", () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text("Reset link sent to your email ✅")),
                    );
                  }
                }),
                SizedBox(height: 20),

                // Back
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text("Back to Login",
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
