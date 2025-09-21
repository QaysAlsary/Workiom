import 'package:flutter/material.dart';

class MyFooter extends StatelessWidget {
  const MyFooter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Stay organized with '),
            Image.asset('assets/images/workiom.png', height: 18, errorBuilder: (_, __, ___) => const SizedBox()),
            const Text(' workiom',style: TextStyle(fontWeight:FontWeight.bold ),),
          ],
        ),
        const SizedBox(height: 18),
      ],
    );
  }
}