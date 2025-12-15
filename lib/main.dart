import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:take_exam/core/theme/app_theme.dart';
import 'package:take_exam/features/auth/screens/log_in_screen.dart';
import 'package:take_exam/features/home/cubit/home_cubit.dart';
import 'package:take_exam/features/home/screens/home_screen.dart';
import 'package:take_exam/features/onboarding_splash/cubit/onboard_cubit.dart';
import 'package:take_exam/features/onboarding_splash/screens/onboarding_screen.dart';
import 'package:take_exam/features/onboarding_splash/screens/splash_screen.dart';
import 'package:take_exam/features/search/cubit/search_cubit.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (context) => SearchCubit()),
      BlocProvider(create: (context) => OnboardCubit()),
      BlocProvider(create: (context) => HomeCubit())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Famous Restaurant',
      theme: AppTheme.light,
      home: SplashScreen(),
    );
  }
}
