import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/boas_vindas_screen.dart';

void main() {
  runApp(const AppEducacional());
}

class AppEducacional extends StatelessWidget {
  const AppEducacional({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mestre da Lógica',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const TelaBoasVindas(),
    );
  }
}