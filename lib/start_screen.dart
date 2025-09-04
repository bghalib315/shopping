import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ourpro/bloc/customer_bloc.dart';
import 'package:ourpro/bloc/receiptBloc.dart';

import 'package:ourpro/repo/ReceptRepo.dart';
import 'package:ourpro/repo/customer_repositry.dart';
import 'package:ourpro/views/HomeScreen.dart';
import 'package:ourpro/views/ReceiptFormScreen.dart';
import 'package:ourpro/views/customer_screen.dart';

import 'login.dart';

class StartScreen extends StatelessWidget {
  StartScreen({super.key});

  var KColorScheme = ColorScheme.fromSeed(
    seedColor: Color.fromARGB(255, 31, 31, 118),
  );

  @override
  Widget build(BuildContext context) {
    return
     MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => customerBloc(repository: CustomerRepository())
            ..add(CustomerLoadData()),
        ),
       
        BlocProvider(
          create: (_) => ReceptBloc(repository: ReceptRepository())
            ..add((ReceptLoadData())),
        ),
        
      ],
      child: MaterialApp(
        
        debugShowCheckedModeBanner: false,
        theme: ThemeData().copyWith(
          useMaterial3: true,
          //scaffoldBackgroundColor:KColorScheme.background ,
          textTheme: ThemeData().textTheme.copyWith(
                titleLarge: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: KColorScheme.onSecondaryContainer,
                  fontSize: 28,
                ),
                titleMedium: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: KColorScheme.onSecondaryContainer),
              ),
          colorScheme: KColorScheme,
          appBarTheme: const AppBarTheme().copyWith(
              backgroundColor: KColorScheme.onPrimaryContainer,
              foregroundColor: KColorScheme.primaryContainer),
          cardTheme: const CardTheme().copyWith(
            color: KColorScheme.tertiaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
                backgroundColor: KColorScheme.primary,
                foregroundColor: KColorScheme.background),
          ),
        ),
        initialRoute: "/",
        routes: {
          "/": (context) => LoginPage(),
          "/customer_screen": (context) => CustomerScreen(),
            "/ReceiptScreen": (context) => ReceiptScreen(),
            "/HomePage": (context) => HomePage(),
        },
      ),
    );
  }
}
