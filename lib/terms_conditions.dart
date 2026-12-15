import 'package:flutter/material.dart';
import 'data/data_avatar.dart';
import 'select_avatar.dart';

class SegundaPantalla extends StatefulWidget {
  final String firstName;
  final String lastName;
  final int age;

  const SegundaPantalla({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.age,
  });

  @override
  State<SegundaPantalla> createState() => _SegundaPantallaState();
}

class _SegundaPantallaState extends State<SegundaPantalla> {
  // Colores utilizados en los elementos principales de la pantalla.
  static const Color headerAndActiveColor =
  Color.fromRGBO(176, 32, 77, 1);

  static const Color gamepadButtonColor =
  Color.fromRGBO(239, 56, 103, 1);

  static const Color sliderInactiveColor =
  Color.fromRGBO(14, 83, 98, 1);

  // Controlador para comprobar cuánto ha avanzado el usuario en el texto.
  final ScrollController _scrollController = ScrollController();

  // Texto de los términos y condiciones que debe leer el usuario.
  final String _termsText = '''
Al continuar utilizando esta aplicación, el usuario acepta las condiciones de participación y uso. Es importante leer todas las normas antes de comenzar la partida para conocer el funcionamiento del juego.

El acceso a la partida requiere que los datos personales introducidos inicialmente sean correctos. Cada usuario es responsable de comprobar que su nombre, apellidos y edad se han escrito correctamente.

Cada jugador podrá elegir un personaje y configurar el número de rivales antes de iniciar la partida. Estas opciones determinarán las características de la partida y la cantidad de participantes que aparecerán durante el juego.

Queda prohibido alterar el funcionamiento de la aplicación o realizar acciones que perjudiquen la experiencia de otros participantes. Todos los jugadores deben utilizar las opciones disponibles de manera adecuada.

La organización podrá actualizar las reglas del juego y modificar algunos parámetros cuando sea necesario. Estos cambios tendrán como objetivo mejorar el funcionamiento de la aplicación y ofrecer una experiencia de juego más completa.

Los datos introducidos se utilizarán para personalizar la partida y mostrar la información correspondiente. El usuario debe asegurarse de que los datos proporcionados son correctos antes de continuar.

El usuario debe leer las condiciones antes de continuar y comenzar a jugar. Al pulsar el botón para avanzar, se entiende que ha revisado las normas y acepta las condiciones establecidas.

La disponibilidad de personajes y rivales dependerá de la configuración elegida. No será posible seleccionar un personaje que ya haya sido elegido como avatar principal.

Cada participante deberá respetar las reglas de selección de personajes. El número de oponentes no podrá superar la cantidad máxima permitida por la aplicación.

Una vez seleccionados los oponentes, el usuario podrá continuar hacia la siguiente fase del juego. Es importante revisar la selección antes de comenzar, ya que los personajes elegidos formarán parte de la partida.

Durante el juego, el participante deberá tomar decisiones para avanzar por las diferentes filas del tablero. Cada elección puede tener consecuencias y afectar al resultado final de la partida.

Los cristales del tablero pueden ser resistentes o frágiles. El usuario deberá elegir cuidadosamente para evitar perder vidas y conseguir llegar hasta el final del recorrido.

Si el jugador selecciona un cristal frágil, perderá una vida y tendrá que volver a comenzar desde la primera fila. Las vidas disponibles dependerán de la configuración aleatoria realizada al inicio de la partida.

Cuando el jugador pierda todas sus vidas, la partida finalizará automáticamente. En ese caso, se considerará que no ha conseguido completar el recorrido.

Para conseguir la victoria será necesario superar todas las filas del tablero seleccionando correctamente los cristales resistentes. Una vez alcanzada la última fila, se mostrará la pantalla de victoria.

La aplicación puede mostrar mensajes informativos durante la partida para indicar errores, avisos o cambios en el estado del juego. Estos mensajes ayudarán al usuario a comprender lo que está ocurriendo.

Si aparece algún problema durante la partida, se recomienda volver a la pantalla principal y comenzar de nuevo. El usuario debe evitar realizar acciones que puedan interrumpir el funcionamiento normal de la aplicación.

La aplicación se ofrece con fines de entretenimiento. No se garantiza que todas las partidas tengan el mismo resultado, ya que determinados elementos se generan de forma aleatoria.

El usuario se compromete a utilizar la aplicación de forma responsable y a respetar las normas básicas de convivencia y deportividad. No se permite utilizar el juego para realizar acciones que puedan perjudicar a otros usuarios.

La organización podrá modificar estas condiciones cuando sea necesario para mejorar la experiencia de uso. Se recomienda revisar las normas antes de iniciar una nueva partida.

Al continuar, el usuario confirma que ha leído y comprendido estas condiciones y acepta respetar las normas establecidas para participar correctamente en el juego.
''';

