/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear y añadir elementos y estilos de un personaje. 
[] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[] TODO: Mostrar el mensaje cuando se selecciona un personaje. 
[] TODO: Funcionalidad del botón de la parte superior derecha.
[] TODO: Mi código es legible y está bien comentando.
 */
import 'package:flutter/material.dart';

class TerceraPantalla extends StatefulWidget {
  final String firstName;
  final String lastName;
  final int age;
  final int rivalsCount;

  const TerceraPantalla({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.rivalsCount,
  });

  @override
  State<TerceraPantalla> createState() => _TerceraPantallaState();
}

class _TerceraPantallaState extends State<TerceraPantalla> {
  // Color de cabecera coherente con la pantalla anterior.
  static const Color _headerColor = Color.fromRGBO(176, 32, 77, 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: _headerColor,
        foregroundColor: Colors.white,
        title: const Text('Seleccionar avatar'),
      ),
      body: const SafeArea(
        child: Center(
          child: Text(
            'Tercera pantalla (pendiente de implementar)',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}