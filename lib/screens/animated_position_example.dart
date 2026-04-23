import 'package:flutter/material.dart';

class AnimatedPositionExample extends StatefulWidget {
  const AnimatedPositionExample({super.key});

  @override
  State<AnimatedPositionExample> createState() =>
      _AnimatedPositionExampleState();
}

class _AnimatedPositionExampleState extends State<AnimatedPositionExample> {
  bool _animPos = false;
  void _updatePosition(){
      setState(() {
        _animPos = _animPos ? false : true;
      });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            AnimatedPositioned(
              left: _animPos ? 200 : 0,
              top: _animPos ? 200 : 0,
              curve: Curves.easeInOut,
              // right: ,
              // top: ,
              // bottom: ,
              child: InkWell(
                onTap: _updatePosition,
                child: Container(
                  width: 150,
                  height: 150,
                  color: Colors.redAccent,
                ),
              ),
              duration: Duration(milliseconds: 900),
            ),
          ],
        ),
      ),
    );
  }
}
