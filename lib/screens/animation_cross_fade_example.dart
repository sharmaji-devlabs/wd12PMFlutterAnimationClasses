import 'package:flutter/material.dart';


class AnimationCrossFadeExample extends StatefulWidget {
  const AnimationCrossFadeExample({super.key});

  @override
  State<AnimationCrossFadeExample> createState() =>
      _AnimationCrossFadeExampleState();
}

class _AnimationCrossFadeExampleState extends State<AnimationCrossFadeExample> {
  bool _crossFade = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: InkWell(
            onTap: (){
              setState(() {
                _crossFade = _crossFade ? false : true;
              });
            },
            child: AnimatedCrossFade(
              reverseDuration: Duration(seconds: 4),
              firstCurve: Curves.easeIn,
              sizeCurve: Curves.fastEaseInToSlowEaseOut,
              firstChild: Container(
                width: 200, height: 200, color: Colors.blue,),
              secondChild: Container(
                width: 200, height: 200, color: Colors.green,
              child: Image.asset("assets/images/img.png"),),
              crossFadeState: _crossFade ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              duration: Duration(seconds: 4),
            ),
          ),
        )
        );
    }
}
