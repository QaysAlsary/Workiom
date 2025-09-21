import 'package:flutter/material.dart';
import 'package:workiom/src/widgets/my_footer.dart';
class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Spacer(),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: style,
                  children: [
                    const TextSpan(text: 'Thank you for choosing '),
                    TextSpan(text: 'Workiom ', style: const TextStyle(fontWeight: FontWeight.bold)),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4.0),
                        child: Image.asset('assets/images/workiom.png', height: 28, errorBuilder: (_, __, ___) => const SizedBox()),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              MyFooter(),
            ]),
          ),
        ),
      ),
    );
  }
}
