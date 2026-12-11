/*
  Pantalla para seleccionar los oponentes.

  - Muestra todos los personajes excepto el avatar elegido.
  - Permite seleccionar con un toque.
  - Permite quitar la selección con doble toque.
  - Actualiza el contador.
  - Impide seleccionar más oponentes de los permitidos.
  - Conserva los colores al hacer scroll.
  - Permite continuar cuando se completa la selección.
*/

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

  // Color de la cabecera.
  static const Color _headerColor =
  Color.fromRGBO(176, 32, 77, 1);

  // Colores de las tarjetas.
  static const Color _normalColor =
  Color.fromRGBO(14, 83, 98, 1);

  static const Color _selectedColor =
  Color.fromRGBO(176, 32, 77, 1);

  // Lista de oponentes seleccionados.
  final List<Map<String, dynamic>> _selectedOpponents = [];

  // Comprobar si ya se han seleccionado todos.
  bool get _allSelected {
    return _selectedOpponents.length == widget.rivalsCount;
  }

  // Comprobar si un personaje está seleccionado.
  bool _isSelected(int id) {
    return _selectedOpponents.any(
          (opponent) => opponent['id'] == id,
    );
  }

  // Seleccionar un oponente.
  void _selectOpponent(Map<String, dynamic> opponent) {

    final id = opponent['id'] as int;

    // Evitar seleccionar dos veces el mismo personaje.
    if (_isSelected(id)) {
      return;
    }

    // Comprobar si se ha alcanzado el límite.
    if (_selectedOpponents.length >= widget.rivalsCount) {

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              'Ya has seleccionado los ${widget.rivalsCount} oponentes permitidos.',
            ),
          ),
        );

      return;
    }

    setState(() {
      _selectedOpponents.add(opponent);
    });
  }

  // Quitar un oponente mediante doble toque.
  void _removeOpponent(Map<String, dynamic> opponent) {

    final id = opponent['id'] as int;

    if (!_isSelected(id)) {
      return;
    }

    setState(() {
      _selectedOpponents.removeWhere(
            (element) => element['id'] == id,
      );
    });
  }

  // Ir a la quinta pantalla.
  void _goToNextScreen() {

    if (!_allSelected) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuintaPantalla(
          selectedAvatar: widget.selectedAvatar,
          selectedOpponents: List<Map<String, dynamic>>.from(
            _selectedOpponents,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    // Excluir el avatar seleccionado anteriormente.
    final opponents = DataAvatar.rawData.where((avatar) {
      return avatar['id'] != widget.selectedAvatar['id'];
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[300],

      // Cabecera.
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: _headerColor,
        foregroundColor: Colors.white,

        title: const Text('Seleccionar oponentes'),

        // Contador de personajes seleccionados.
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Center(
              child: Text(
                '${_selectedOpponents.length}/${widget.rivalsCount}',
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

          // Lista horizontal de personajes.
          Expanded(
            child: Center(
              child: SizedBox(
                height: 300,

                child: ListView.separated(
                  scrollDirection: Axis.horizontal,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),

                  itemCount: opponents.length,

                  separatorBuilder: (context, index) {
                    return const SizedBox(width: 5);
                  },

                  itemBuilder: (context, index) {

                    final opponent = opponents[index];

                    final id = opponent['id'] as int;

                    final isSelected = _isSelected(id);

                    return GestureDetector(

                      // Un toque selecciona.
                      onTap: () {
                        _selectOpponent(opponent);
                      },

                      // Doble toque deselecciona.
                      onDoubleTap: () {
                        _removeOpponent(opponent);
                      },

                      child: Container(
                        width: 300,
                        height: 300,

                        decoration: BoxDecoration(
                          color: isSelected
                              ? _selectedColor
                              : _normalColor,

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

                                errorBuilder: (
                                    context,
                                    error,
                                    stackTrace,
                                    ) {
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

                            // Profesión y edad.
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
                    );
                  },
                ),
              ),
            ),
          ),

          // El botón aparece cuando se completa la selección.
          if (_allSelected)
            Padding(
              padding: const EdgeInsets.all(15),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: _goToNextScreen,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: _headerColor,
                    foregroundColor: Colors.white,

                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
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
