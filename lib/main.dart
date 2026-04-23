import 'package:flutter/material.dart';
import 'package:flutter_animation_session/screens/animated_position_example.dart';
import 'screens/animatedContainerAndOpacity.dart';
import 'screens/animated_align.dart';
import 'screens/animation_padding_example.dart';
import 'screens/animation_scale_example.dart';
import 'screens/animation_cross_fade_example.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: MyHomePage(title: 'Flutter Demo Home Page'),
      // home: AnimationAlignExample(),
      // home: AnimationPaddingExample(),
      // home: AnimationScaleExample(),
      // home: AnimatedPositionExample(),
      home: AnimationCrossFadeExample(),
    );
  }
}

/*
What is Animation?
  Animation is the process, where widgets change their states.
  OR
  Animation is the process where widgets goes one to state to another state smoothly.

   Types of Animations:
      -> Scale Animation : Change their sizes
      -> Alpha Animation : Manage their transparency (Opacity)
      -> Rotate Animation : Rotate from 0 to 360 degree
      -> Transform : Change their X, Y position

   Main Types of Animations :
      -> Implicit Animations : Very Easy
          List of Implicit Animations :
            -> AnimatedContainer
            -> AnimatedOpacity
            -> AnimatedAlign
            -> AnimatedPadding
            -> AnimatedPosition
            -> AnimatedDefaultTextStyle
            -> AnimatedScale
            -> AnimatedRotated
            -> AnimatedGrid
      -> Explicit Animations : More Powerful, and Little hard.
 */

