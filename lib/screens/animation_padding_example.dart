import 'package:flutter/material.dart';


class AnimationPaddingExample extends StatefulWidget {
  const AnimationPaddingExample({super.key});

  @override
  State<AnimationPaddingExample> createState() => _AnimationPaddingExampleState();
}

class _AnimationPaddingExampleState extends State<AnimationPaddingExample> {
  bool _animPad = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Container(
            width: 300,
            height: 300,
            color: Colors.purpleAccent[100],
            child: InkWell(
              onLongPress: (){
                setState(() {
                  _animPad = _animPad ? false : true;
                });
              },
              child: AnimatedPadding(
                padding: EdgeInsetsGeometry.all(_animPad ? 30 : 0),
                duration: Duration(milliseconds: 500),
                child: Container(
                  width: 300,
                  height: 300,
                  color: Colors.purple,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
