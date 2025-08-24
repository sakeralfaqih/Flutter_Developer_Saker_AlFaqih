import 'package:flutter/material.dart';

import 'screens/home_page.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';

class Store extends StatefulWidget {
  const Store({super.key});

  @override
  State<Store> createState() => _StoreState();
}

class _StoreState extends State<Store> {
  switchActiveScreen(String screen) {
    if (screen == 'login') {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginScreen()));
    } else if (screen == 'register') {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => RegisterScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        title: Text('Store',
            style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
                fontSize: 26,
                fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      backgroundColor: Theme.of(context).colorScheme.onSurface,
      body: HomePage(
        onswitchActiveScreen: switchActiveScreen,
      ),
    );
  }
}
