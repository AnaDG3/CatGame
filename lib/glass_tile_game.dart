import 'dart:math';
import 'package:flutter/material.dart';
import 'winner.dart';

class QuintaPantalla extends StatefulWidget {
  final Map<String, dynamic> selectedAvatar;
  final List<Map<String, dynamic>> selectedOpponents;

  const QuintaPantalla({
    super.key,
    required this.selectedAvatar,
    required this.selectedOpponents,
  });

  @override
  State<QuintaPantalla> createState() => _QuintaPantallaState();
}

class _QuintaPantallaState extends State<QuintaPantalla> {

  // Colores y número de filas del tablero.
  static const Color headerColor =
  Color.fromRGBO(176, 32, 77, 1);

  static const int numberOfRows = 8;

  static const Color fragileColor = Color(0xFFFFFFFF);
  static const Color normalColor = Color(0xFF9E9E9E);

  // Indica qué cristal es frágil en cada fila.
  late List<bool> fragileOnLeft;

  // Fila actual del jugador.
  int currentRow = 0;

  // Vidas disponibles.
  late int lives;

  // Cristales que ya se han roto.
  final Set<String> brokenTiles = {};

  // Indica si el jugador ha perdido.
  bool gameOver = false;

  @override
  void initState() {
    super.initState();

    // Genera aleatoriamente qué cristal es frágil en cada fila.
    final random = Random();

    fragileOnLeft = List.generate(
      numberOfRows,
          (index) => random.nextBool(),
    );

    // Las vidas se generan aleatoriamente según el número de oponentes.
    int totalOpponents = widget.selectedOpponents.length;

    int maximumLives = totalOpponents > 0 ? totalOpponents : 1;

    lives = random.nextInt(maximumLives) + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        backgroundColor: headerColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Glass Tile games'),
      ),

      body: Column(
        children: [
          const SizedBox(height: 8),

          // Leyenda de los colores del tablero.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.red,
                    width: 1.5,
                  ),
                ),
                child: const Text(
                  'grey[200]',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 15),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                    width: 1.5,
                  ),
                ),
                child: const Text(
                  'grey[500]',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Tablero del juego con sus ocho filas.
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 5),
              itemCount: numberOfRows,

              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      // Cristal izquierdo.
                      GestureDetector(
                        onTap: () {
                          String tileKey = '$index-0';

                          // Solo permite seleccionar cristales de la fila actual.
                          if (gameOver || index != currentRow) {
                            return;
                          }

                          // Comprueba si el cristal ya está roto.
                          if (brokenTiles.contains(tileKey)) {
                            ScaffoldMessenger.of(context)
                                .hideCurrentSnackBar();

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Este cristal ya está roto.',),
                                duration: Duration(seconds: 1),
                              ),
                            );

                            return;
                          }

                          // Comprobar si el cristal izquierdo es frágil.
                          if (fragileOnLeft[index]) {
                            setState(() {
                              brokenTiles.add(tileKey);
                              lives--;
                              currentRow = 0;

                              // Comprueba si el jugador se ha quedado sin vidas.
                              if (lives <= 0) {
                                gameOver = true;
                              }
                            });

                            // Muestra un mensaje según el resultado.
                            if (gameOver) {
                              ScaffoldMessenger.of(context)
                                  .hideCurrentSnackBar();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    '¡Has perdido la partida!',
                                  ),
                                  duration: Duration(seconds: 3),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context)
                                  .hideCurrentSnackBar();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    '¡Cristal frágil! Has perdido una vida.',
                                  ),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          } else {

                            // El cristal es resistente y permite avanzar.
                            if (index == numberOfRows - 1) {

                              // Si es la última fila, el jugador gana la partida.
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Winner(),
                                ),
                              );
                            } else {
                              setState(() {
                                currentRow++;
                              });
                            }
                          }
                        },

                        child: Container(
                          width: 106,
                          height: 40,

                          // Cambia el color del cristal si se ha roto.
                          decoration: BoxDecoration(
                            color: brokenTiles.contains('$index-0')
                                ? fragileColor
                                : normalColor,

                            // Marca con un borde rojo la fila actual.
                            border: Border.all(
                              color: index == currentRow && !gameOver
                                  ? Colors.red
                                  : Colors.black,
                              width: index == currentRow && !gameOver
                                  ? 2
                                  : 1.5,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      // Cristal derecho.
                      GestureDetector(
                        onTap: () {
                          String tileKey = '$index-1';

                          if (gameOver || index != currentRow) {
                            return;
                          }

                          if (brokenTiles.contains(tileKey)) {
                            ScaffoldMessenger.of(context)
                                .hideCurrentSnackBar();

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Este cristal ya está roto.',
                                ),
                                duration: Duration(seconds: 1),
                              ),
                            );

                            return;
                          }

                          // Comprueba si el cristal derecho es frágil.
                          if (!fragileOnLeft[index]) {
                            setState(() {
                              brokenTiles.add(tileKey);
                              lives--;
                              currentRow = 0;

                              if (lives <= 0) {
                                gameOver = true;
                              }
                            });

                            if (gameOver) {
                              ScaffoldMessenger.of(context)
                                  .hideCurrentSnackBar();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    '¡Has perdido la partida!',
                                  ),
                                  duration: Duration(seconds: 3),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context)
                                  .hideCurrentSnackBar();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    '¡Cristal frágil! Has perdido una vida.',
                                  ),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          } else {

                            // El cristal es resistente y permite avanzar.
                            if (index == numberOfRows - 1) {

                              // Si es la última fila, el jugador gana la partida.
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Winner(),
                                ),
                              );
                            } else {
                              setState(() {
                                currentRow++;
                              });
                            }
                          }
                        },

                        child: Container(
                          width: 106,
                          height: 40,

                          decoration: BoxDecoration(
                            color: brokenTiles.contains('$index-1')
                                ? fragileColor
                                : normalColor,

                            border: Border.all(
                              color: index == currentRow && !gameOver
                                  ? Colors.red
                                  : Colors.black,
                              width: index == currentRow && !gameOver
                                  ? 2
                                  : 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Información del jugador y vidas restantes.
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 8,
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$lives',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 12),

                // Muestra el avatar elegido al principio.
                Image.asset(
                  'assets/avatars/avatar_${widget.selectedAvatar['id']}.png',
                  width: 40,
                  height: 40,
                  fit: BoxFit.contain,

                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.person,
                      size: 40,
                    );
                  },
                ),

                const SizedBox(width: 12),

                // Cambia el texto cuando el jugador pierde.
                if (gameOver)
                  const Text(
                    'Looser',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  )
                else
                  const Text(
                    'Vidas',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}