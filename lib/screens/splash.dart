import 'package:flutter/material.dart';

import 'home.dart';

class SplashScreen extends StatelessWidget {
  final bool temaEscuro;
  final ValueChanged<bool> onTemaChanged;

  const SplashScreen({
    super.key,
    required this.temaEscuro,
    required this.onTemaChanged,
  });

  void _entrar(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            HomeScreen(temaEscuro: temaEscuro, onTemaChanged: onTemaChanged),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.directions_walk,
                  size: 70,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Tema escuro', style: TextStyle(fontSize: 16)),

                  const SizedBox(width: 10),

                  Switch(value: temaEscuro, onChanged: onTemaChanged),
                ],
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: 160,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => _entrar(context),
                  child: const Text('Entrar', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}