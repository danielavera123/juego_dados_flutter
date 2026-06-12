import 'package:flutter/material.dart';
import '../widgets/llamita_logo.dart';
import 'game_screen.dart';
import 'game_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        centerTitle: true,

        leading: IconButton(icon: const Icon(Icons.settings), onPressed: () {}),

        title: const Text(
          "AlaSuerte",
          style: TextStyle(
            color: Color(0xFFFACC15),
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [IconButton(icon: const Icon(Icons.person), onPressed: () {})],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const LlamitaLogo(),

            const SizedBox(height: 20),

            _boton(
              context: context,
              icono: Icons.people,
              texto: "Jugadores en Línea",
            ),

            _boton(
              context: context,
              icono: Icons.people,
              texto: "Jugadores en Línea",
            ),

            _boton(
              context: context,
              icono: Icons.search,
              texto: "Buscar Jugador al Azar",
            ),

            _boton(
              context: context,
              icono: Icons.casino,
              texto: "Jugar Contra la Casa",
            ),

            _boton(context: context, icono: Icons.school, texto: "Tutorial"),

            _boton(
              context: context,
              icono: Icons.account_balance_wallet,
              texto: "Recarga",
            ),

            _boton(
              context: context,
              icono: Icons.lock_clock,
              texto: "Próximamente",
            ),
          ],
        ),
      ),
    );
  }

  Widget _boton({
    required BuildContext context,
    required IconData icono,
    required String texto,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),

      child: ElevatedButton.icon(
        onPressed: () {
          if (texto == "Jugar Contra la Casa") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PantallaDados()),
            );
          }
        },

        icon: Icon(icono),

        label: Text(
          texto,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 60),

          backgroundColor: const Color(0xFF1E293B),
          foregroundColor: const Color(0xFFFACC15),
        ),
      ),
    );
  }
}
