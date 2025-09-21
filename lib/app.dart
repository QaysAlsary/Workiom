import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workiom/blocs/signup_bloc.dart';
import 'repositories/auth_repository.dart';
import 'src/services/api_service.dart';
import 'src/core/routes.dart';

class WorkiomApp extends StatelessWidget {
  const WorkiomApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();
    final authRepo = AuthRepository(apiService: apiService);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepo),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => SignupBloc(authRepository: authRepo),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Workiom Sign Up',
          theme: ThemeData(
            scaffoldBackgroundColor: Colors.white,
            primaryColor: const Color(0xFF246BFF),
            colorScheme: ColorScheme.fromSwatch().copyWith(secondary: const Color(0xFF246BFF)),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
            ),
            useMaterial3: true,
          ),
          initialRoute: Routes.intro,
          routes: Routes.routes,
        ),
      ),
    );
  }
}
