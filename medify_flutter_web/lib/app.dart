import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medify_flutter_web/features/home/presentation/bloc/home_bloc.dart';
import 'package:medify_flutter_web/features/home/presentation/bloc/home_event.dart';
import 'routes.dart';

class MedifyApp extends StatelessWidget {
  const MedifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc()..add(LoadHome()),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Medify',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Inter', // same feel as MUI
          scaffoldBackgroundColor: const Color(0xFFF8F9FB),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2AA7FF)),
        ),
        routerConfig: AppRoutes.router,
      ),
    );
  }
}
