import 'package:flutter/material.dart';


class HomeButtons extends StatelessWidget {
  const HomeButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: ElevatedButton(
        onPressed: () {},
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Colors.blue)
        ),
        child: const Text('Botón', style: TextStyle(color: Colors.white),),
      ),
    );
  }
}