import 'package:flutter/material.dart';
import '4game_screen.dart';

class SetPoint extends StatefulWidget {
  final List<Color> playerColors;
  final void Function(Offset p1, Offset p2)? onResult;
  final void Function(Offset preview, int player)? onPreview;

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

  const SetPoint({
    super.key,
    this.playerColors = const [Colors.red, Colors.green],
    this.onResult,
    this.onPreview,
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
  State<SetPoint> createState() => _SetPointState();
}

class _SetPointState extends State<SetPoint> {
  final GlobalKey _boardKey = GlobalKey();

  List<Offset> points = [];
  Offset? preview;

  bool get finished => points.length >= 2;

  void _tap(TapDownDetails details) {
    if (finished) return;

    final box = _boardKey.currentContext!.findRenderObject() as RenderBox;
    final local = box.globalToLocal(details.globalPosition);

    setState(() => preview = local);

    widget.onPreview?.call(local, points.length);
  }

  void _confirm() {
    if (preview == null || finished) return;

    setState(() {
      points.add(preview!);
      preview = null;
    });

    if (points.length == 2) {
      widget.onResult?.call(points[0], points[1]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        /// 🎯 DARTBOARD (NO WHITE BOX)
        GestureDetector(
          onTapDown: _tap,
          child: Stack(
            alignment: Alignment.center,
            children: [

              /// CLEAN BOARD ONLY
              Image.asset(
                "assets/Dartboard.png",
                key: _boardKey,
                height: 250,
                fit: BoxFit.contain,
              ),

              for (int i = 0; i < points.length; i++)
                Positioned(
                  left: points[i].dx - 5,
                  top: points[i].dy - 5,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: widget.playerColors[i],
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

              if (preview != null)
                Positioned(
                  left: preview!.dx - 5,
                  top: preview!.dy - 5,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.pink,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 15),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF4F93),
          ),
          onPressed: () {
            if (finished) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => GameScreen(
                    matchInfo: widget.matchInfo,
                    player1: widget.player1,
                    player2: widget.player2,
                    startnumber: widget.startnumber,
                    starter: widget.starter,
                    bestOrFirst: widget.bestOrFirst,
                    legsOrSets: widget.legsOrSets,
                    counter: widget.counter,
                    checkoutIn: widget.checkoutIn,
                    checkoutOut: widget.checkoutOut,
                  ),
                ),
              );
            } else {
              _confirm();
            }
          },
          child: Text(
            finished
                ? "DONE"
                : preview == null
                    ? "TAP TO SET POINT"
                    : "CONFIRM POINT",
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}