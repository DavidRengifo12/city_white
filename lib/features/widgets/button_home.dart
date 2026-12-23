import 'package:flutter/material.dart';


//Widget de boton personalizado para el home
class ButtonHome extends StatelessWidget {
  const ButtonHome({
    super.key, 
    required this.title, 
    this.onPressed
  });

  final String title;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed, 
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(Colors.blueGrey)
      ),
      child: Text(title, style: TextStyle(color: Colors.white),),
    );
  }
}