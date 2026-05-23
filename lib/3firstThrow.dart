import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '6elements_firstThrow.dart';
import '2start_screen.dart';

class FirstThrow extends StatefulWidget {
  final String player1;
  final String player2;
  final String matchInfo;
  final String startnumber;
  final String bestOrFirst;
  final String legsOrSets;
  final int counter;
  final String checkoutIn;
  final String checkoutOut;

  const FirstThrow({
    super.key,
    required this.player1,
    required this.player2,
    required this.matchInfo,
    required this.startnumber,
    required this.bestOrFirst,
    required this.legsOrSets,
    required this.counter,
    required this.checkoutIn,
    required this.checkoutOut,
  });

  @override
  State<FirstThrow> createState() => _FirstThrowState();
}

class _FirstThrowState extends State<FirstThrow> {
  Offset? p1;
  Offset? p2;

  Offset? previewP1;
  Offset? previewP2;

  static const double mmPerPx = 340 / 125;
  Offset get _center => const Offset(125, 125);

  double _distancePx(Offset p) => (p - _center).distance;
  double _toMm(double px) => px * mmPerPx;

  String _format(double mm) {
    if (mm <= 10) return "BULL";
    if (mm <= 20) return "S-BULL";
    return "${mm.toStringAsFixed(1)} mm";
  }

  final Color bg = const Color(0xFFF6EFE7);

  // Controller für die explosive Konfetti-Animation pro Spielerbox
  late ConfettiController _p1ConfettiController;
  late ConfettiController _p2ConfettiController;

  @override
  void initState() {
    super.initState();
    _p1ConfettiController = ConfettiController(duration: const Duration(seconds: 4));
    _p2ConfettiController = ConfettiController(duration: const Duration(seconds: 4));
  }

  @override
  void dispose() {
    _p1ConfettiController.dispose();
    _p2ConfettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String starter = "";

    if (p1 != null && p2 != null) {
      final d1 = _toMm(_distancePx(p1!));
      final d2 = _toMm(_distancePx(p2!));
      starter = d1 < d2 ? widget.player1 : widget.player2;
    }

    final d1 = p1 != null ? _toMm(_distancePx(p1!)) : null;
    final d2 = p2 != null ? _toMm(_distancePx(p2!)) : null;

    final previewD1 =
        previewP1 != null ? _toMm(_distancePx(previewP1!)) : null;

    final previewD2 =
        previewP2 != null ? _toMm(_distancePx(previewP2!)) : null;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  /// HEADER (NO WHITE CARD)
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const StartScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "BACK",
                            style: TextStyle(
                              color: Color(0xFFFF4F93),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [
                            Color(0xFFFF4F93),
                            Color(0xFFFF7A59),
                          ],
                        ).createShader(bounds),
                        child: const Text(
                          "WHO THROWS FIRST?",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// PLAYER BOXES (Mit integrierten Confetti-Controllern)
                  Row(
                    children: [
                      Expanded(
                        child: _playerBox(
                          widget.player1,
                          p1 != null
                              ? _format(d1!)
                              : previewD1 != null
                                  ? _format(previewD1)
                                  : "-",
                          const Color(0xFFFF4F93),
                          confettiController: _p1ConfettiController,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: _playerBox(
                          widget.player2,
                          p2 != null
                              ? _format(d2!)
                              : previewD2 != null
                                  ? _format(previewD2)
                                  : "-",
                          const Color(0xFFFF7A59),
                          confettiController: _p2ConfettiController,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    "THROW AT THE BULL AND MARK IT!",
                    style: TextStyle(
                      color: Color(0xFFFF7A59),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// DARTBOARD
                  SetPoint(
                    playerColors: const [
                      Color(0xFFFF4F93),
                      Color(0xFFFF7A59),
                      Color(0xFFFF3B30),
                    ],
                    matchInfo: widget.matchInfo,
                    player1: widget.player1,
                    player2: widget.player2,
                    startnumber: widget.startnumber,
                    starter: starter,
                    bestOrFirst: widget.bestOrFirst,
                    legsOrSets: widget.legsOrSets,
                    counter: widget.counter,
                    checkoutIn: widget.checkoutIn,
                    checkoutOut: widget.checkoutOut,
                    onPreview: (p, player) {
                      setState(() {
                        if (player == 0) {
                          previewP1 = p;
                        } else {
                          previewP2 = p;
                        }
                      });
                    },
                    onResult: (a, b) {
                      setState(() {
                        p1 = a;
                        p2 = b;
                        previewP1 = null;
                        previewP2 = null;

                        // Ausrechnen, wer näher dran ist und die Konfetti-Explosion zünden
                        final dist1 = _toMm(_distancePx(p1!));
                        final dist2 = _toMm(_distancePx(p2!));

                        if (dist1 < dist2) {
                          _p1ConfettiController.play();
                        } else {
                          _p2ConfettiController.play();
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _playerBox(
    String name,
    String value,
    Color color, {
    ConfettiController? confettiController,
  }) {
    return Container(
      clipBehavior: Clip.hardEdge, // Hält das Konfetti strikt in der Box gefangen
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.18),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Inhalt der PlayerBox
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Explosions-Effekt (isoliert in der jeweiligen Karte)
          if (confettiController != null)
            Positioned(
              bottom: -2,
              child: IgnorePointer(
                child: ConfettiWidget(
                  confettiController: confettiController,
                  blastDirectionality: BlastDirectionality.directional,
                  blastDirection: -1.57, // Senkrecht nach oben schießen
                  emissionFrequency: 1.0, // Kein dauerhaftes Nachschießen
                  numberOfParticles: 80,  // Alle 80 Partikel auf einmal abfeuern
                  gravity: 0.4,          // Lässt Partikel zügig nach unten sinken
                  maxBlastForce: 6.5,
                  minBlastForce: 2.0,
                  minimumSize: const Size(3, 3),
                  maximumSize: const Size(6, 6),
                  colors: const [
                    Colors.green,
                    Colors.blue,
                    Colors.pink,
                    Colors.orange,
                    Colors.purple,
                    Colors.red,
                    Colors.yellow,
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}