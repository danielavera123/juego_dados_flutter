import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';

void main() {
  runApp(const AplicacionDados());
}

class AplicacionDados extends StatelessWidget {
  const AplicacionDados({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0F172A), // Cafe Espresso de fondo premium
                Color(0xFF1E293B), // Cafe ultra oscuro nocturno
              ],
            ),
          ),
          child: const PantallaDados(),
        ),
      ),
    );
  }
}

class PantallaDados extends StatefulWidget {
  const PantallaDados({super.key});

  @override
  State<PantallaDados> createState() => _PantallaDadosState();
}

class _PantallaDadosState extends State<PantallaDados> {
  int? dadoIzquierdo;
  int? dadoDerecho;

  bool girandoIzquierdo = false;
  bool girandoDerecho = false;

  bool lanzadoIzquierdo = false;
  bool lanzadoDerecho = false;
  bool modoIndividual = false;
  bool mostrandoPresentacion = true;

  String? prediccionUsuario;
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      setState(() {
        mostrandoPresentacion = false;
      });
    });
  }

  void animarDado(String cualDado) {
    if (prediccionUsuario == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Color(0xFF06B6D4),
                size: 28,
              ),
              SizedBox(width: 10),
              Text(
                '¡Escoge MAYOR o MENOR para jugar!',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF4A1515),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      if (cualDado == 'izq' || cualDado == 'der') {
        modoIndividual = true;
      }
      if (cualDado == 'ambos') {
        modoIndividual = false;
      }
      if (cualDado == 'izq' || cualDado == 'ambos') {
        dadoIzquierdo = math.Random().nextInt(6) + 1;
        girandoIzquierdo = true;
        lanzadoIzquierdo = true;
      }
      if (cualDado == 'der' || cualDado == 'ambos') {
        dadoDerecho = math.Random().nextInt(6) + 1;
        girandoDerecho = true;
        lanzadoDerecho = true;
      }
    });

    Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      setState(() {
        if (cualDado == 'izq' || cualDado == 'ambos') girandoIzquierdo = false;
        if (cualDado == 'der' || cualDado == 'ambos') girandoDerecho = false;
      });

      if (lanzadoIzquierdo &&
          lanzadoDerecho &&
          !girandoIzquierdo &&
          !girandoDerecho) {
        Timer(const Duration(seconds: 1), () {
          comprobarResultadoFinal();
        });
      }
    });
  }

  void comprobarResultadoFinal() {
    if (!mounted) return;

    int suma = dadoIzquierdo! + dadoDerecho!;
    String resultadoReal = (suma >= 7) ? 'mayor' : 'menor';
    bool usuarioGano = (prediccionUsuario == resultadoReal);

    String titulo;
    String mensaje;
    IconData icono;
    Color colorFondoAlerta;
    Color colorTexto;

    if (usuarioGano) {
      titulo = "👑 ¡GANASTE! 👑";
      mensaje =
          "¡La suerte te acompaña! Los dados sumaron $suma ($dadoIzquierdo + $dadoDerecho) y acertaste tu prediccion.";

      icono = Icons.emoji_events_rounded;

      colorFondoAlerta = const Color(0xFF1E293B);
      colorTexto = const Color(0xFFF8FAFC);
    } else {
      titulo = "❌ PERDISTE ❌";

      mensaje =
          "La suerte no te acompaño esta vez. Los dados sumaron $suma ($dadoIzquierdo + $dadoDerecho).";

      icono = Icons.sentiment_very_dissatisfied_rounded;

      colorFondoAlerta = const Color(0xFF334155);
      colorTexto = const Color(0xFFF8FAFC);
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: colorFondoAlerta,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: const BorderSide(color: Color(0xFFFACC15), width: 2),
          ),
          title: Column(
            children: [
              Icon(icono, color: const Color(0xFFFACC15), size: 50),
              const SizedBox(height: 10),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Color(0xFFF8FAFC),
                ),
              ),
            ],
          ),
          content: Text(
            mensaje,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w500,
              color: colorTexto,
              height: 1.5,
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ButtonTheme(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE67E22),
                  foregroundColor: Colors.white,
                  shadowColor: Colors.black,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  reiniciarJuego();
                },
                child: const Text(
                  'Jugar de Nuevo 🎰',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void reiniciarJuego() {
    setState(() {
      dadoIzquierdo = null;
      dadoDerecho = null;
      lanzadoIzquierdo = false;
      lanzadoDerecho = false;
      girandoIzquierdo = false;
      girandoDerecho = false;
      prediccionUsuario = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (mostrandoPresentacion) {
      return Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          ),
        ),

        child: Center(
          child: TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 1500),
            tween: Tween(begin: 0.7, end: 1.0),
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.scale(scale: value, child: child),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomPaint(
                  size: const Size(180, 180),
                  painter: DibujanteLlamitaCool(),
                ),

                const SizedBox(height: 25),

                const Text(
                  "AlaSuerte",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "La suerte te acompaña",
                  style: TextStyle(fontSize: 18, color: Colors.grey.shade300),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A0F0D),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFFE67E22).withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE67E22).withValues(alpha: 0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Text(
                  (girandoIzquierdo || girandoDerecho)
                      ? "🎲 ¡Los dados estan rodando en la mesa!..."
                      : (dadoIzquierdo == null && dadoDerecho == null)
                      ? "Mesa lista. Escoge tu prediccion, lanza y ¡AlaSuerte! 🦙✨"
                      : "👀 ¡Dados detenidos! Esperando veredicto...",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFCBD5E1),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // LOGO CENTRAL DE LA LLAMITA
              if (dadoIzquierdo == null && dadoDerecho == null) ...[
                Container(
                  height: 220,
                  width: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF3E2723), Color(0xFF1A0F0D)],
                    ),
                    border: Border.all(
                      color: const Color(0xFFE67E22),
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.6),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                      BoxShadow(
                        color: const Color(0xFFE67E22).withValues(alpha: 0.25),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        top: 20,
                        child: CustomPaint(
                          size: const Size(120, 120),
                          painter: DibujanteLlamitaCool(),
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
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 3),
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
                ),
                const SizedBox(height: 25),
                const Text(
                  "HAGA SU PREDICCION",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFE67E22),
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => prediccionUsuario = 'menor'),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: prediccionUsuario == 'menor'
                              ? const Color(0xFF0891B2)
                              : const Color(0xFF1A0F0D),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: prediccionUsuario == 'menor'
                                ? const Color(0xFFF1C40F)
                                : const Color(0xFF792717),
                            width: 2,
                          ),
                          boxShadow: prediccionUsuario == 'menor'
                              ? [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFE67E22,
                                    ).withValues(alpha: 0.5),
                                    blurRadius: 12,
                                  ),
                                ]
                              : [],
                        ),
                        child: Text(
                          "💥 MENOR (1 - 6)",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: prediccionUsuario == 'menor'
                                ? Colors.white
                                : const Color(0xFFD5C4B1),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () => setState(() => prediccionUsuario = 'mayor'),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: prediccionUsuario == 'mayor'
                              ? const Color(0xFF2563EB)
                              : const Color(0xFF1A0F0D),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: prediccionUsuario == 'mayor'
                                ? const Color(0xFFF1C40F)
                                : const Color(0xFF06B6D4),
                            width: 2,
                          ),
                          boxShadow: prediccionUsuario == 'mayor'
                              ? [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFE67E22,
                                    ).withValues(alpha: 0.5),
                                    blurRadius: 12,
                                  ),
                                ]
                              : [],
                        ),
                        child: Text(
                          "👑 MAYOR (7 - 12)",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: prediccionUsuario == 'mayor'
                                ? Colors.white
                                : const Color(0xFFD5C4B1),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              if (dadoIzquierdo != null || dadoDerecho != null)
                const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (dadoIzquierdo != null)
                    ConstruirDadoVisual(
                      numero: dadoIzquierdo!,
                      estaGirando: girandoIzquierdo,
                    ),
                  if (dadoIzquierdo != null && dadoDerecho != null)
                    const SizedBox(width: 45),
                  if (dadoDerecho != null)
                    ConstruirDadoVisual(
                      numero: dadoDerecho!,
                      estaGirando: girandoDerecho,
                    ),
                ],
              ),
              const SizedBox(height: 45),

              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    if (!modoIndividual)
                      ElevatedButton.icon(
                        onPressed:
                            (girandoIzquierdo ||
                                girandoDerecho ||
                                (lanzadoIzquierdo && lanzadoDerecho))
                            ? null
                            : () => animarDado('ambos'),
                        icon: const Icon(
                          Icons.casino,
                          size: 26,
                          color: Colors.white,
                        ),

                        label: const Text('Lanzar Ambos Dados'),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE67E22),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey[800],
                          padding: const EdgeInsets.symmetric(
                            horizontal: 45,
                            vertical: 16,
                          ),
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                            side: const BorderSide(
                              color: Color(0xFFF1C40F),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed:
                              (girandoIzquierdo ||
                                  girandoDerecho ||
                                  lanzadoIzquierdo)
                              ? null
                              : () => animarDado('izq'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3E2723),
                            foregroundColor: const Color(0xFFE67E22),
                            disabledBackgroundColor: Colors.black.withValues(
                              alpha: 0.3,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: const BorderSide(
                                color: Color(0xFFE67E22),
                                width: 1,
                              ),
                            ),
                          ),
                          child: const Text(
                            '1er Dado 🎲',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 25),
                        ElevatedButton(
                          onPressed:
                              (girandoIzquierdo ||
                                  girandoDerecho ||
                                  lanzadoDerecho)
                              ? null
                              : () => animarDado('der'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3E2723),
                            foregroundColor: const Color(0xFFE67E22),
                            disabledBackgroundColor: Colors.black.withValues(
                              alpha: 0.3,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: const BorderSide(
                                color: Color(0xFFE67E22),
                                width: 1,
                              ),
                            ),
                          ),
                          child: const Text(
                            '2do Dado 🎲',
                            style: TextStyle(fontWeight: FontWeight.bold),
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

    // 1. OREJAS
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

    // 2. CABEZA Y CUELLO
    final cuerpoCabeza = Path()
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
    canvas.drawPath(cuerpoCabeza, pincelLlama);

    // 3. HOCICO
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

    // Detalle hocico
    final pincelDetalles = Paint()
      ..color = const Color(0xFF792717)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(size.width * 0.46, size.height * 0.50),
      Offset(size.width * 0.54, size.height * 0.50),
      pincelDetalles,
    );

    // 4. LENTES DE SOL
    final RRect lenteIzquierdo = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.31,
        size.height * 0.30,
        size.width * 0.17,
        size.height * 0.11,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(lenteIzquierdo, pincelLentes);
    canvas.drawRRect(lenteIzquierdo, pincelMarcoLentes);

    final RRect lenteDerecho = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.52,
        size.height * 0.30,
        size.width * 0.17,
        size.height * 0.11,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(lenteDerecho, pincelLentes);
    canvas.drawRRect(lenteDerecho, pincelMarcoLentes);

    canvas.drawLine(
      Offset(size.width * 0.48, size.height * 0.34),
      Offset(size.width * 0.52, size.height * 0.34),
      pincelMarcoLentes,
    );

    // 5. TEXTIL ACENTO (Sin eñes ni caracteres especiales)
    final pincelTextil = Paint()
      ..color = const Color(0xFFD47A22)
      ..style = PaintingStyle.fill;

    final bufandaCamino = Path()
      ..moveTo(size.width * 0.34, size.height * 0.74)
      ..lineTo(size.width * 0.66, size.height * 0.74)
      ..lineTo(size.width * 0.61, size.height * 0.88)
      ..lineTo(size.width * 0.39, size.height * 0.88)
      ..close();
    canvas.drawPath(bufandaCamino, pincelTextil);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ConstruirDadoVisual extends StatefulWidget {
  final int numero;
  final bool estaGirando;

  const ConstruirDadoVisual({
    super.key,
    required this.numero,
    required this.estaGirando,
  });

  @override
  State<ConstruirDadoVisual> createState() => _ConstruirDadoVisualState();
}

