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

void main() {
  // Регистрация всех зависимостей (БД Drift, репозиторий, HomeBloc) в GetIt
  // выполняется один раз перед запуском приложения.
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Архиваторы',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7CB342)),
      useMaterial3: true,
    ),
    initialRoute: Routes.loading,
    routes: {
      Routes.loading: (_) => const LoadingPage(),
      Routes.login: (_) => const LoginPage(),
      Routes.register: (_) => const RegisterPage(),
      // HomeBloc не создаётся вручную: он извлекается из DI-контейнера
      // через getIt<HomeBloc>(), который сам внедряет ArchiversRepository.
      Routes.home: (_) => BlocProvider(
        create: (_) => getIt<HomeBloc>()..add(const LoadArchivers()),
        child: const HomePage(),
      ),
      Routes.profile: (_) => const ProfilePage(),
      Routes.detail: (_) => const DetailPage(),
    },
  );
}
