import 'package:flutter/material.dart';

class ThreeDartInputBar extends StatelessWidget {
  final List<String> inputs;
  final VoidCallback onSubmit;
  final VoidCallback onToggleMode;
  final Function(String) onKey;
  final String selectedMultiplier;

  const ThreeDartInputBar({
    super.key,
    required this.inputs,
    required this.onSubmit,
    required this.onToggleMode,
    required this.onKey,
    required this.selectedMultiplier,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        /// 🔝 INPUT BAR
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [

              /// MODE ICON
              IconButton(
                onPressed: onToggleMode,
                icon: const Icon(Icons.looks_3),
              ),

              /// 🎯 INPUT BOXES
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) {
                    final value = i < inputs.length ? inputs[i] : "";

                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      width: 22,
                      height: 26,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        color: Colors.white,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        value,
                        style: const TextStyle(fontSize: 12),
                      ),
                    );
                  }),
                ),
              ),

              /// SUBMIT
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color.fromARGB(255, 255, 142, 89),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  minimumSize: const Size(70, 36),
                ),
                onPressed: onSubmit,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),

        const SizedBox(height: 6),

        /// 🎯 GRID
        SizedBox(
          height: 200,
          child: Column(
            children: [

              Expanded(
                child: GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 5,
                  childAspectRatio: 3.2,

                  children: [

                    /// 🔥 MULTIPLIERS
                    _tile(
                      "Single",
                      selected: selectedMultiplier == "single",
                      onTap: () => onKey("single"),
                    ),

                    _tile(
                      "Double",
                      selected: selectedMultiplier == "double",
                      onTap: () => onKey("double"),
                    ),

                    _tile(
                      "Treble",
                      selected: selectedMultiplier == "treble",
                      onTap: () => onKey("treble"),
                    ),

                    _tile("Bull"),
                    _tile("Outer"),

                    /// 🔢 NUMBERS
                    _tile("1"),
                    _tile("2"),
                    _tile("3"),
                    _tile("4"),
                    _tile("5"),

                    _tile("6"),
                    _tile("7"),
                    _tile("8"),
                    _tile("9"),
                    _tile("10"),

                    _tile("11"),
                    _tile("12"),
                    _tile("13"),
                    _tile("14"),
                    _tile("15"),

                    _tile("16"),
                    _tile("17"),
                    _tile("18"),
                    _tile("19"),
                    _tile("20"),

                    /// 🔧 BOTTOM ROW
                    _tile(
                      "",
                      icon: Icons.backspace,
                      onTap: () => onKey("back"),
                    ),

                    _tile(""),

                    _tile("0"),

                    _tile(""),

                    _tile(
                      "",
                      icon: Icons.undo,
                      onTap: () => onKey("undo"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 4),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tile(
    String text, {
    VoidCallback? onTap,
    IconData? icon,
    bool selected = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(1),
      child: ElevatedButton(
        onPressed: onTap ??
            () {
              if (text.isNotEmpty) {
                onKey(text);
              }
            },
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.grey[300],
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          padding: EdgeInsets.zero,
        ),
        child: Container(
          decoration: selected
              ? const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 3,
                      color: Color(0xFFFF4F93),
                    ),
                  ),
                )
              : null,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: icon != null
                  ? Icon(
                      icon,
                      color: Colors.black,
                    )
                  : Text(
                      text,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

