import 'package:flutter/material.dart';

class AnimationScaleExample extends StatefulWidget {
  const AnimationScaleExample({super.key});

  @override
  State<AnimationScaleExample> createState() => _AnimationScaleExampleState();
}

class _AnimationScaleExampleState extends State<AnimationScaleExample> {

  double _scale = 1.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height:double.infinity ,
        child: Center(
          child: InkWell(
            onTap: (){
              setState(() {
                _scale = _scale == 1.0 ? 1.05 : 1.0;
              });
            },
            child: AnimatedScale(
              scale: _scale,
              duration: Duration(milliseconds: 800),
              child: Container(
                width: 200,
                height:200,
                color: Colors.lightBlue[900],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
