import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workiom/blocs/signup_bloc.dart';
import 'package:workiom/blocs/signup_event.dart';
import 'package:workiom/blocs/signup_state.dart';
import 'package:workiom/src/widgets/my_appBar.dart';
import 'package:workiom/src/widgets/my_button.dart';
import 'package:workiom/src/widgets/my_footer.dart';
import 'package:workiom/src/widgets/my_header.dart';
import 'package:workiom/src/widgets/password_strength_bar.dart';
import '../src/core/routes.dart';

class EmailPasswordScreen extends StatefulWidget {
  const EmailPasswordScreen({super.key});

  @override
  State<EmailPasswordScreen> createState() => _EmailPasswordScreenState();
}

class _EmailPasswordScreenState extends State<EmailPasswordScreen> {
  bool _obscure = true;

  void _dismissKeyboard() => FocusScope.of(context).unfocus();

  @override
  void initState() {
    super.initState();
    context.read<SignupBloc>().add(SignupLoadInitial());
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final minHeight = mq.size.height - mq.padding.top - kToolbarHeight;

    return Scaffold(
      appBar: MyAppbar(title: ""),
      body: GestureDetector(
        onTap: _dismissKeyboard,
        behavior: HitTestBehavior.opaque,
        child: BlocConsumer<SignupBloc, SignupState>(
          listener: (context, state) {
            if (state.step == SignupStep.company) {
              Navigator.pushNamed(context, Routes.company);
            }
            if (state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
            }
          },
          builder: (context, state) {
            final password = state.password;
            final emailOk = state.email.contains('@');

            final passwordGood = _passwordGood(password, state);

            return SingleChildScrollView(
              padding: EdgeInsets.only(bottom: mq.viewInsets.bottom),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 12),
                        const MyHeader(
                          title: 'Create your free account',
                          subtitle: "Let's start an amazing journey! 👋",
                        ),
                        const Spacer(),

                        Align(alignment: Alignment.centerLeft, child: Text('Your work email', style: Theme.of(context).textTheme.bodyMedium)),
                        const SizedBox(height: 6),
                        TextField(
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'your@company.com',
                            prefixIcon: Icon(Icons.email_outlined),
                            border: UnderlineInputBorder(),
                            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue, width: 2)),
                          ),
                          onChanged: (v) => context.read<SignupBloc>().add(SignupEmailChanged(v)),
                        ),

                        const SizedBox(height: 12),
                        Align(alignment: Alignment.centerLeft, child: Text('Your password', style: Theme.of(context).textTheme.bodyMedium)),
                        const SizedBox(height: 6),
                        TextField(
                          obscureText: _obscure,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _obscure = !_obscure)),
                            hintText: 'Enter password',
                            border: const UnderlineInputBorder(),
                            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue, width: 2)),
                          ),
                          onChanged: (v) => context.read<SignupBloc>().add(SignupPasswordChanged(v)),
                        ),
                        const SizedBox(height: 12),
                        PasswordStrengthBar(password: password, rules: state.complexity),
                        const SizedBox(height: 16),

                        MyButton(
                          title: 'Confirm password',
                          isActive: passwordGood && emailOk,
                          onPressed: () {
                            Navigator.pushNamed(context, Routes.company);
                          },
                        ),

                        const Spacer(),
                        MyFooter(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  bool _passwordGood(String pw, SignupState state) {
    final rules = state.complexity;
    final minLen = rules?.requiredLength ?? 8;
    if (pw.length < minLen) return false;
    if (rules?.requireUppercase ?? true) if (!RegExp(r'[A-Z]').hasMatch(pw)) return false;
    if (rules?.requireLowercase ?? true) if (!RegExp(r'[a-z]').hasMatch(pw)) return false;
    if (rules?.requireDigit ?? true) if (!RegExp(r'\d').hasMatch(pw)) return false;
    if (rules?.requireNonAlphanumeric ?? true) if (!RegExp(r'[^a-zA-Z0-9]').hasMatch(pw)) return false;
    return true;
  }
}