class _ConstruirDadoVisualState extends State<ConstruirDadoVisual>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    if (widget.estaGirando) controller.repeat();
  }

  @override
  void didUpdateWidget(covariant ConstruirDadoVisual oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.estaGirando) {
      if (!controller.isAnimating) controller.repeat();
    } else {
      controller.stop();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget punto() => Container(
    width: 14,
    height: 14,
    decoration: const BoxDecoration(
      color: Color(0xFF0F172A),
      shape: BoxShape.circle,
    ),
  );

  Widget caraDado(int numero) {
    List<Widget> puntos = [];
    switch (numero) {
      case 1:
        puntos = [Center(child: punto())];
        break;
      case 2:
        puntos = [
          Align(alignment: Alignment.topLeft, child: punto()),
          Align(alignment: Alignment.bottomRight, child: punto()),
        ];
        break;
      case 3:
        puntos = [
          Align(alignment: Alignment.topLeft, child: punto()),
          Center(child: punto()),
          Align(alignment: Alignment.bottomRight, child: punto()),
        ];
        break;
      case 4:
        puntos = [
          Align(alignment: Alignment.topLeft, child: punto()),
          Align(alignment: Alignment.topRight, child: punto()),
          Align(alignment: Alignment.bottomLeft, child: punto()),
          Align(alignment: Alignment.bottomRight, child: punto()),
        ];
        break;
      case 5:
        puntos = [
          Align(alignment: Alignment.topLeft, child: punto()),
          Align(alignment: Alignment.topRight, child: punto()),
          Center(child: punto()),
          Align(alignment: Alignment.bottomLeft, child: punto()),
          Align(alignment: Alignment.bottomRight, child: punto()),
        ];
        break;
      case 6:
        puntos = [
          Align(alignment: Alignment.topLeft, child: punto()),
          Align(alignment: Alignment.centerLeft, child: punto()),
          Align(alignment: Alignment.bottomLeft, child: punto()),
          Align(alignment: Alignment.topRight, child: punto()),
          Align(alignment: Alignment.centerRight, child: punto()),
          Align(alignment: Alignment.bottomRight, child: punto()),
        ];
        break;
    }

    return Container(
      width: 110,
      height: 110,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF1C40F), width: 2.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE67E22).withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Stack(children: puntos),
    );
  }

  Widget cara(Widget child, Matrix4 transformacion) {
    return Transform(
      alignment: Alignment.center,
      transform: transformacion,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        if (!widget.estaGirando) {
          return SizedBox(
            width: 120,
            height: 120,
            child: Center(child: caraDado(widget.numero)),
          );
        }

        final rotacion = Matrix4.identity()
          ..setEntry(3, 2, 0.0015)
          ..rotateX(controller.value * math.pi * 4)
          ..rotateY(controller.value * math.pi * 3)
          ..rotateZ(controller.value * math.pi * 1.5);

        return Transform(
          alignment: Alignment.center,
          transform: rotacion,
          child: SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              children: [
                cara(
                  caraDado(1),
                  Matrix4.identity()..translate(0.0, 0.0, 55.0),
                ),
                cara(
                  caraDado(6),
                  Matrix4.identity()
                    ..rotateY(math.pi)
                    ..translate(0.0, 0.0, 55.0),
                ),
                cara(
                  caraDado(2),
                  Matrix4.identity()
                    ..rotateY(math.pi / 2)
                    ..translate(0.0, 0.0, 55.0),
                ),
                cara(
                  caraDado(5),
                  Matrix4.identity()
                    ..rotateY(-math.pi / 2)
                    ..translate(0.0, 0.0, 55.0),
                ),
                cara(
                  caraDado(3),
                  Matrix4.identity()
                    ..rotateX(-math.pi / 2)
                    ..translate(0.0, 0.0, 55.0),
                ),
                cara(
                  caraDado(4),
                  Matrix4.identity()
                    ..rotateX(math.pi / 2)
                    ..translate(0.0, 0.0, 55.0),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
