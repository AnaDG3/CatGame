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
  final Color headerColor = const Color.fromRGBO(176, 32, 77, 1);
  final Color greenColor = const Color(0xFF005965);
  final Color redColor = const Color.fromRGBO(176, 32, 77, 1);

  Map<String, dynamic>? selectedAvatar;

  @override
  Widget build(BuildContext context) {
    final avatars = DataAvatar.rawData;

    return Scaffold(
      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        backgroundColor: headerColor,
        foregroundColor: Colors.white,
        title: const Text('Elige tu avatar'),
        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.sports_mma),
            iconSize: 35,
            onPressed: () {
              if (selectedAvatar == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Primero debes seleccionar un avatar'),
                  ),
                );
              } else {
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
                selectedAvatar?['id'] == avatar['id'];

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedAvatar = avatar;
                });
              },

              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? redColor : greenColor,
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