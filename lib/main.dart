import 'package:flutter/material.dart';
import 'package:lohkan_app/authentication/screens/login.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) {
        CookieRequest request = CookieRequest();
        return request;
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'LohKan',
        theme: ThemeData(
          primaryColor: Colors.white,
          scaffoldBackgroundColor: Colors.white,
          inputDecorationTheme: InputDecorationTheme(
            fillColor: Colors.grey.shade100,
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF550000)),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF550000)),
            ),
          ),
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Color(0xFF550000),
          ),
          materialTapTargetSize: MaterialTapTargetSize.padded,
          colorScheme: ColorScheme.light(
            primary: Color(0xFF550000),
            secondary: Colors.white,
            surface: Colors.white,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
          ),
          bottomSheetTheme: const BottomSheetThemeData(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
          ),
          cardTheme: const CardTheme(
            color: Colors.white,
            surfaceTintColor: Colors.white,
          ),
          buttonTheme: ButtonThemeData(
            buttonColor: Color(0xFF550000),
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: Color(0xFF550000),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.white,
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: Color(0xFF550000),
              side: BorderSide(color: Color(0xFF550000)),
            ),
          ),
          progressIndicatorTheme: ProgressIndicatorThemeData(
            color: Color(0xFF550000),
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            shape: CircleBorder(), // Pastikan bentuk bulat
          ),
          
        ),
        home: const LoginPage(),
      ),
    );
  }
}
