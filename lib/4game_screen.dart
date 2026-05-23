/// 4game_screen.dart

import 'package:flutter/material.dart';
import 'package:dartscounter/7elements_gamescreen.dart';
import 'package:dartscounter/2start_screen.dart';
import 'package:dartscounter/8threeDartMode.dart';
import 'package:confetti/confetti.dart';

class GameScreen extends StatefulWidget {
  final String matchInfo;
  final String player1;
  final String player2;
  final String startnumber;
  final String starter;
  final String bestOrFirst;
  final String legsOrSets;
  final int counter;
  final String checkoutIn;
  final String checkoutOut;

  const GameScreen({
    super.key,
    required this.matchInfo,
    required this.player1,
    required this.player2,
    required this.startnumber,
    required this.starter,
    required this.bestOrFirst,
    required this.legsOrSets,
    required this.counter,
    required this.checkoutIn,
    required this.checkoutOut,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late int p1Score;
  late int p2Score;

  int p1legs = 0;
  int p2legs = 0;

  double p1Avg = 0;
  double p2Avg = 0;
  int p1ThrowCounter = 0;
  int p2ThrowCounter = 0;
  int p1GesScore = 0;
  int p2GesScore = 0;

  int p1lastThrow = 0;
  int p2lastThrow = 0;

  int p1DartsThrown = 0;
  int p2DartsThrown = 0;

  bool matchFinished = false;

  String currentPlayer = "P1";
  String input = "";

  int lastScore1 = 0;
  int lastScore2 = 0;

  bool p1In = false;
  bool p2In = false;

  List<Map<String, dynamic>> undoStack = [];
  bool useSingleDartMode = true;

  final Color bg = const Color(0xFFF6EFE7);

  // Unabhängige Controller stellen sicher, dass es nur beim Sieger explodiert
  late ConfettiController _p1ConfettiController;
  late ConfettiController _p2ConfettiController;

  @override
  void initState() {
    super.initState();
    p1Score = int.parse(widget.startnumber);
    p2Score = int.parse(widget.startnumber);

    currentPlayer = widget.starter;

    _p1ConfettiController = ConfettiController(duration: const Duration(seconds: 4));
    _p2ConfettiController = ConfettiController(duration: const Duration(seconds: 4));
  }

  @override
  void dispose() {
    _p1ConfettiController.dispose();
    _p2ConfettiController.dispose();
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
      "p1ThrowCounter": p1ThrowCounter,
      "p2ThrowCounter": p2ThrowCounter,
      "p1GesScore": p1GesScore,
      "p2GesScore": p2GesScore,
      "p1lastThrow": p1lastThrow,
      "p2lastThrow": p2lastThrow,
      "p1DartsThrown": p1DartsThrown,
      "p2DartsThrown": p2DartsThrown,
      "currentPlayer": currentPlayer,
      "input": input,
      "p1In": p1In,
      "p2In": p2In,
    });
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).size.height * 0.35;

