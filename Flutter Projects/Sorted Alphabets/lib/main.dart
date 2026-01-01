import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: homeScreen()));

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  _homeScreenState createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  Widget build(BuildContext context) {
    final sc = context;
    return Scaffold(
        appBar: AppBar(
            title: Text("My Blocks"),
            backgroundColor: Colors.teal,
            centerTitle: true),
        body: Row(
          children: [
            Column(
              children: [
                buildBox("A", Colors.grey, sc),
                buildBox("B", Colors.lightBlue, sc),
                buildBox("C", Colors.limeAccent, sc),
                buildBox("D", Colors.teal, sc),
                buildBox("E", Colors.brown, sc)
              ],
            ),
            Spacer(),
            Column(
              children: [
                buildBox("F", Colors.blueGrey, sc),
                buildBox("G", Colors.yellow, sc),
                buildBox("H", Colors.purpleAccent, sc),
                buildBox("I", Colors.orangeAccent, sc),
                buildBox("J", Colors.purple, sc)
              ],
            ),
            Spacer(),
            Column(
              children: [
                buildBox("K", Colors.pink, sc),
                buildBox("L", Colors.cyan, sc),
                buildBox("M", Colors.lightGreenAccent, sc),
                buildBox("N", Colors.red, sc),
                buildBox("O", Colors.deepOrange, sc)
              ],
            ),
            Spacer(),
            Column(
              children: [
                buildBox("P", Colors.grey, sc),
                buildBox("Q", Colors.tealAccent, sc),
                buildBox("R", Colors.blue, sc),
                buildBox("S", Colors.blueGrey, sc),
                buildBox("T", Colors.orangeAccent, sc)
              ],
            ),
            Spacer(),
            Column(
              children: [
                buildBox("Q", Colors.pinkAccent, sc),
                buildBox("V", Colors.greenAccent, sc),
                buildBox("W", Colors.amberAccent, sc),
                buildBox("X", Colors.limeAccent, sc),
                buildBox("Y", Colors.blueAccent, sc)
              ],
            ),
            Spacer(),
            Column(
              children: [buildBox("Z", Colors.deepPurple, sc)],
            )
          ],
        ));
  }

  Widget buildBox(String label, Color color, BuildContext context) {
    return GestureDetector(
        onTap: () {
          print('Box label tapped');
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text('Box $label tapped!'),
                  content: Text('You tapped on box $label.'),
                  actions: [
                    TextButton(
                      child: const Text('OK'),
                      onPressed: () {
                        // Close the dialog when OK is pressed
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                );
              });
        },
        child: SizedBox(
          width: 256,
          height: 144,
          child: Container(
            color: color,
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ));
  }

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    throw UnimplementedError();
  }
}
