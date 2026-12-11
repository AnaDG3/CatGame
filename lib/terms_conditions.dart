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
  // Colores indicados en la documentación para esta pantalla.
  static const Color _headerAndActiveColor = Color.fromRGBO(176, 32, 77, 1);
  static const Color _gamepadButtonColor = Color.fromRGBO(239, 56, 103, 1);
  static const Color _sliderInactiveColor = Color.fromRGBO(14, 83, 98, 1);

  // Controlador del scroll para detectar cuándo el usuario llega al final del texto.
  final ScrollController _scrollController = ScrollController();

  // Texto de términos y condiciones generado en Dart (10 párrafos, ~1000 palabras).
  late final String _termsText = _generateTermsAndConditionsText();

  // Indica si se ha alcanzado el final del texto para mostrar el botón superior derecho.
  bool _hasReachedBottom = false;

  // Rango de rivales calculado a partir de DataAvatar.rawData (1 personaje para el usuario).
  late int _maxRivals;
  late double _selectedRivals;

  @override
  void initState() {
    super.initState();

    final int totalCharacters = DataAvatar.rawData.length;
    _maxRivals = totalCharacters > 1 ? totalCharacters - 1 : 1;
    _selectedRivals = 1.0;

    _scrollController.addListener(_onScrollChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkIfAtBottom();
    });
  }

  /// Genera un texto de 10 párrafos (~1000 palabras) sin depender de paquetes externos.
  String _generateTermsAndConditionsText() {
    const List<String> baseSentences = [
      'Al continuar utilizando esta aplicación el usuario acepta íntegramente las presentes condiciones generales de participación y uso.',
      'El acceso a la partida y la selección de personajes requieren que los datos personales introducidos inicialmente sean veraces y coherentes.',
      'Cada jugador elegirá un perfil o personaje de la lista disponible y podrá configurar el número de rivales antes de iniciar la sesión.',
      'Queda prohibido el uso automatizado, la alteración del estado de la aplicación o cualquier conducta que interfiera en la experiencia del resto de participantes.',
      'La organización se reserva el derecho de actualizar las reglas del juego, ajustar el equilibrio de los encuentros o modificar parámetros técnicos cuando sea necesario.',
      'Los datos introducidos en el formulario inicial se emplean exclusivamente para personalizar la partida en curso y mostrar la información correspondiente en pantalla.',
      'El usuario es responsable de revisar cuidadosamente el contenido de este acuerdo antes de desplazarse hasta el final y activar el botón de avance.',
      'La disponibilidad de ciertos modos, personajes o rivales puede depender de la configuración elegida y del estado del dispositivo.',
      'En caso de que surja alguna incidencia durante la partida, se recomienda comprobar la conexión y reiniciar el flujo desde la pantalla principal si fuera preciso.',
      'La aceptación implícita de estos términos supone el compromiso de respetar las normas básicas de convivencia y deportividad dentro de la aplicación.',
    ];

    const int targetParagraphs = 10;
    const int targetWords = 1000;
    final List<String> paragraphs = <String>[];
    int totalWords = 0;
    int sentenceIndex = 0;

    for (int p = 0; p < targetParagraphs; p++) {
      final int remainingParagraphs = targetParagraphs - p;
      final int remainingWords = targetWords - totalWords;
      final int desiredWordsInParagraph =
      (remainingWords / remainingParagraphs).ceil();

      final List<String> currentParagraphSentences = <String>[];
      int currentParagraphWords = 0;

      while (currentParagraphWords < desiredWordsInParagraph ||
          (p == targetParagraphs - 1 && totalWords < targetWords)) {
        final String sentence = baseSentences[sentenceIndex % baseSentences.length];
        sentenceIndex++;
        final int sentenceWordCount = sentence.trim().split(RegExp(r'\s+')).length;

        currentParagraphSentences.add(sentence);
        currentParagraphWords += sentenceWordCount;
        totalWords += sentenceWordCount;
      }

      paragraphs.add(currentParagraphSentences.join(' '));
    }

    return paragraphs.join('\n\n');
  }

  void _onScrollChanged() {
    _checkIfAtBottom();
  }

  void _checkIfAtBottom() {
    if (!_scrollController.hasClients || !mounted) return;

    final ScrollPosition position = _scrollController.position;
    final bool isAtBottom =
        position.maxScrollExtent <= 0 ||
            position.pixels >= position.maxScrollExtent - 8.0;

    if (isAtBottom != _hasReachedBottom) {
      setState(() {
        _hasReachedBottom = isAtBottom;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScrollChanged);
    _scrollController.dispose();
    super.dispose();
  }

  /// Navega a TerceraPantalla (en select_avatar.dart) con los datos del usuario
  /// y la cantidad de rivales seleccionada.
  void _navigateToThirdScreen() {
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
  }

  @override
  Widget build(BuildContext context) {
    final int rivalsInt = _selectedRivals.round();

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: _headerAndActiveColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Volver',
          onPressed: () => Navigator.of(context).pop(),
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
          // El botón aparece solo cuando el usuario ha llegado al final del texto.
          if (_hasReachedBottom)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Material(
                color: _gamepadButtonColor,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: _navigateToThirdScreen,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
            // Área desplazable con los 10 párrafos de términos y condiciones.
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
                    Text(
                      _hasReachedBottom
                          ? 'Texto leído al completo. Ya puedes pulsar el botón de mando arriba a la derecha.'
                          : 'Desplázate hasta el final del texto para mostrar el botón.',
                      style: TextStyle(
                        color: _hasReachedBottom
                            ? _headerAndActiveColor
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

            // Slider inferior para seleccionar el número de rivales.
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
                      Text(
                        '$rivalsInt / $_maxRivals',
                        style: const TextStyle(
                          color: _headerAndActiveColor,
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
                      Expanded(
                        child: Slider(
                          value: _selectedRivals,
                          min: 1,
                          max: _maxRivals.toDouble(),
                          divisions: _maxRivals > 1 ? _maxRivals - 1 : 1,
                          label: '$rivalsInt',
                          activeColor: _headerAndActiveColor,
                          inactiveColor: _sliderInactiveColor,
                          thumbColor: _headerAndActiveColor,
                          onChanged: (double newValue) {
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