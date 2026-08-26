import 'package:flutter/material.dart';

import 'screens/splash.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const CaminhadasApp());
}

class CaminhadasApp extends StatefulWidget {
  const CaminhadasApp({super.key});

  @override
  State<CaminhadasApp> createState() => _CaminhadasAppState();
}

class _CaminhadasAppState extends State<CaminhadasApp> {
  bool _temaEscuro = false;

  void _alterarTema(bool valor) {
    setState(() {
      _temaEscuro = valor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Caminhadas',

      themeMode: _temaEscuro ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        brightness: Brightness.dark,
      ),

      home: SplashScreen(temaEscuro: _temaEscuro, onTemaChanged: _alterarTema),
    );
  }
}