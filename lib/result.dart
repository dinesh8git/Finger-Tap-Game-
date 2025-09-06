import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ResultPage extends StatelessWidget {
  int score=0;
  String win="";
   ResultPage(this.score,this.win, {super.key});
  

  @override
  Widget build(BuildContext context) {
    
   
    return Scaffold(
      backgroundColor:win=="Player A Won"?Colors.red:Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              win,
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            Text(score.toString(), style: TextStyle(fontSize: 30)),
            MaterialButton(
              shape: RoundedRectangleBorder(),
              color: Colors.black,
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
                
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Restart",
                  style: TextStyle(
                    fontSize: 20,
                    
                    color: Colors.white,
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
