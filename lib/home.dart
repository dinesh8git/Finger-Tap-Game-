import 'package:flutter/material.dart';
import 'package:tap_game/game.dart';
class MainPage extends StatelessWidget{
  const MainPage({super.key});

  
  @override
  Widget build(BuildContext context) {
    double width=MediaQuery.of(context).size.width;
    double height=MediaQuery.of(context).size.height;
    
    return Scaffold(
      
      body: Column(
        children: [
          Container(
            height:height/2,
            width: width,
            color: Colors.red,


            child: Center(
              child: MaterialButton(
                color: Colors.white,
                
                
                
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:(context)=>GamePage()));
              
              
              },
              height: 200,
              
              shape: CircleBorder(),
              child: Text("START"),),
            ),


          ),
          
          Container(
            height: height/2,
            width:width,
            color: Colors.lightBlue,
            child: Center(
              child: MaterialButton(onPressed: (){
               Navigator.push(context, MaterialPageRoute(builder:(context)=>GamePage()));
              },
              height: 200,
              shape: CircleBorder(),
              color: Colors.white,
              child: Text("START"),
              ),
            ),


          ),

        ],
      ),
    );
      }
}
