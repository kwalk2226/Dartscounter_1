// 8threeDartMode.dart

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:dartscounter/9elements_threeDartMode.dart';
import 'package:dartscounter/7elements_gamescreen.dart';
import 'package:dartscounter/2start_screen.dart';

class ThreeDartModeScreen extends StatefulWidget {
  final String player1;
  final String player2;

  final int p1Score;
  final int p2Score;

  final int p1legs;
  final int p2legs;

  final double p1Avg;
  final double p2Avg;

  final int p1lastThrow;
  final int p2lastThrow;

  final int p1DartsThrown;
  final int p2DartsThrown;

  final String currentPlayer;

  final String bestOrFirst;
  final int counter;
  final String legsOrSets;

  final String startnumber;
  final String checkoutIn;
  final String checkoutOut;

  const ThreeDartModeScreen({
    super.key,
    required this.player1,
    required this.player2,
    required this.p1Score,
    required this.p2Score,
    required this.p1legs,
    required this.p2legs,
    required this.p1Avg,
    required this.p2Avg,
    required this.p1lastThrow,
    required this.p2lastThrow,
    required this.p1DartsThrown,
    required this.p2DartsThrown,
    required this.currentPlayer,
    required this.bestOrFirst,
    required this.counter,
    required this.legsOrSets,
    required this.startnumber,
    required this.checkoutIn,
    required this.checkoutOut,
  });

  @override
  State<ThreeDartModeScreen> createState() => _ThreeDartModeScreenState();
}

class _ThreeDartModeScreenState extends State<ThreeDartModeScreen> {
  late int p1Score;
  late int p2Score;

  late int p1legs;
  late int p2legs;

  late double p1Avg;
  late double p2Avg;

  late int p1lastThrow;
  late int p2lastThrow;

  late int p1DartsThrown;
  late int p2DartsThrown;

  late String currentPlayer;

  int p1GesScore = 0;
  int p2GesScore = 0;

  int p1ThrowCounter = 0;
  int p2ThrowCounter = 0;

  bool p1In = false;
  bool p2In = false;

  bool matchFinished = false;

  late ConfettiController _confettiController;

  List<Map<String, dynamic>> dartInputs = [];

  List<String> get inputs => dartInputs.map((e) => e["value"].toString()).toList();

  String selectedMultiplier = "single";

  final List<Map<String, dynamic>> undoStack = [];

  final Color bg = const Color(0xFFF6EFE7);

