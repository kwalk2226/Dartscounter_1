import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class ScoreKeyboard extends StatelessWidget {
  final Function(int) onNumber;
  final VoidCallback onSubmit;
  final String input;
  final bool useSingleDartMode;
  final VoidCallback onToggleMode;

  const ScoreKeyboard({
    super.key,
    required this.onNumber,
    required this.onSubmit,
    required this.input,
    required this.useSingleDartMode,
    required this.onToggleMode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔝 INPUT BAR
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              // Change Mode
              IconButton(
                onPressed: onToggleMode,
                icon: Icon(
                  useSingleDartMode ? Icons.looks_one : Icons.looks_3,
                  color: const Color.fromARGB(255, 217, 181, 139),
                ),
              ),

              Expanded(
                child: Text(
                  input.isEmpty ? "Enter a score" : input,
                  style: const TextStyle(fontSize: 18),
                ),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 142, 89),
                  foregroundColor: Colors.white,
                ),
                onPressed: onSubmit,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // KEYPAD
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                childAspectRatio: constraints.maxWidth / (constraints.maxHeight / 1.5),
                children: [
                  for (int i = 1; i <= 9; i++)
                    _keyButton("$i", () => onNumber(i)),

                  _keyButton(
                    "",
                    () => onNumber(-1),
                    icon: Icons.backspace,
                  ),

                  _keyButton("0", () => onNumber(0)),

                  _keyButton("", () => onNumber(-2), icon: Icons.undo_outlined),

                  const SizedBox(),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

Widget _keyButton(String text, VoidCallback onTap, {IconData? icon}) {
  return Padding(
    padding: const EdgeInsets.all(3),
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: Colors.grey[300],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: icon != null
            ? Icon(icon, color: Colors.black)
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
      ),
    ),
  );
}

/// Die Player-Box beschränkt das Konfetti über Clip.hardEdge strikt auf das eigene Innere.
Widget playerBox(
  String name,
  String value,
  String legs,
  String sets,
  String avg,
  String lastScore,
  String dartsThrown,
  Color color, {
  ConfettiController? confettiController,
}) {
  return Container(
    clipBehavior: Clip.hardEdge, // Schneidet Partikel außerhalb der Box hart ab
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        // Inhalt der Box
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 50,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Spacer(),
                  SizedBox(
                    height: 50,
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            width: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black),
                            ),
                            child: Text(
                              sets,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            width: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black),
                            ),
                            child: Text(
                              legs,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("3-dart avg.", style: TextStyle(color: Colors.black)),
                  const Spacer(),
                  Text(avg),
                ],
              ),
              const SizedBox(height: 3),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Last score", style: TextStyle(color: Colors.black)),
                  const Spacer(),
                  Text(lastScore),
                ],
              ),
              const SizedBox(height: 3),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Darts thrown", style: TextStyle(color: Colors.black)),
                  const Spacer(),
                  Text(dartsThrown),
                ],
              ),
            ],
          ),
        ),

        // Einmalige Explosion: Tritt nur in Aktion, wenn der jeweilige Controller startet
        if (confettiController != null)
          Positioned(
            bottom: -2, 
            child: IgnorePointer(
              child: ConfettiWidget(
                confettiController: confettiController,
                blastDirectionality: BlastDirectionality.directional,
                blastDirection: -1.57, // Senkrecht nach oben
                emissionFrequency: 1.0, // Kein dauerhaftes Nachschießen
                numberOfParticles: 80,  // Massiver Schuss auf einmal
                gravity: 0.4,          // Sinkt zügig nach unten ab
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

// Double in Validierung
final List<int> invalidDoubleInScores = [
  0, 1, 159, 162, 163, 165, 166, 168, 169, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180,
];

void showInvalidScoreSnackbar(BuildContext context, int score) {
  if (invalidDoubleInScores.contains(score)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$score is impossible'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.orangeAccent,
      ),
    );
  }
}

// Double out Validierung
final List<int> invalidCheckoutStates = [
  1, 159, 162, 163, 165, 166, 168, 169, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180,
];

void showInvalidCheckoutStates(BuildContext context, int score) {
  if (invalidDoubleInScores.contains(score)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$score is impossible'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.orangeAccent,
      ),
    );
  }
}