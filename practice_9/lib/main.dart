import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'di/di.dart';
import 'pages/detail_page.dart';
import 'pages/home/bloc/home_bloc.dart';
import 'pages/home_page.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/profile_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ThemeCubit>(),
    child: BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Архиваторы',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode,
        initialRoute: Routes.loading,
        routes: {
          Routes.loading: (_) => const LoadingPage(),
          Routes.login: (_) => const LoginPage(),
          Routes.register: (_) => const RegisterPage(),
          Routes.home: (_) => BlocProvider(
            create: (_) => getIt<HomeBloc>()..add(const LoadArchivers()),
            child: const HomePage(),
          ),
          Routes.profile: (_) => const ProfilePage(),
          Routes.detail: (_) => const DetailPage(),
        },
      ),
    ),
  );
}
