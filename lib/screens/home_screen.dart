import 'package:flutter/material.dart';
import '../widgets/llamita_logo.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  const SizedBox(height: 20),

                  const LlamitaLogo(),

                  const SizedBox(height: 20),

                  const Text(
                    "ALA SUERTE",
                    style: TextStyle(
                      color: Color(0xFFF1C40F),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  _botonMenu(Icons.people, "Jugadores en Línea"),

                  _botonMenu(Icons.search, "Buscar Jugador"),

                  _botonMenu(Icons.casino, "Jugar Contra la Casa"),

                  _botonMenu(Icons.school, "Tutorial"),

                  _botonMenu(Icons.account_balance_wallet, "Recarga"),

                  _botonMenu(Icons.lock_clock, "Próximamente"),

                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.person,
                          color: Color(0xFFF1C40F),
                        ),
                        onPressed: () {},
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.settings,
                          color: Color(0xFFF1C40F),
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _botonMenu(IconData icono, String texto) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),

      child: ElevatedButton.icon(
        icon: Icon(icono),
        label: Text(texto),

        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E293B),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        onPressed: () {},
      ),
    );
  }
}
