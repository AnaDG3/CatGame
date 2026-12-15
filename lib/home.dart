import 'package:flutter/material.dart';
import 'terms_conditions.dart';

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => _PrimeraPantallaForm();
}

class _PrimeraPantallaForm extends State<PrimeraPantalla> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _firstNameCtrl = TextEditingController();
  final TextEditingController _lastNameCtrl = TextEditingController();
  final TextEditingController _ageCtrl = TextEditingController();

  bool firstNameFocus = false;
  bool lastNameFocus = false;
  bool ageFocus = false;

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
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
              children: [
                SizedBox(
                  width: 250,
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 250,
                    fit: BoxFit.contain,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(50),

                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,

                      children: [
                        // First Name
                        TextFormField(
                          controller: _firstNameCtrl,
                          keyboardType: TextInputType.name,

                          onTap: () {
                            setState(() {
                              firstNameFocus = true;
                              lastNameFocus = false;
                              ageFocus = false;
                            });
                          },

                          decoration: InputDecoration(
                            labelText: 'First Name',
                            floatingLabelBehavior: firstNameFocus
                                ? FloatingLabelBehavior.always
                                : FloatingLabelBehavior.never,
                            filled: !firstNameFocus,
                            fillColor: Colors.grey[300],
                            border: firstNameFocus
                                ? const UnderlineInputBorder()
                                : OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),

                          validator: (value) {
                            String? result = null;

                            if (value == null ||
                                value.trim().length < 3 ||
                                value.trim().length > 10) {
                              result = 'First Name debe tener entre 3 y 10 caracteres';
                            }

                            return result;
                          },
                        ),

                        const SizedBox(height: 10),

                        // Last Name
                        TextFormField(
                          controller: _lastNameCtrl,
                          keyboardType: TextInputType.name,

                          onTap: () {
                            setState(() {
                              firstNameFocus = false;
                              lastNameFocus = true;
                              ageFocus = false;
                            });
                          },

                          decoration: InputDecoration(
                            labelText: 'Last Name',
                            floatingLabelBehavior: lastNameFocus
                                ? FloatingLabelBehavior.always
                                : FloatingLabelBehavior.never,
                            filled: !lastNameFocus,
                            fillColor: Colors.grey[300],
                            border: lastNameFocus
                                ? const UnderlineInputBorder()
                                : OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),

                          validator: (value) {
                            String? result = null;

                            if (value == null ||
                                value.trim().length < 3 ||
                                value.trim().length > 10) {
                              result = 'Last Name debe tener entre 3 y 10 caracteres';
                            }

                            return result;
                          },
                        ),

                        const SizedBox(height: 10),

                        // Age
                        TextFormField(
                          controller: _ageCtrl,
                          keyboardType: TextInputType.number,

                          onTap: () {
                            setState(() {
                              firstNameFocus = false;
                              lastNameFocus = false;
                              ageFocus = true;
                            });
                          },

                          decoration: InputDecoration(
                            labelText: 'Age',
                            floatingLabelBehavior: ageFocus
                                ? FloatingLabelBehavior.always
                                : FloatingLabelBehavior.never,
                            filled: !ageFocus,
                            fillColor: Colors.grey[300],
                            border: ageFocus
                                ? const UnderlineInputBorder()
                                : OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),

                          validator: (value) {
                            String? result = null;

                            int? age = int.tryParse(value ?? '');

                            if (age == null || age < 18 || age > 100) {
                              result = 'Age debe ser un número entre 18 y 100';
                            }

                            return result;
                          },
                        ),

                        const SizedBox(height: 20),

                        // Botón Go
                        Center(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              FocusScope.of(context).unfocus();

                              if (_formKey.currentState!.validate()) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SegundaPantalla(
                                      firstName: _firstNameCtrl.text.trim(),
                                      lastName: _lastNameCtrl.text.trim(),
                                      age: int.parse(_ageCtrl.text.trim()),
                                    ),
                                  ),
                                );
                              }
                            },

                            icon: const Icon(Icons.gamepad, size: 22),

                            label: const Text(
                              'Go!!',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromRGBO(239, 56, 103, 1),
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