    return Scaffold(
      backgroundColor: bg,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  /// HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 18,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      children: [
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFFFF4F93), Color(0xFFFF7A59)],
                          ).createShader(bounds),
                          child: Text(
                            "${widget.bestOrFirst} to ${widget.counter} ${widget.legsOrSets}",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// PLAYER CARDS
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
                          confettiController: _p1ConfettiController,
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
                          confettiController: _p2ConfettiController,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// CURRENT PLAYER INFO
                  if (!matchFinished)
                    Container(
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
                    ),

                  const Spacer(),

                  /// KEYBOARD
                  SizedBox(
                    height: keyboardHeight,
                    child: ScoreKeyboard(
                      input: input,
                      useSingleDartMode: useSingleDartMode,
                      onToggleMode: () async {
                        setState(() {
                          useSingleDartMode = !useSingleDartMode;
                        });

                        if (useSingleDartMode == false) {
                          final Map<String, dynamic>? updatedData = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ThreeDartModeScreen(
                                player1: widget.player1,
                                player2: widget.player2,
                                p1Score: p1Score,
                                p2Score: p2Score,
                                p1legs: p1legs,
                                p2legs: p2legs,
                                p1Avg: p1Avg,
                                p2Avg: p2Avg,
                                p1lastThrow: p1lastThrow,
                                p2lastThrow: p2lastThrow,
                                p1DartsThrown: p1DartsThrown,
                                p2DartsThrown: p2DartsThrown,
                                currentPlayer: currentPlayer,
                                bestOrFirst: widget.bestOrFirst,
                                counter: widget.counter,
                                legsOrSets: widget.legsOrSets,
                                startnumber: widget.startnumber,
                                checkoutIn: widget.checkoutIn,
                                checkoutOut: widget.checkoutOut,
                              ),
                            ),
                          );

                          if (updatedData != null && mounted) {
                            setState(() {
                              p1Score = updatedData["p1Score"];
                              p2Score = updatedData["p2Score"];
                              p1legs = updatedData["p1legs"];
                              p2legs = updatedData["p2legs"];
                              p1Avg = updatedData["p1Avg"];
                              p2Avg = updatedData["p2Avg"];
                              p1lastThrow = updatedData["p1lastThrow"];
                              p2lastThrow = updatedData["p2lastThrow"];
                              p1DartsThrown = updatedData["p1DartsThrown"];
                              p2DartsThrown = updatedData["p2DartsThrown"];
                              currentPlayer = updatedData["currentPlayer"];
                              p1In = updatedData["p1In"] ?? p1In;
                              p2In = updatedData["p2In"] ?? p2In;
                              p1GesScore = updatedData["p1GesScore"] ?? p1GesScore;
                              p2GesScore = updatedData["p2GesScore"] ?? p2GesScore;
                              p1ThrowCounter = updatedData["p1ThrowCounter"] ?? p1ThrowCounter;
                              p2ThrowCounter = updatedData["p2ThrowCounter"] ?? p2ThrowCounter;
                              
                              useSingleDartMode = true; 
                            });
                          } else {
                            setState(() {
                              useSingleDartMode = true;
                            });
                          }
                        }
                      },
                      onNumber: (n) {
                        setState(() {
                          if (n == -1) {
                            if (input.isNotEmpty) {
                              input = input.substring(0, input.length - 1);
                            }
                          } 
                          else if (n == -2) {
                            if (undoStack.isEmpty) return;
                            final last = undoStack.removeLast();
                            p1Score = last["p1Score"];
                            p2Score = last["p2Score"];
                            p1legs = last["p1legs"];
                            p2legs = last["p2legs"];
                            p1Avg = last["p1Avg"];
                            p2Avg = last["p2Avg"];
                            p1ThrowCounter = last["p1ThrowCounter"];
                            p2ThrowCounter = last["p2ThrowCounter"];
                            p1GesScore = last["p1GesScore"];
                            p2GesScore = last["p2GesScore"];
                            p1lastThrow = last["p1lastThrow"];
                            p2lastThrow = last["p2lastThrow"];
                            p1DartsThrown = last["p1DartsThrown"];
                            p2DartsThrown = last["p2DartsThrown"];
                            currentPlayer = last["currentPlayer"];
                            input = last["input"];
                            p1In = last["p1In"];
                            p2In = last["p2In"];
                            return;
                          }
                          else {
                            String newInput = input + n.toString();
                            if ((int.tryParse(newInput) ?? 0) <= 180) {
                              input = newInput;
                            }
                          }
                        });
                      },
                      onSubmit: () {
                        if (matchFinished) return;

                        final score = int.tryParse(input) ?? 0;
                        final isDoubleIn = widget.checkoutIn.trim().toLowerCase() == "double in";
                        final isInvalidDoubleIn = invalidDoubleInScores.contains(score);
                        final playerIsP1 = currentPlayer == "P1";
                        final playerIn = playerIsP1 ? p1In : p2In;

                        if (isDoubleIn && !playerIn && isInvalidDoubleIn) {
                          showInvalidScoreSnackbar(context, score);
                          setState(() {
                            input = "";
                            if (currentPlayer == "P1") p1lastThrow = 0; else p2lastThrow = 0;
                            currentPlayer = playerIsP1 ? "P2" : "P1";
                          });
                          return;
                        }

                        if (isDoubleIn && !playerIn && !isInvalidDoubleIn) {
                          if (currentPlayer == "P1") p1In = true; else p2In = true;
                        }

                        final isDoubleOut = widget.checkoutOut.trim().toLowerCase() == "double out";
                        final remainingScore = currentPlayer == "P1" ? p1Score : p2Score;
                        final newScore = remainingScore - score;

                        if (isDoubleOut && remainingScore > 0 && remainingScore <= 180 && invalidCheckoutStates.contains(remainingScore)) {
                          showInvalidCheckoutStates(context, score);
                          setState(() {
                            input = "";
                            if (currentPlayer == "P1") {
                              p1lastThrow = 0; p1ThrowCounter++; p1DartsThrown += 3; p1Avg = p1GesScore / p1ThrowCounter;
                            } else {
                              p2lastThrow = 0; p2ThrowCounter++; p2DartsThrown += 3; p2Avg = p2GesScore / p2ThrowCounter;
                            }
                            currentPlayer = currentPlayer == "P1" ? "P2" : "P1";
                          });
                          return;
                        } else if (isDoubleOut && newScore == 1) {
                          showInvalidCheckoutStates(context, score);
                          setState(() {
                            input = "";
                            if (currentPlayer == "P1") {
                              p1lastThrow = 0; p1ThrowCounter++; p1DartsThrown += 3; p1Avg = p1GesScore / p1ThrowCounter;
                            } else {
                              p2lastThrow = 0; p2ThrowCounter++; p2DartsThrown += 3; p2Avg = p2GesScore / p2ThrowCounter;
                            }
                            currentPlayer = currentPlayer == "P1" ? "P2" : "P1";
                          });
                          return;
                        }

                        saveState(); 
                        setState(() {
                          if (currentPlayer == "P1") {
                            lastScore1 = p1Score;
                            p1lastThrow = score;
                            p1GesScore += score;
                            p1Score -= score;
                            p1DartsThrown += 3;
                            p1ThrowCounter++;
                            p1Avg = p1GesScore / p1ThrowCounter;

                            if (p1Score < 0) p1Score = lastScore1;

                            if (p1Score == 0) {
                              p1legs++;
                              if (p1legs < widget.counter) {
                                p1Score = int.parse(widget.startnumber);
                                p2Score = int.parse(widget.startnumber);
                                p1DartsThrown = 0; p2DartsThrown = 0;
                                p1In = false; p2In = false;
                              }
                              input = "";
                            }
                            if (p1Score != 0 || p1legs >= widget.counter) currentPlayer = "P2";
                          } else {
                            lastScore2 = p2Score;
                            p2lastThrow = score;
                            p2GesScore += score;
                            p2Score -= score;
                            p2DartsThrown += 3;
                            p2ThrowCounter++;
                            p2Avg = p2GesScore / p2ThrowCounter;

                            if (p2Score < 0) p2Score = lastScore2;

                            if (p2Score == 0) {
                              p2legs++;
                              if (p2legs < widget.counter) {
                                p1Score = int.parse(widget.startnumber);
                                p2Score = int.parse(widget.startnumber);
                                p1DartsThrown = 0; p2DartsThrown = 0;
                                p1In = false; p2In = false;
                              }
                              input = "";
                            }
                            if (p2Score != 0 || p2legs >= widget.counter) currentPlayer = "P1";
                          }

                          input = "";

                          if (p1legs >= widget.counter || p2legs >= widget.counter) {
                            matchFinished = true;

                            // Löst die Explosion exakt bei der Box des Gewinners aus
                            if (p1legs >= widget.counter) {
                              _p1ConfettiController.play();
                            } else {
                              _p2ConfettiController.play();
                            }

                            Future.delayed(
                              const Duration(seconds: 4),
                              () {
                                if (!mounted) return;
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const StartScreen()),
                                );
                              },
                            );
                          }
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}