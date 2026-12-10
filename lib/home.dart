import 'package:flutter/material.dart';
import 'terms_conditions.dart';

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => _PrimeraPantallaForm();
}

class _PrimeraPantallaForm extends State<PrimeraPantalla> {
  // Clave global para validar y guardar el formulario.
  final _formKey = GlobalKey<FormState>();

  // Controladores para leer los valores introducidos en cada campo.
  final TextEditingController _firstNameCtrl = TextEditingController();
  final TextEditingController _lastNameCtrl = TextEditingController();
  final TextEditingController _ageCtrl = TextEditingController();

  // FocusNodes para cambiar el aspecto de cada campo cuando recibe o pierde el foco.
  final FocusNode _firstNameFocus = FocusNode();
  final FocusNode _lastNameFocus = FocusNode();
  final FocusNode _ageFocus = FocusNode();

  // Color corporativo del botón según la documentación: RGB(239, 56, 103).
  static const Color _buttonColor = Color.fromRGBO(239, 56, 103, 1);

  // Rango de longitud para First Name y Last Name según la documentación (3 a 10).
  static const int _minNameLength = 3;
  static const int _maxNameLength = 10;

  @override
  void initState() {
    super.initState();

    // Escuchamos cambios de foco para alternar entre borde rectangular y línea inferior.
    _firstNameFocus.addListener(_handleFocusChange);
    _lastNameFocus.addListener(_handleFocusChange);
    _ageFocus.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    // Liberamos controladores y FocusNodes para evitar fugas de memoria.
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _ageCtrl.dispose();

    _firstNameFocus.removeListener(_handleFocusChange);
    _lastNameFocus.removeListener(_handleFocusChange);
    _ageFocus.removeListener(_handleFocusChange);

    _firstNameFocus.dispose();
    _lastNameFocus.dispose();
    _ageFocus.dispose();

    super.dispose();
  }

  // Estilo sin foco: borde rectangular (OutlineInputBorder).
  // Estilo con foco: línea inferior (UnderlineInputBorder) con etiqueta flotante.
  InputDecoration _buildInputDecoration({
    required String labelText,
    required bool hasFocus,
  }) {
    if (hasFocus) {
      return InputDecoration(
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelStyle: const TextStyle(
          color: Colors.black87,
          fontSize: 13,
        ),
        filled: false,
        contentPadding: const EdgeInsets.only(top: 6, bottom: 8),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black87, width: 1.5),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black87, width: 2.0),
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 1.5),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
      );
    }

    return InputDecoration(
      labelText: labelText,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelStyle: const TextStyle(
        color: Colors.black87,
        fontSize: 16,
      ),
      filled: true,
      fillColor: Colors.grey[300],
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Colors.black87, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Colors.black87, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Colors.red, width: 2.0),
      ),
    );
  }

  // Valida que First Name / Last Name tenga entre 3 y 10 caracteres.
  String? _validateNameField(String? value, String fieldLabel) {
    final String trimmed = (value ?? '').trim();
    if (trimmed.length < _minNameLength || trimmed.length > _maxNameLength) {
      return '$fieldLabel debe tener entre $_minNameLength y $_maxNameLength caracteres';
    }
    return null;
  }

  // Valida que Age sea un número entero entre 18 y 100 (ambos inclusive).
  String? _validateAgeField(String? value) {
    final String trimmed = (value ?? '').trim();
    final int? age = int.tryParse(trimmed);
    if (age == null || age < 18 || age > 100) {
      return 'Age debe ser un número entre 18 y 100';
    }
    return null;
  }

  // Valida el formulario y navega a SegundaPantalla (en terms_conditions.dart).
  void _onGoPressed() {
    FocusScope.of(context).unfocus();

    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final String firstName = _firstNameCtrl.text.trim();
      final String lastName = _lastNameCtrl.text.trim();
      final int age = int.parse(_ageCtrl.text.trim());

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SegundaPantalla(
            firstName: firstName,
            lastName: lastName,
            age: age,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo con anchura 250.
                SizedBox(
                  width: 250,
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 250,
                    fit: BoxFit.contain,
                  ),
                ),

                // Bloque de campos + botón: 50 px arriba/abajo y 50 px izquierda/derecha.
                Padding(
                  padding: const EdgeInsets.only(
                    top: 50,
                    bottom: 50,
                    left: 50,
                    right: 50,
                  ),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Campo 1: First Name (teclado de nombre, 3 a 10 caracteres).
                        TextFormField(
                          controller: _firstNameCtrl,
                          focusNode: _firstNameFocus,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          decoration: _buildInputDecoration(
                            labelText: 'First Name',
                            hasFocus: _firstNameFocus.hasFocus,
                          ),
                          validator: (value) =>
                              _validateNameField(value, 'First Name'),
                        ),
                        const SizedBox(height: 10),

                        // Campo 2: Last Name (teclado de nombre, 3 a 10 caracteres).
                        TextFormField(
                          controller: _lastNameCtrl,
                          focusNode: _lastNameFocus,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          decoration: _buildInputDecoration(
                            labelText: 'Last Name',
                            hasFocus: _lastNameFocus.hasFocus,
                          ),
                          validator: (value) =>
                              _validateNameField(value, 'Last Name'),
                        ),
                        const SizedBox(height: 10),

                        // Campo 3: Age (teclado numérico, entre 18 y 100 inclusive).
                        TextFormField(
                          controller: _ageCtrl,
                          focusNode: _ageFocus,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _onGoPressed(),
                          decoration: _buildInputDecoration(
                            labelText: 'Age',
                            hasFocus: _ageFocus.hasFocus,
                          ),
                          validator: _validateAgeField,
                        ),
                        const SizedBox(height: 20),

                        // Botón "Go!!" con icono gamepad y color RGB(239, 56, 103).
                        Center(
                          child: ElevatedButton.icon(
                            onPressed: _onGoPressed,
                            icon: const Icon(Icons.gamepad, size: 22),
                            label: const Text(
                              'Go!!',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _buttonColor,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}