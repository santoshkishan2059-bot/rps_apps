import 'dart:math';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> images = [
    'assets/image/image (1).png',
    'assets/image/image (2).png',
    'assets/image/image (3).png',
  ];

  int firstplayer = 0;
  int secondplayer = 0;

  int firstPlayerTurn = 0;
  int secondPlyerTurn = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage('assets/image/image.png'),
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextButton(
                style: TextButton.styleFrom(shape: RoundedRectangleBorder()),
                onPressed: () {
                  if (firstPlayerTurn <= secondPlyerTurn) {
                    firstPlayerTurn++;
                    firstplayer = Random().nextInt(3);
                    setState(() {});
                  } else {
                    print('player one');
                  }
                },
                child: SizedBox(
                  width: double.infinity,

                  child: RotatedBox(
                    quarterTurns: 2,
                    child: Image.asset(images[firstplayer]),
                  ),
                ),
              ),
            ),
            Divider(),

            Expanded(
              child: TextButton(
                style: TextButton.styleFrom(shape: RoundedRectangleBorder()),
                onPressed: () {
                  if (secondPlyerTurn <= firstPlayerTurn) {
                    secondPlyerTurn++;
                    secondplayer = Random().nextInt(3);
                    setState(() {});
                  } else {
                    print('wai for the player one');
                  }
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Image.asset(images[secondplayer]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
