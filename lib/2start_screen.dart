import 'package:flutter/material.dart';
import '5elements_startscreen.dart';
import 'package:dartscounter/3firstThrow.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  final TextEditingController player1Controller = TextEditingController();
  final TextEditingController player2Controller = TextEditingController();

  String bestOrFirst = "First to";
  String legsOrSets = "Legs";
  String startnumber = "501";
  String checkoutIn = "Straight in";
  String checkoutOut = "Double out";

  int counter = 2;

  String get matchInfo {
    final mode = bestOrFirst == "Best of" ? "BEST OF" : "FIRST TO";
    return "$mode $counter ${legsOrSets.toUpperCase()}";
  }

  final Color bg = const Color(0xFFF6EFE7);
  final Color text = const Color(0xFF3B2F2F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [

                    const SizedBox(height: 10),

                    /// 🏷️ HEADER (NOW SAME WIDTH AS EVERYTHING)
                    SettingsContainer(
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.black.withOpacity(0.06),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: ShaderMask(
                              shaderCallback: (bounds) {
                                return const LinearGradient(
                                  colors: [
                                    Color(0xFFFF4F93),
                                    Color(0xFFFF7A59),
                                  ],
                                ).createShader(
                                  Rect.fromLTWH(
                                    0,
                                    0,
                                    bounds.width,
                                    bounds.height,
                                  ),
                                );
                              },
                              child: const Text(
                                "GAME SETTINGS",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 2,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// 🔥 FULL WIDTH GRADIENT BAR
                          Container(
                            width: double.infinity,
                            height: 3,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFF4F93),
                                  Color(0xFFFF7A59),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// 👤 PLAYERS
                    SettingsContainer(
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: player1Controller,
                              style: TextStyle(color: text),
                              decoration: InputDecoration(
                                labelText: "Player 1",
                                labelStyle:
                                    TextStyle(color: text.withOpacity(0.6)),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Colors.black12),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Color(0xFFFF4F93)),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: player2Controller,
                              style: TextStyle(color: text),
                              decoration: InputDecoration(
                                labelText: "Player 2",
                                labelStyle:
                                    TextStyle(color: text.withOpacity(0.6)),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Colors.black12),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Color(0xFFFF7A59)),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// 🎯 MATCH TYPE
                    SettingsContainer(
                      child: Row(
                        children: [
                          Expanded(
                            child: buildMatchFormatButton(
                              value: "First to",
                              selectedValue: bestOrFirst,
                              onSelected: (v) =>
                                  setState(() => bestOrFirst = v),
                            ),
                          ),
                          const SizedBox(width: 10),
                          CounterBox(
                            value: counter,
                            onChanged: (v) => setState(() => counter = v),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: buildMatchFormatButton(
                              value: "Legs",
                              selectedValue: legsOrSets,
                              onSelected: (v) =>
                                  setState(() => legsOrSets = v),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// 🎯 START NUMBER
                    SettingsContainer(
                      child: Row(
                        children: [
                          Expanded(
                            child: buildStartNumberButton(
                              value: "301",
                              selectedValue: startnumber,
                              onSelected: (v) =>
                                  setState(() => startnumber = v),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: buildStartNumberButton(
                              value: "501",
                              selectedValue: startnumber,
                              onSelected: (v) =>
                                  setState(() => startnumber = v),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: buildStartNumberButton(
                              value: "701",
                              selectedValue: startnumber,
                              onSelected: (v) =>
                                  setState(() => startnumber = v),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: buildStartNumberButton(
                              value: "Custom",
                              selectedValue: startnumber,
                              onSelected: (v) =>
                                  setState(() => startnumber = v),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// 🎯 CHECKOUT IN
                    SettingsContainer(
                      child: Row(
                        children: [
                          Expanded(
                            child: buildCheckoutModeButton(
                              value: "Straight in",
                              selectedValue: checkoutIn,
                              onSelected: (v) =>
                                  setState(() => checkoutIn = v),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: buildCheckoutModeButton(
                              value: "Double in",
                              selectedValue: checkoutIn,
                              onSelected: (v) =>
                                  setState(() => checkoutIn = v),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// 🎯 CHECKOUT OUT
                    SettingsContainer(
                      child: Row(
                        children: [
                          Expanded(
                            child: buildCheckoutModeButton(
                              value: "Straight out",
                              selectedValue: checkoutOut,
                              onSelected: (v) =>
                                  setState(() => checkoutOut = v),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: buildCheckoutModeButton(
                              value: "Double out",
                              selectedValue: checkoutOut,
                              onSelected: (v) =>
                                  setState(() => checkoutOut = v),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// 🔥 START BUTTON
                    SettingsContainer(
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF4F93),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FirstThrow(
                                  player1: player1Controller.text.isEmpty
                                      ? "Player 1"
                                      : player1Controller.text,
                                  player2: player2Controller.text.isEmpty
                                      ? "Player 2"
                                      : player2Controller.text,
                                  matchInfo: matchInfo,
                                  startnumber: startnumber,
                                  bestOrFirst: bestOrFirst,
                                  legsOrSets: legsOrSets,
                                  counter: counter,
                                  checkoutIn: checkoutIn,
                                  checkoutOut: checkoutOut,
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            "START GAME",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}