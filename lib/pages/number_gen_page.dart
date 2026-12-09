
import 'dart:math';
import 'package:flutter/material.dart';

class NumberGeneratePage extends StatelessWidget {
  const NumberGeneratePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGenPage(),
    );
  }
}

class NumberGenPage extends StatefulWidget {
  const NumberGenPage({super.key});

  @override
  State<NumberGenPage> createState() => _NumberGenPageState();
}

class _NumberGenPageState extends State<NumberGenPage> {

  // Variables
  int randomNumber1 = 0;
  int randomNumber2 = 0;

  int correct = 0;
  int incorrect = 0;
  int attempts = 0;

  // Generate two different random numbers
  void generateNumbers() {
    randomNumber1 = Random().nextInt(101);
    randomNumber2 = Random().nextInt(101);

    while (randomNumber1 == randomNumber2) {
      randomNumber2 = Random().nextInt(101);
    }
  }

  // Generate numbers when the page opens
  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Check the selected number
  void checkAnswer(int selectedNumber) {

    if (attempts >= 10) return;

    setState(() {

      if (selectedNumber == max(randomNumber1, randomNumber2)) {
        correct++;
      } else {
        incorrect++;
      }

      attempts++;

      if (attempts < 10) {
        generateNumbers();
      }

    });
  }

  // Reset the game
  void resetGame() {
    setState(() {

      correct = 0;
      incorrect = 0;
      attempts = 0;

      generateNumbers();

    });
  }

  @override
  Widget build(BuildContext context) {

    bool gameOver = attempts == 10;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Number Generator"),
        centerTitle: true,
        foregroundColor: Colors.black,
      ),

      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(30),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            // Attempts
            Text(
              "Attempts: $attempts / 10",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            // Two number buttons
            SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  ElevatedButton(
                    onPressed: gameOver
                        ? null
                        : () => checkAnswer(randomNumber1),

                    child: Text(
                      "$randomNumber1",
                      style: const TextStyle(fontSize: 30),
                    ),
                  ),

                  ElevatedButton(
                    onPressed: gameOver
                        ? null
                        : () => checkAnswer(randomNumber2),

                    child: Text(
                      "$randomNumber2",
                      style: const TextStyle(fontSize: 30),
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 50),

            // Result
            const Text(
              "Result",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              "Correct: $correct",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Incorrect: $incorrect",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 30),

            // Game result
            if (gameOver)
              Text(
                correct > incorrect
                    ? "You Win!"
                    : correct < incorrect
                        ? "You Lose!"
                        : "It's a Draw!",

                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

            const SizedBox(height: 30),

            // Reset button
            ElevatedButton(
              onPressed: resetGame,

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),

              child: const Text(
                "Reset",
                style: TextStyle(fontSize: 18),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
