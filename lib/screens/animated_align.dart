import 'package:flutter/material.dart';

class AnimationAlignExample extends StatefulWidget {
  const AnimationAlignExample({super.key});

  @override
  State<AnimationAlignExample> createState() => _AnimationAlignExampleState();
}

class _AnimationAlignExampleState extends State<AnimationAlignExample> {

  bool _animAlign = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.lightBlueAccent[200],
        child: InkWell(
          onTap: (){
            setState(() {
              _animAlign = _animAlign? false : true;
            });
          },
          child: AnimatedAlign(
            alignment: _animAlign ? Alignment.bottomCenter : Alignment.topLeft,
            duration: Duration(seconds: 2),
            curve: Curves.easeInOut,
            child: Container(width: 150, height: 150, color: Colors.deepOrange),
          ),
        ),
      ),
    );
  }
}
