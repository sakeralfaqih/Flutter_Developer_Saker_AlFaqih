import 'package:flutter/material.dart';

class BackgroundContainer extends StatelessWidget {
  final Widget child;
  BackgroundContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
       
        Image.asset("images/p1.jpeg", fit: BoxFit.cover,),
        Container(color:Theme.of(context).colorScheme.onPrimaryContainer.withValues(alpha: 0.1)),
        Center(child: child),
      ],
    );
  }
}
