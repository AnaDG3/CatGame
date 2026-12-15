import 'package:flutter/material.dart';
import 'data/data_avatar.dart';
import 'opponents.dart';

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

  // Colores utilizados para los avatares seleccionados y no seleccionados.
  final Color headerColor = const Color.fromRGBO(176, 32, 77, 1);
  final Color greenColor = const Color(0xFF005965);
  final Color redColor = const Color.fromRGBO(176, 32, 77, 1);

  // Guarda el avatar elegido por el usuario.
  Map<String, dynamic>? selectedAvatar;

  @override
  Widget build(BuildContext context) {

    // Obtiene la lista de avatares disponibles.
    final avatars = DataAvatar.rawData;

    return Scaffold(
      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        backgroundColor: headerColor,
        foregroundColor: Colors.white,
        title: const Text('Elige tu avatar'),
        centerTitle: true,

        actions: [

          // Botón para continuar a la selección de oponentes.
          IconButton(
            icon: const Icon(Icons.sports_mma),
            iconSize: 35,
            onPressed: () {
              // Comprueba que se haya seleccionado un avatar.
              if (selectedAvatar == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Primero debes seleccionar un avatar'),
                  ),
                );
              } else {

                // Pasa el avatar y los datos del usuario a la siguiente pantalla.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CuartaPantalla(
                      selectedAvatar: selectedAvatar!,
                      firstName: widget.firstName,
                      lastName: widget.lastName,
                      age: widget.age,
                      rivalsCount: widget.rivalsCount,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),

      body: SafeArea(

        // Muestra los avatares en una cuadrícula de tres columnas.
        child: GridView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: avatars.length,

          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),

          itemBuilder: (context, index) {
            final avatar = avatars[index];

            // Comprueba si este avatar es el que está seleccionado.
            final isSelected =
                selectedAvatar?['id'] == avatar['id'];

            return GestureDetector(

              // Guarda el avatar seleccionado y actualiza la pantalla.
              onTap: () {
                setState(() {
                  selectedAvatar = avatar;
                });
              },

              child: Container(

                // Cambia el color del avatar según esté seleccionado.
                decoration: BoxDecoration(
                  color: isSelected ? redColor : greenColor,
                  shape: BoxShape.circle,
                ),

                child: ClipOval(

                  // Carga la imagen correspondiente al identificador del avatar.
                  child: Image.asset(
                    'assets/avatars/avatar_${avatar['id']}.png',
                    fit: BoxFit.contain,

                    // Muestra un icono si no se encuentra la imagen.
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 55,
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}