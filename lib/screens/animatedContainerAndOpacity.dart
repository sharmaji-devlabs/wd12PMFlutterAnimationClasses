import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});

  String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // double _width = 200;
  // double _height = 250;
  bool _animCont = true;
  bool _animOpacity = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  // _width = 300;
                  // _height = 350;
                  _animCont = _animCont ? false : true;
                });
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 2000),
                width: _animCont ? 300 : 200,
                height: _animCont ? 300 : 200,
                color: _animCont ? Colors.red : Colors.red.shade300,
                onEnd: () {
                  // action after animation
                },
              ),
            ),

            InkWell(
              onTap: (){
                setState(() {
                  _animOpacity = _animOpacity ? false : true;
                });
              },
              child: AnimatedOpacity(
                curve: Curves.linear,
                opacity: _animOpacity ? 1.0 : 0.0,
                duration: Duration(milliseconds: 800),
                child: Container(width: 140, height: 140, color: Colors.purple),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
