import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medify_flutter_web/features/home/presentation/bloc/login_service_bloc/home_bloc.dart';
import 'package:medify_flutter_web/features/home/presentation/bloc/login_service_bloc/home_event.dart';
import 'package:medify_flutter_web/routes.dart';

class MedifyApp extends StatelessWidget {
  const MedifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeBloc()..add(LoadHome()),
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Medify',
            theme: ThemeData(
              useMaterial3: true,
              fontFamily: 'Inter',
              scaffoldBackgroundColor: const Color(0xFFF8F9FB),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF2AA7FF),
              ),
            ),
            routerConfig: AppRoutes.router(context),
          );
        },
      ),
    );
  }
}
