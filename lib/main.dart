import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.blue,
            height: height / 2,
            width: width,
            child: Center(
              child: MaterialButton(
                height: 150,
                minWidth: 150,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
                color: Colors.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SecondPage()),
                  );
                },
                child: Text(
                  'Start',
                  style: TextStyle(color: Colors.blue, fontSize: 24),
                ),
              ),
            ),
          ),

          Container(
            color: Colors.red,
            height: height / 2,
            width: width,
            child: Center(
              child: MaterialButton(
                height: 150,
                minWidth: 150,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
                color: Colors.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SecondPage()),
                  );
                },
                child: Text(
                  'Start',
                  style: TextStyle(color: Colors.red, fontSize: 24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  double heightA = 0;
  double heightB = 0;
  double width = double.infinity;
  bool isInitialised = false;
  int scoreA = 0;
  int scoreB = 0;
  @override
  Widget build(BuildContext context) {
    if (!isInitialised) {
      heightA = MediaQuery.of(context).size.height / 2;
      heightB = MediaQuery.of(context).size.height / 2;
      isInitialised = true;
    }
    double winningHeight = MediaQuery.of(context).size.height - 80;
    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              setState(() {
                scoreB++;
                heightB += 30;
                heightA -= 30;
                if (heightB >= winningHeight) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WinningPage("Player B", scoreB, Colors.blue),
                    ),
                  );
                }
              });
            },
            child: Transform.rotate(
              angle: 3.1416,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                color: Colors.blue,
                height: heightB,
                width: width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        "Player B",
                        style: TextStyle(fontSize: 30, color: Colors.black),
                      ),
                    ),
                    Text(
                      scoreB.toString(),
                      style: TextStyle(fontSize: 30, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ),

          MaterialButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              setState(() {
                scoreA++;
                heightA += 30;
                heightB -= 30;
                if (heightA >= winningHeight) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WinningPage(
                        "Player A",
                        scoreA,
                        Colors.redAccent,
                      ),
                    ),
                  );
                }
              });
            },
            child: Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.red,
              height: heightA,
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      "Player A",
                      style: TextStyle(fontSize: 30, color: Colors.black),
                    ),
                  ),
                  Text(
                    scoreA.toString(),
                    style: TextStyle(fontSize: 30, color: Colors.black),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WinningPage extends StatelessWidget{
  int score = 0;
  String winner = "";
  Color playerColor = Colors.redAccent;

  WinningPage(this.winner, this.score, this.playerColor, {super.key});
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: playerColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(score.toString(), style: TextStyle(fontSize: 100, color: Colors.white),),
            Text(winner + " Wins!", style: TextStyle(fontSize: 50, color: Colors.white),),
            MaterialButton(
              onPressed: (){
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              color: Colors.blueGrey,
              child: Text("Play Again", style: TextStyle(color: const Color.fromARGB(255, 103, 31, 31)),)
        )]
        )
        ),
      );
  }
}
