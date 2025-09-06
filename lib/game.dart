import 'package:flutter/material.dart';
import 'package:tap_game/result.dart';
class GamePage extends StatefulWidget {
   const GamePage({super.key});
  @override
  State<GamePage> createState() => _GamePageState();
}
class _GamePageState extends State<GamePage> {
  int scoreA=0;
  int scoreB=0;
  double playerA =0;
  double playerB =0;  
  double winScore=0;
  bool length=false;
  @override
  Widget build(BuildContext context) {
    if(length==false){
    playerA =MediaQuery.of(context).size.height/2;
    winScore=MediaQuery.of(context).size.height-60;
    playerB =MediaQuery.of(context).size.height/2;
    length=true;
    }
    return Scaffold(
      body: Column(       
        children: [     
          MaterialButton(
            padding: EdgeInsets.zero,
            onPressed: () {              
              setState(() {
                scoreA=scoreA+5;
                playerA=playerA+20;
                playerB=playerB-20;   
               
                if(playerA>winScore){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(scoreA,"Player A Won"),));
                }
                     
              });             
          },     
            child: Container(
              
              color: Colors.red,

              height: playerA,
              width: double.infinity,
              child: Padding(
                
                padding: const EdgeInsets.all( 40),
                child: Row(
                  
                  crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Expanded(
                    
                    child: Text("Player A",style: TextStyle(fontSize: 20),)),
                  Text(scoreA.toString(),style: TextStyle(fontSize: 20),),
                ],
                ),
              ),
            ),
          ),
          MaterialButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              setState(() {
                scoreB=scoreB+5;
                playerB=playerB+20;
                playerA=playerA-20;
                if(playerB>winScore){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultPage(scoreB,"Player B Won")));
                }
              });            
          },
            child: Container(
              color: Colors.lightBlue,
              height:playerB,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(40.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(child: Text("Player B",style: TextStyle(fontSize: 20),)),
                  Text(scoreB.toString(),style: TextStyle(fontSize: 20),),  
                ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}