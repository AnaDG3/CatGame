import 'package:flutter/material.dart';
import 'data/data_avatar.dart';
import 'glass_tile_game.dart';

class CuartaPantalla extends StatefulWidget {
  final Map<String, dynamic> selectedAvatar;
  final String firstName;
  final String lastName;
  final int age;
  final int rivalsCount;

  const CuartaPantalla({
    super.key,
    required this.selectedAvatar,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.rivalsCount,
  });

  @override
  State<CuartaPantalla> createState() => _CuartaPantallaState();
}

class _CuartaPantallaState extends State<CuartaPantalla> {

  // Colores utilizados para distinguir los oponentes seleccionados.
  static const Color headerColor =
  Color.fromRGBO(176, 32, 77, 1);

  static const Color normalColor =
  Color.fromRGBO(14, 83, 98, 1);

  static const Color selectedColor =
  Color.fromRGBO(176, 32, 77, 1);

  // Lista donde se guardan los oponentes elegidos.
  List<Map<String, dynamic>> selectedOpponents = [];

  @override
  Widget build(BuildContext context) {

    // Mostrar todos los personajes menos el avatar elegido.
    final opponents = DataAvatar.rawData.where((avatar) {
      return avatar['id'] != widget.selectedAvatar['id'];
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: headerColor,
        foregroundColor: Colors.white,
        title: const Text('Seleccionar oponentes'),

        actions: [

          // Muestra cuántos oponentes se han seleccionado.
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Center(
              child: Text(
                '${selectedOpponents.length}/${widget.rivalsCount}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SizedBox(
                height: 300,

                // Lista horizontal con todos los personajes disponibles.
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemCount: opponents.length,

                  itemBuilder: (context, index) {
                    final opponent = opponents[index];
                    final id = opponent['id'] as int;

                    // Comprueba si el personaje ya está seleccionado.
                    bool isSelected = selectedOpponents.any(
                          (element) => element['id'] == id,
                    );

                    return Padding(
                      padding: const EdgeInsets.only(right: 5),

                      child: GestureDetector(

                        // Seleccionar con un toque.
                        onTap: () {
                          if (!isSelected) {

                            // Comprueba que no se supere el máximo de oponentes.
                            if (selectedOpponents.length <
                                widget.rivalsCount) {
                              setState(() {
                                selectedOpponents.add(opponent);
                              });
                            } else {

                              // Muestra un aviso si ya se alcanzó el límite.
                              ScaffoldMessenger.of(context)
                                  .hideCurrentSnackBar();

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Ya has seleccionado los ${widget.rivalsCount} oponentes permitidos.',
                                  ),
                                ),
                              );
                            }
                          }
                        },

                        // Quitar la selección con doble toque.
                        onDoubleTap: () {
                          if (isSelected) {
                            setState(() {
                              selectedOpponents.removeWhere(
                                    (element) => element['id'] == id,
                              );
                            });
                          }
                        },

                        child: Container(
                          width: 300,
                          height: 300,

                          // Cambia el color del personaje según su selección.
                          decoration: BoxDecoration(
                            color: isSelected
                                ? selectedColor
                                : normalColor,
                            borderRadius: BorderRadius.circular(4),
                          ),

                          child: Stack(
                            children: [

                              // Nombre del personaje.
                              Positioned(
                                top: 10,
                                left: 5,
                                right: 5,

                                child: Column(
                                  children: [
                                    Text(
                                      "I'm ${opponent['first_name']}",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.grey[300],
                                        fontSize: 23,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    Text(
                                      opponent['last_name'],
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.teal[500],
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Imagen del personaje.
                              Positioned(
                                left: 0,
                                bottom: 0,

                                child: Image.asset(
                                  'assets/avatars/avatar_$id.png',
                                  width: 160,
                                  height: 160,
                                  fit: BoxFit.contain,

                                  // Muestra un icono si no se encuentra la imagen.
                                  errorBuilder: (context, error, stackTrace) {
                                    return const SizedBox(
                                      width: 160,
                                      height: 160,
                                      child: Icon(
                                        Icons.person,
                                        size: 100,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              // Profesión y edad del personaje.
                              Positioned(
                                right: 10,
                                bottom: 10,

                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      opponent['job_title'],
                                      style: TextStyle(
                                        color: Colors.grey[300],
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    Text(
                                      '${opponent['age']}',
                                      style: TextStyle(
                                        color: Colors.grey[300],
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Mostrar el botón cuando se hayan elegido todos los oponentes.
          if (selectedOpponents.length == widget.rivalsCount)
            Padding(
              padding: const EdgeInsets.all(15),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {

                    // Pasa el avatar y los oponentes seleccionados a la pantalla del juego.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuintaPantalla(
                          selectedAvatar: widget.selectedAvatar,
                          selectedOpponents: selectedOpponents,
                        ),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: headerColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),

                  child: const Text(
                    'Ir al juego',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}