import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workiom/blocs/signup_bloc.dart';
import 'package:workiom/blocs/signup_event.dart';
import 'package:workiom/blocs/signup_state.dart';
import 'package:workiom/src/widgets/my_appBar.dart';
import 'package:workiom/src/widgets/my_button.dart';
import 'package:workiom/src/widgets/my_footer.dart';
import 'package:workiom/src/widgets/my_header.dart';
import '../src/core/routes.dart';

class CompanyScreen extends StatefulWidget {
  const CompanyScreen({super.key});

  @override
  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  void _dismissKeyboard() => FocusScope.of(context).unfocus();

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
          listenWhen: (prev, cur) => prev.step != cur.step || prev.error != cur.error || prev.loading != cur.loading,
          listener: (context, state) {
            if (state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
            }
            if (state.step == SignupStep.success) {
              Navigator.pushNamedAndRemoveUntil(context, Routes.success, (r) => false);
            }
          },
          builder: (context, state) {
            final loading = state.loading;
            final available = state.tenantAvailable;
            final entered = state.tenancy;
            final isValidName = RegExp(r'^[a-zA-Z][a-zA-Z0-9\-]{1,}$').hasMatch(entered);
            final allFilled = entered.isNotEmpty && state.firstName.trim().isNotEmpty && state.lastName.trim().isNotEmpty;

            return SingleChildScrollView(
              padding: EdgeInsets.only(bottom: mq.viewInsets.bottom),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Form(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 12),
                          const MyHeader(title: 'Enter your company name', subtitle: "Let's start an amazing journey! 👋"),
                          const SizedBox(height: 20),

                          Align(alignment: Alignment.centerLeft, child: Text('Your company or team name', style: Theme.of(context).textTheme.bodyMedium)),
                          const SizedBox(height: 8),
                          TextField(
                            decoration: const InputDecoration(
                              hintText: 'Workspace name',
                              suffixText: '.workiom.com',
                              prefixIcon: Icon(Icons.group),
                              border: UnderlineInputBorder(),
                              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue, width: 2)),
                            ),
                            onChanged: (v) => context.read<SignupBloc>().add(SignupTenancyChanged(v.trim())),
                          ),
                          const SizedBox(height: 12),
                          Row(children: [
                            if (state.loading) const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                            if (!state.loading && available && entered.isNotEmpty) const Icon(Icons.check_circle, color: Colors.green),
                            if (!state.loading && !available && entered.isNotEmpty) const Icon(Icons.error_outline, color: Colors.orange),
                            const SizedBox(width: 8),
                            Expanded(child: Builder(builder: (_) {
                              if (entered.isEmpty) return const Text('Choose a workspace name');
                              if (state.loading) return const Text('Checking availability...');
                              if (available) return const Text('Workspace is available', style: TextStyle(color: Colors.green));
                              return const Text('Workspace already taken', style: TextStyle(color: Colors.orange));
                            })),
                          ]),
                          const SizedBox(height: 24),

                          Align(alignment: Alignment.centerLeft, child: Text('Your first name', style: Theme.of(context).textTheme.bodyMedium)),
                          const SizedBox(height: 8),
                          TextField(
                            decoration: const InputDecoration(
                              hintText: 'Enter your First name',
                              prefixIcon: Icon(Icons.person_outline),
                              border: UnderlineInputBorder(),
                              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue, width: 2)),
                            ),
                            onChanged: (v) => context.read<SignupBloc>().add(SignupFirstNameChanged(v)),
                          ),
                          const SizedBox(height: 12),

                          Align(alignment: Alignment.centerLeft, child: Text('Your last name', style: Theme.of(context).textTheme.bodyMedium)),
                          const SizedBox(height: 8),
                          TextField(
                            decoration: const InputDecoration(
                              hintText: 'Enter your Last name',
                              prefixIcon: Icon(Icons.person_outline),
                              border: UnderlineInputBorder(),
                              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue, width: 2)),
                            ),
                            onChanged: (v) => context.read<SignupBloc>().add(SignupLastNameChanged(v)),
                          ),
                          const SizedBox(height: 24),

                          if (state.editions.isNotEmpty)
                            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              const Text('Choose an edition (optional)'),
                              const SizedBox(height: 8),
                              DropdownButtonFormField<int>(
                                value: state.selectedEditionId,
                                items: state.editions.map((e) {
                                  final id = e['id'] is int ? e['id'] as int : int.tryParse('${e['id']}') ?? 0;
                                  final display = e['displayName'] ?? e['name'] ?? 'Edition $id';
                                  return DropdownMenuItem<int>(value: id, child: Text(display));
                                }).toList(),
                                onChanged: (v) => context.read<SignupBloc>().add(SignupEditionSelected(v ?? 0)),
                                decoration: const InputDecoration(border: OutlineInputBorder()),
                              ),
                              const SizedBox(height: 16),
                            ]),

                          const Spacer(),

                          MyButton(
                            title: state.loading ? 'Creating...' : 'Create Workspace',
                            isActive: !state.loading && state.tenantAvailable && isValidName && allFilled,
                            isLoading: state.loading,
                            onPressed: state.loading
                                ? null
                                : () {
                              if (!(state.tenantAvailable && isValidName && allFilled)) return;
                              context.read<SignupBloc>().add(SignupRegisterRequested());
                            },
                          ),
                          const SizedBox(height: 18),

                          MyFooter(),
                        ],
                      ),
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
}

