import 'package:flutter/material.dart';

import 'store.dart';

void main() {
  runApp(MyStore());
}

class MyStore extends StatelessWidget {
  const MyStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Colors.black,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ).copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white, // اللون الأساسي (مشتق منه الباقي)
          brightness: Brightness.light,),
        
          
      ),
      home: Store(),
    );
  }
}
