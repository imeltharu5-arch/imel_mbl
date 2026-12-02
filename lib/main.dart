import 'dart:math';

import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var dice1 = 1;
  var dice2 = 1;
  var player = false;
  var started = false;
  var pressed = false;
  var score1 = 0;
  var score2 = 0;
  var winner = '?';
  var rounds = 0;


  void changeDices(){
    dice1= Random().nextInt(6) + 1;
    dice2= Random().nextInt(6) + 1;
  }

  void rollDice(){}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.teal,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 3, 43, 39),
          centerTitle: true,
          title: Text(
            'Dice Game',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),

        
        body: Column(
          children: [
            Text(
              'Winner: $winner',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 50),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Player $dice1',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: Text(
                    'Player $dice2',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: TextButton(onPressed: (){
                      setState(() {
                        if (!player && started && rounds < 3){
                          dice1 = Random().nextInt(6) + 1;
                          player = !player;
                          pressed = true;

                        }
                        
                      });
                    }, child:  Image(
                      color: !player && pressed ? Colors.orange: Colors.white,
                      image: AssetImage('image/dice$dice1.png')),)
                    
                  ),
                ),

                const SizedBox(width: 20),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: TextButton(onPressed: (){
                      setState(() {
                        if (player && started) {
                          dice2 = Random().nextInt(6) + 1;
                          player = !player;
                          if (dice1 > dice2){
                            score1++;
                          }
                          else if(dice2 > dice1){
                            score2++;
                          }
                          if(++rounds == 3){
                            if(score1 > score2){
                              winner = 'Player 1';
                            }
                            else if(score2 > score1){
                              winner = 'Player 2';
                            }
                            else {
                              winner = 'Draw';
                            }
                            


                          }

                        }
                        
                      });
                    }, child: Image(
                      color: player && pressed? Colors.orange: Colors.white,
                      image: AssetImage('image/dice$dice2.png')),)
                    
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  '$score1',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '$score2',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),

            TextButton(
              onPressed: (){
                setState(() {
                  started = !started;
                  dice1 = 1;
                  dice2 = 1;
                  pressed = false;
                  player= false;
                  score1 = 0;
                  score2 = 0;
                  winner = '?';
                  rounds = 0;
                  
                });
              },


              child: Container(
                width: 150,
                //height: 60,
                decoration: BoxDecoration(
                  border: Border.all(color: started ? Colors.orange : Colors.white, width: 5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      started ? 'Stop' : 'Start',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
