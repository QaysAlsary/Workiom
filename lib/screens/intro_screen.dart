import 'package:flutter/material.dart';
import 'package:workiom/src/widgets/my_appBar.dart';
import 'package:workiom/src/widgets/my_button.dart';
import 'package:workiom/src/widgets/my_footer.dart';

import 'package:workiom/src/widgets/my_header.dart';
import '../src/core/routes.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:MyAppbar(title: "Sign in",),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            MyHeader(
              title: 'Create your free account',
              subtitle: "Let's start an amazing journey! 👋",
            ),
            const Spacer(),
            MyButton(
              title: 'Continue with Google',
              isGoogle: true,
              leading: Image.asset(
                'assets/images/google.png',
                height: 18,
                width: 18,
                errorBuilder: (_, __, ___) => const SizedBox(),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google sign in not implemented.')));
              },
            ),
            const SizedBox(height: 30),
            Row(children: const [
              Expanded(child: Divider(height: 1)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text('Or'),
              ),
              Expanded(child: Divider(height: 1)),
            ]),
            const SizedBox(height: 30),
            MyButton(
              title: 'Continue with email',
              isActive: true,
              onPressed: () {
                Navigator.pushNamed(context, Routes.emailPassword);
              },
            ),
            const SizedBox(height: 16),
            Text("By signing up, you agree Terms Of Service And Privacy Policy",textAlign: TextAlign.center,),
            const Spacer(),
            MyFooter(),


          ],
        ),
      ),
    );
  }
}