  @override
  void initState() {
    super.initState();
    p1Score = widget.p1Score;
    p2Score = widget.p2Score;
    p1legs = widget.p1legs;
    p2legs = widget.p2legs;
    p1Avg = widget.p1Avg;
    p2Avg = widget.p2Avg;
    p1lastThrow = widget.p1lastThrow;
    p2lastThrow = widget.p2lastThrow;
    p1DartsThrown = widget.p1DartsThrown;
    p2DartsThrown = widget.p2DartsThrown;
    currentPlayer = widget.currentPlayer;
    
    p1ThrowCounter = (p1DartsThrown / 3).round();
    p2ThrowCounter = (p2DartsThrown / 3).round();
    p1GesScore = (p1Avg * p1ThrowCounter).round();
    p2GesScore = (p2Avg * p2ThrowCounter).round();

    int totalStart = int.tryParse(widget.startnumber) ?? 501;
    if (p1Score < totalStart) p1In = true;
    if (p2Score < totalStart) p2In = true;

    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void saveState() {
    undoStack.add({
      "p1Score": p1Score,
      "p2Score": p2Score,
      "p1legs": p1legs,
      "p2legs": p2legs,
      "p1Avg": p1Avg,
      "p2Avg": p2Avg,
      "p1lastThrow": p1lastThrow,
      "p2lastThrow": p2lastThrow,
      "p1DartsThrown": p1DartsThrown,
      "p2DartsThrown": p2DartsThrown,
      "p1GesScore": p1GesScore,
      "p2GesScore": p2GesScore,
      "p1ThrowCounter": p1ThrowCounter,
      "p2ThrowCounter": p2ThrowCounter,
      "currentPlayer": currentPlayer,
      "p1In": p1In,
      "p2In": p2In,
      "matchFinished": matchFinished,
    });
  }

  void undo() {
    if (undoStack.isEmpty) return;
    final last = undoStack.removeLast();
    setState(() {
      p1Score = last["p1Score"];
      p2Score = last["p2Score"];
      p1legs = last["p1legs"];
      p2legs = last["p2legs"];
      p1Avg = last["p1Avg"];
      p2Avg = last["p2Avg"];
      p1lastThrow = last["p1lastThrow"];
      p2lastThrow = last["p2lastThrow"];
      p1DartsThrown = last["p1DartsThrown"];
      p2DartsThrown = last["p2DartsThrown"];
      p1GesScore = last["p1GesScore"];
      p2GesScore = last["p2GesScore"];
      p1ThrowCounter = last["p1ThrowCounter"];
      p2ThrowCounter = last["p2ThrowCounter"];
      currentPlayer = last["currentPlayer"];
      p1In = last["p1In"];
      p2In = last["p2In"];
      matchFinished = last["matchFinished"];
      dartInputs.clear();
      selectedMultiplier = "single";
    });
  }

  void addScore(int value, String multiplier) {
    if (dartInputs.length >= 3) return;
    setState(() {
      dartInputs.add({"value": value, "multiplier": multiplier});
    });
  }

  void removeLast() {
    if (dartInputs.isEmpty) return;
    setState(() {
      dartInputs.removeLast();
    });
  }

  void submit() {
    if (dartInputs.isEmpty || matchFinished) return;

    final total = dartInputs.fold<int>(0, (sum, item) => sum + (item["value"] as int));
    final isDoubleIn = widget.checkoutIn.trim().toLowerCase() == "double in";
    final isDoubleOut = widget.checkoutOut.trim().toLowerCase() == "double out";

    final lastDartMultiplier = dartInputs.last["multiplier"] ?? "single";
    final firstDartMultiplier = dartInputs.first["multiplier"] ?? "single";

    saveState();

    setState(() {
      if (currentPlayer == "P1") {
        final oldScore = p1Score;
        final newScore = oldScore - total;

        if (isDoubleIn && !p1In) {
          if (firstDartMultiplier != "double") {
            p1lastThrow = 0;
            p1ThrowCounter++;
            p1DartsThrown += 3;
            p1Avg = p1ThrowCounter > 0 ? p1GesScore / p1ThrowCounter : 0;
            currentPlayer = "P2";
            dartInputs.clear();
            selectedMultiplier = "single";
            return;
          }
          p1In = true;
        }

        bool isBust = false;
        if (newScore < 0) {
          isBust = true;
        } else if (isDoubleOut && newScore == 1) {
          isBust = true;
        } else if (isDoubleOut && newScore == 0 && lastDartMultiplier != "double") {
          isBust = true;
        }

        if (isBust) {
          p1lastThrow = 0;
          p1ThrowCounter++;
          p1DartsThrown += 3;
          p1Avg = p1ThrowCounter > 0 ? p1GesScore / p1ThrowCounter : 0;
          currentPlayer = "P2";
          dartInputs.clear();
          selectedMultiplier = "single";
          return;
        }

        p1lastThrow = total;
        p1GesScore += total;
        p1ThrowCounter++;
        p1Avg = p1GesScore / p1ThrowCounter;
        p1DartsThrown += 3;

        if (newScore == 0) {
          p1legs++;

          p1Score = int.parse(widget.startnumber);
          p2Score = int.parse(widget.startnumber);
          p1DartsThrown = 0;
          p2DartsThrown = 0;
          p1In = false;
          p2In = false;
          
          currentPlayer = "P2"; 

          if (p1legs >= widget.counter) {
            matchFinished = true;
            _confettiController.play();

            Future.delayed(const Duration(seconds: 5), () {
              if (!mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const StartScreen()),
              );
            });
          }
        } else {
          p1Score = newScore;
          currentPlayer = "P2";
        }

      } else {
        final oldScore = p2Score;
        final newScore = oldScore - total;

        if (isDoubleIn && !p2In) {
          if (firstDartMultiplier != "double") {
            p2lastThrow = 0;
            p2ThrowCounter++;
            p2DartsThrown += 3;
            p2Avg = p2ThrowCounter > 0 ? p2GesScore / p2ThrowCounter : 0;
            currentPlayer = "P1";
            dartInputs.clear();
            selectedMultiplier = "single";
            return;
          }
          p2In = true;
        }

        bool isBust = false;
        if (newScore < 0) {
          isBust = true;
        } else if (isDoubleOut && newScore == 1) {
          isBust = true;
        } else if (isDoubleOut && newScore == 0 && lastDartMultiplier != "double") {
          isBust = true;
        }

        if (isBust) {
          p2lastThrow = 0;
          p2ThrowCounter++;
          p2DartsThrown += 3;
          p2Avg = p2ThrowCounter > 0 ? p2GesScore / p2ThrowCounter : 0;
          currentPlayer = "P1";
          dartInputs.clear();
          selectedMultiplier = "single";
          return;
        }

        p2lastThrow = total;
        p2GesScore += total;
        p2ThrowCounter++;
        p2Avg = p2GesScore / p2ThrowCounter;
        p2DartsThrown += 3;

        if (newScore == 0) {
          p2legs++;

          p1Score = int.parse(widget.startnumber);
          p2Score = int.parse(widget.startnumber);
          p1DartsThrown = 0;
          p2DartsThrown = 0;
          p1In = false;
          p2In = false;
          
          currentPlayer = "P1";

          if (p2legs >= widget.counter) {
            matchFinished = true;
            _confettiController.play();

            Future.delayed(const Duration(seconds: 5), () {
              if (!mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const StartScreen()),
              );
            });
          }
        } else {
          p2Score = newScore;
          currentPlayer = "P1";
        }
      }

      dartInputs.clear();
      selectedMultiplier = "single";
    });
  }

  void toggleMode() {
    Navigator.pop(context, {
      "p1Score": p1Score,
      "p2Score": p2Score,
      "p1legs": p1legs,
      "p2legs": p2legs,
      "p1Avg": p1Avg,
      "p2Avg": p2Avg,
      "p1lastThrow": p1lastThrow,
      "p2lastThrow": p2lastThrow,
      "p1DartsThrown": p1DartsThrown,
      "p2DartsThrown": p2DartsThrown,
      "currentPlayer": currentPlayer,
      "p1GesScore": p1GesScore,
      "p2GesScore": p2GesScore,
      "p1ThrowCounter": p1ThrowCounter,
      "p2ThrowCounter": p2ThrowCounter,
      "p1In": p1In,
      "p2In": p2In,
      "matchFinished": matchFinished,
    });
  }

  Widget liveMatchCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Color(0xFFFF4F93), Color(0xFFFF7A59)],
        ).createShader(bounds),
        child: Text(
          "${widget.bestOrFirst} to ${widget.counter} ${widget.legsOrSets}",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget throwingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Center(
        child: Text(
          currentPlayer == "P1"
              ? "${widget.player1} is throwing"
              : "${widget.player2} is throwing",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF5E4B47),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      liveMatchCard(),
                      const SizedBox(height: 16),
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: playerBox(
                                  widget.player1,
                                  p1Score.toString(),
                                  p1legs.toString(),
                                  "0",
                                  p1Avg.toStringAsFixed(2),
                                  p1lastThrow.toString(),
                                  p1DartsThrown.toString(),
                                  const Color(0xFFFF4F93),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: playerBox(
                                  widget.player2,
                                  p2Score.toString(),
                                  p2legs.toString(),
                                  "0",
                                  p2Avg.toStringAsFixed(2),
                                  p2lastThrow.toString(),
                                  p2DartsThrown.toString(),
                                  const Color(0xFFFF7A59),
                                ),
                              ),
                            ],
                          ),
                          ConfettiWidget(
                            confettiController: _confettiController,
                            blastDirection: -pi / 2,
                            blastDirectionality: BlastDirectionality.directional,
                            emissionFrequency: 0.05,
                            numberOfParticles: 20,
                            shouldLoop: false,
                            colors: const [Colors.green, Colors.blue, Colors.pink, Colors.orange],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      throwingCard(),
                      const Spacer(),
                      ThreeDartInputBar(
                        inputs: inputs,
                        onSubmit: submit,
                        onToggleMode: toggleMode,
                        selectedMultiplier: selectedMultiplier,
                        onKey: (String key) {
                          if (key == "single" || key == "double" || key == "treble") {
                            setState(() {
                              selectedMultiplier = key;
                            });
                            return;
                          }

                          if (key == "back") {
                            removeLast();
                            return;
                          }

                          if (key == "undo") {
                            undo();
                            return;
                          }

                          final n = int.tryParse(key);
                          if (n != null) {
                            int value = n;
                            String currentMult = selectedMultiplier;

                            if (selectedMultiplier == "double") {
                              value = n * 2;
                            }
                            if (selectedMultiplier == "treble") {
                              value = n * 3;
                            }

                            addScore(value, currentMult);

                            setState(() {
                              selectedMultiplier = "single";
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}