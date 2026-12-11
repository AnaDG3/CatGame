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
  static const Color _headerColor = Color.fromRGBO(176, 32, 77, 1);
  static const Color _greenColor = Color(0xFF005965);
  static const Color _redColor = Color.fromRGBO(176, 32, 77, 1);

  // Guardamos los datos del avatar seleccionado.
  Map<String, dynamic>? _selectedAvatar;

  // Seleccionar avatar.
  void _selectAvatar(Map<String, dynamic> avatar) {
    setState(() {
      _selectedAvatar = avatar;
    });
  }

  // Ir a la cuarta pantalla enviando el avatar.
  void _goToOponentes() {

    if (_selectedAvatar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero debes seleccionar un avatar'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CuartaPantalla(
          selectedAvatar: _selectedAvatar!,
          firstName: widget.firstName,
          lastName: widget.lastName,
          age: widget.age,
          rivalsCount: widget.rivalsCount,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final avatars = DataAvatar.rawData;

    return Scaffold(
      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        backgroundColor: _headerColor,
        foregroundColor: Colors.white,
        title: const Text('Elige tu avatar'),
        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.sports_mma),
            iconSize: 35,
            onPressed: _goToOponentes,
          ),
        ],
      ),

      body: SafeArea(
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

            final isSelected =
                _selectedAvatar?['id'] == avatar['id'];

            return GestureDetector(
              onTap: () => _selectAvatar(avatar),

              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? _redColor : _greenColor,
                  shape: BoxShape.circle,
                ),

                child: ClipOval(
                  child: Image.asset(
                    'assets/avatars/avatar_${avatar['id']}.png',
                    fit: BoxFit.contain,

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
