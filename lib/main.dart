import 'package:city_search_app/src/features/home/cubit/home_cubit.dart';
import 'package:city_search_app/src/features/home/screens/city_search_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

void main() {
  runApp(MultiBlocProvider(
      providers: [BlocProvider(create: (context) => HomeCubit())],
      child: MinimalMapApp()));
}

class MinimalMapApp extends StatelessWidget {
  const MinimalMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.light(primary: CupertinoColors.systemCyan),
          scaffoldBackgroundColor:
              const Color(0xFFF2F2F7), // iOS grouped background
          useMaterial3: true,
          fontFamily: '.SF Pro Text', // Native iOS font fallback
        ),
        home: const CitySearchScreen(),
      ),
    );
  }
}
