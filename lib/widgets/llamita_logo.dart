import 'package:flutter/material.dart';

class LlamitaLogo extends StatelessWidget {
  const LlamitaLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3E2723), Color(0xFF1A0F0D)],
        ),

        border: Border.all(color: const Color(0xFFE67E22), width: 3),

        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),

      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 12,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 135,
                  height: 135,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFFF1C40F), Color(0xFFE67E22)],
                    ),
                    boxShadow: [
                      BoxShadow(color: Color(0xFFF1C40F), blurRadius: 25),
                    ],
                  ),
                ),

                CustomPaint(
                  size: const Size(120, 120),
                  painter: DibujanteLlamitaCool(),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 14,
            child: Column(
              children: [
                const Text(
                  "AlaSuerte",
                  style: TextStyle(
                    color: Color(0xFFF1C40F),
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,

                    shadows: [Shadow(color: Colors.black54, blurRadius: 6)],
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 14,
                      height: 3,
                      color: const Color(0xFFE53935),
                    ),
                    Container(
                      width: 14,
                      height: 3,
                      color: const Color(0xFFFFEE58),
                    ),
                    Container(
                      width: 14,
                      height: 3,
                      color: const Color(0xFF43A047),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DibujanteLlamitaCool extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final pincelLlama = Paint()
      ..color = const Color(0xFFE5D59E)
      ..style = PaintingStyle.fill;

    final pincelLentes = Paint()
      ..color = const Color(0xFF0F172A)
      ..style = PaintingStyle.fill;

    final pincelMarcoLentes = Paint()
      ..color = const Color(0xFFF1C40F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    // PEINADO COOL

    final pincelCabello = Paint()
      ..color = const Color(0xFF8D6E63)
      ..style = PaintingStyle.fill;

    final cabello = Path()
      ..moveTo(size.width * 0.45, size.height * 0.12)
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.00,
        size.width * 0.65,
        size.height * 0.18,
      )
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.10,
        size.width * 0.45,
        size.height * 0.12,
      );

    canvas.drawPath(cabello, pincelCabello);
    // OREJA IZQUIERDA
    final orejaIzq = Path()
      ..moveTo(size.width * 0.32, size.height * 0.30)
      ..quadraticBezierTo(
        size.width * 0.22,
        size.height * 0.02,
        size.width * 0.34,
        size.height * 0.08,
      )
      ..close();

    canvas.drawPath(orejaIzq, pincelLlama);

    // OREJA DERECHA
    final orejaDer = Path()
      ..moveTo(size.width * 0.68, size.height * 0.30)
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.02,
        size.width * 0.66,
        size.height * 0.08,
      )
      ..close();

    canvas.drawPath(orejaDer, pincelLlama);

    // CABEZA
    final cabeza = Path()
      ..moveTo(size.width * 0.35, size.height * 0.85)
      ..lineTo(size.width * 0.35, size.height * 0.32)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.18,
        size.width * 0.50,
        size.height * 0.18,
      )
      ..quadraticBezierTo(
        size.width * 0.65,
        size.height * 0.18,
        size.width * 0.65,
        size.height * 0.32,
      )
      ..lineTo(size.width * 0.65, size.height * 0.85)
      ..close();

    canvas.drawPath(cabeza, pincelLlama);

    // HOCICO
    final hocico = Path()
      ..moveTo(size.width * 0.42, size.height * 0.40)
      ..quadraticBezierTo(
        size.width * 0.22,
        size.height * 0.43,
        size.width * 0.40,
        size.height * 0.58,
      )
      ..lineTo(size.width * 0.60, size.height * 0.58)
      ..quadraticBezierTo(
        size.width * 0.65,
        size.height * 0.43,
        size.width * 0.58,
        size.height * 0.40,
      )
      ..close();

    canvas.drawPath(hocico, pincelLlama);

    // LENTE IZQUIERDO
    final lenteIzq = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.31,
        size.height * 0.30,
        size.width * 0.20,
        size.height * 0.11,
      ),
      const Radius.circular(8),
    );

    canvas.drawRRect(lenteIzq, pincelLentes);
    canvas.drawRRect(lenteIzq, pincelMarcoLentes);

    // LENTE DERECHO
    final lenteDer = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.52,
        size.height * 0.30,
        size.width * 0.17,
        size.height * 0.11,
      ),
      const Radius.circular(8),
    );

    canvas.drawRRect(lenteDer, pincelLentes);
    canvas.drawRRect(lenteDer, pincelMarcoLentes);

    // PUENTE DE LENTES
    canvas.drawLine(
      Offset(size.width * 0.48, size.height * 0.34),
      Offset(size.width * 0.52, size.height * 0.34),
      pincelMarcoLentes,
    );

    // BOCA
    final pincelBoca = Paint()
      ..color = const Color(0xFF792717)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(size.width * 0.50, size.height * 0.58),
        width: 20,
        height: 10,
      ),
      0,
      3.14,
      false,
      pincelBoca,
    );

    // CHALINA
    final pincelBufanda = Paint()
      ..color = const Color(0xFFD47A22)
      ..style = PaintingStyle.fill;

    final bufanda = Path()
      ..moveTo(size.width * 0.34, size.height * 0.74)
      ..lineTo(size.width * 0.66, size.height * 0.74)
      ..lineTo(size.width * 0.61, size.height * 0.88)
      ..lineTo(size.width * 0.39, size.height * 0.88)
      ..close();

    canvas.drawPath(bufanda, pincelBufanda);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