  // Indica si el usuario ha llegado al final de los términos.
  bool _hasReachedBottom = false;

  // Número máximo de rivales y número seleccionado.
  late int _maxRivals;
  late double _selectedRivals;

  @override
  void initState() {
    super.initState();

    // Calcula los rivales disponibles, sin contar el avatar principal.
    int totalCharacters = DataAvatar.rawData.length;

    _maxRivals = totalCharacters > 1 ? totalCharacters - 1 : 1;
    _selectedRivals = 1.0;

    // Escucha los cambios en el desplazamiento del texto.
    _scrollController.addListener(_checkIfAtBottom);
  }

  // Comprueba si el usuario ha llegado al final del texto.
  void _checkIfAtBottom() {
    if (!_scrollController.hasClients || !mounted) {
      return;
    }

    final position = _scrollController.position;

    bool isAtBottom = position.maxScrollExtent <= 0 ||
        position.pixels >= position.maxScrollExtent - 8.0;

    // Actualiza el estado cuando cambia la posición de lectura.
    if (isAtBottom != _hasReachedBottom) {
      setState(() {
        _hasReachedBottom = isAtBottom;
      });
    }
  }

  // Libera el controlador al cerrar la pantalla.
  @override
  void dispose() {
    _scrollController.removeListener(_checkIfAtBottom);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // Convierte el número seleccionado a un entero.
    int rivalsInt = _selectedRivals.round();

    return Scaffold(
      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        backgroundColor: headerAndActiveColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Volver',
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),

        title: const Text(
          'Terminos y condiciones',
          style: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.w500,
          ),
        ),

        actions: [

          // El botón para continuar solo aparece al llegar al final del texto.
          if (_hasReachedBottom)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Material(
                color: gamepadButtonColor,
                borderRadius: BorderRadius.circular(20),

                child: InkWell(
                  borderRadius: BorderRadius.circular(20),

                  onTap: () {

                    // Navega a la pantalla de selección de avatar.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TerceraPantalla(
                          firstName: widget.firstName,
                          lastName: widget.lastName,
                          age: widget.age,
                          rivalsCount: _selectedRivals.round(),
                        ),
                      ),
                    );
                  },

                  child: const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: Icon(
                      Icons.gamepad,
                      color: Colors.black87,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [

            // Zona desplazable donde se muestran los términos y condiciones.
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _termsText,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                        height: 1.45,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Muestra un mensaje diferente según se haya llegado al final.
                    Text(
                      _hasReachedBottom
                          ? 'Texto leído al completo. Ya puedes pulsar el botón de mando arriba a la derecha.'
                          : 'Desplázate hasta el final del texto para mostrar el botón.',
                      style: TextStyle(
                        color: _hasReachedBottom
                            ? headerAndActiveColor
                            : Colors.black54,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        fontWeight: _hasReachedBottom
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Zona inferior para seleccionar el número de rivales.
            Container(
              color: Colors.grey[300],
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Número de rivales',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      // Muestra el número de rivales seleccionados y el máximo.
                      Text(
                        '$rivalsInt / $_maxRivals',
                        style: const TextStyle(
                          color: headerAndActiveColor,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      const Icon(
                        Icons.people,
                        color: Colors.black87,
                        size: 28,
                      ),

                      const SizedBox(width: 8),

                      // Permite elegir la cantidad de rivales.
                      Expanded(
                        child: Slider(
                          value: _selectedRivals,
                          min: 1,
                          max: _maxRivals.toDouble(),
                          divisions: _maxRivals > 1
                              ? _maxRivals - 1
                              : 1,
                          label: '$rivalsInt',
                          activeColor: headerAndActiveColor,
                          inactiveColor: sliderInactiveColor,
                          thumbColor: headerAndActiveColor,

                          onChanged: (newValue) {
                            setState(() {
                              _selectedRivals = newValue;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}