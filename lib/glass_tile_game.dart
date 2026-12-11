import 'dart:math';
import 'package:flutter/material.dart';
import 'winner.dart';

class QuintaPantalla extends StatefulWidget {

  // Avatar principal seleccionado.
  final Map<String, dynamic> selectedAvatar;

  // Oponentes seleccionados.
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

  static const Color _headerColor =
  Color.fromRGBO(176, 32, 77, 1);

  // Número de filas del juego.
  static const int _numberOfRows = 8;

  // Colores de los cristales.
  static const Color _fragileColor = Color(0xFFFFFFFF);
  static const Color _normalColor = Color(0xFF9E9E9E);

  // Indica qué cristal es frágil en cada fila.
  // true = izquierdo, false = derecho.
  late List<bool> _fragileOnLeft;

  // Fila que debe superar el jugador.
  int _currentRow = 0;

  // Vidas disponibles.
  late int _lives;

  // Guarda los cristales frágiles que ya se han roto.
  final Set<String> _brokenTiles = {};

  // Indica si el jugador ha perdido.
  bool _gameOver = false;

  // Generar los cristales y las vidas al comenzar.
  @override
  void initState() {
    super.initState();

    final random = Random();

    // Elegir aleatoriamente el cristal frágil de cada fila.
    _fragileOnLeft = List.generate(
      _numberOfRows,
          (index) => random.nextBool(),
    );

    // Las vidas estarán entre 1 y el número de oponentes.
    final totalOpponents = widget.selectedOpponents.length;

    final maximumLives = max(1, totalOpponents);

    _lives = random.nextInt(maximumLives) + 1;
  }

  // Identificar un cristal mediante su fila y columna.
  String _tileKey(int row, int column) {
    return '$row-$column';
  }

  // Comprobar si un cristal ya está roto.
  bool _isBroken(int row, int column) {
    return _brokenTiles.contains(_tileKey(row, column));
  }

  // Comprobar si un cristal es frágil.
  bool _isFragile(int row, int column) {
    if (column == 0) {
      return _fragileOnLeft[row];
    }

    return !_fragileOnLeft[row];
  }

  // Seleccionar un cristal.
  void _selectCrystal(int row, int column) {

    // No permitir jugar si se ha perdido.
    if (_gameOver) return;

    // Solo se puede jugar en la fila actual.
    if (row != _currentRow) return;

    // Un cristal roto no se puede volver a utilizar.
    if (_isBroken(row, column)) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Este cristal ya está roto.'),
            duration: Duration(seconds: 1),
          ),
        );

      return;
    }

    // Comprobar si el cristal es frágil.
    if (_isFragile(row, column)) {

      setState(() {

        // Cambiar el color del cristal a blanco.
        _brokenTiles.add(_tileKey(row, column));

        // Perder una vida.
        _lives--;

        // Volver a la primera fila.
        _currentRow = 0;

        // Comprobar si se han agotado las vidas.
        if (_lives <= 0) {
          _gameOver = true;
        }
      });

      if (_gameOver) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('¡Looser! Has perdido la partida.'),
              duration: Duration(seconds: 3),
            ),
          );
      } else {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text(
                '¡Cristal frágil! Has perdido una vida.',
              ),
              duration: Duration(seconds: 2),
            ),
          );
      }

    } else {

      // Si es resistente, avanzar a la siguiente fila.
      if (row == _numberOfRows - 1) {

        // Ha superado todas las filas: ha ganado.
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Winner(),
          ),
        );

      } else {

        setState(() {
          _currentRow++;
        });
      }
    }
  }

  // Construir un cristal.
  Widget _buildCrystal(int row, int column) {

    final isBroken = _isBroken(row, column);

    // La fila actual se resalta con borde rojo.
    final isCurrentRow = row == _currentRow && !_gameOver;

    return GestureDetector(
      onTap: () => _selectCrystal(row, column),

      child: Container(
        width: 106,
        height: 40,

        decoration: BoxDecoration(
          color: isBroken ? _fragileColor : _normalColor,

          border: Border.all(
            color: isCurrentRow
                ? Colors.red
                : Colors.black,
            width: isCurrentRow ? 2 : 1.5,
          ),
        ),
      ),
    );
  }

  // Construir una fila con sus dos cristales.
  Widget _buildRow(int row) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          _buildCrystal(row, 0),

          const SizedBox(width: 15),

          _buildCrystal(row, 1),
        ],
      ),
    );
  }

  // Mostrar las vidas y el avatar.
  Widget _buildPlayerInfo() {

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // Intentos disponibles.
          Text(
            '$_lives',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 12),

          // Avatar principal.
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

          // Mensaje de derrota.
          if (_gameOver)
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
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[300],

      // Cabecera.
      appBar: AppBar(
        backgroundColor: _headerColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Glass Tile games'),
      ),

      body: Column(
        children: [

          const SizedBox(height: 8),

          // Leyenda de los colores.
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

          // Tablero de ocho filas.
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                vertical: 5,
              ),

              itemCount: _numberOfRows,

              itemBuilder: (context, index) {
                return _buildRow(index);
              },
            ),
          ),

          // Avatar e intentos disponibles.
          _buildPlayerInfo(),
        ],
      ),
    );
  }
}