import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(home: Scaffold(body: ColorChanger())));
}

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() {
    return _ColorChangerState();
  }
}

class _ColorChangerState extends State<ColorChanger> {
  Color _color = Colors.green;
  var _alignmentIndex = 0;
  var _alignmentName = "Vertical";
  var _beginAlignment = Alignment.centerRight;
  var _endAlignment = Alignment.centerLeft;

  void changeColor() {
    setState(() {
      _color = Color.fromARGB(
        255,
        Random().nextInt(256),
        Random().nextInt(256),
        Random().nextInt(256),
      );
    });
  }

  void changeDirection() {
    setState(() {
      _alignmentIndex = (_alignmentIndex + 1) % 4;
      switch (_alignmentIndex) {
        case 0:
          _alignmentName = "Vertical";
          _beginAlignment = Alignment.centerRight;
          _endAlignment = Alignment.centerLeft;
          break;
        case 1:
          _alignmentName = "Horizontal";
          _beginAlignment = Alignment.topCenter;
          _endAlignment = Alignment.bottomCenter;
          break;
        case 2:
          _alignmentName = "TopLeft to BottomRight";
          _beginAlignment = Alignment.topLeft;
          _endAlignment = Alignment.bottomRight;
          break;
        case 3:
          _alignmentName = "BottomLeft to TopRight";
          _beginAlignment = Alignment.bottomLeft;
          _endAlignment = Alignment.topRight;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_color, _color.withValues(alpha: 0.25), _color],
          begin: _beginAlignment,
          end: _endAlignment,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton(
              onPressed: changeColor,
              style: TextButton.styleFrom(
                padding: EdgeInsets.all(20),
                side: const BorderSide(
                  color: Colors.white, // ✅ border color
                  width: 1, // ✅ border thickness
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    30,
                  ), // ✅ rounded corners (optional)
                ),
              ),
              child: Text(
                'Change Color',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Color: R:${(_color.r * 255).toStringAsFixed(0)}, G:${(_color.g * 255).toStringAsFixed(0)}, B:${(_color.b * 255).toStringAsFixed(0)}',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 50),
            TextButton(
              onPressed: changeDirection,
              style: TextButton.styleFrom(
                padding: EdgeInsets.all(20),
                side: const BorderSide(color: Colors.white, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Change Direction',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Alignment: ${_alignmentName}',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
