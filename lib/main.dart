
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MainApp()));
}


class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.blue,
            height: MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child : Center(
             child: MaterialButton(onPressed:  () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Secondpage()));
             } ,
             color: Colors.white,
             shape: CircleBorder(),
             height: 100,
                child: Text("Start",style: TextStyle(fontSize: 20))
            ),
            )
            ),
          Container(
            color: Colors.red,
            height: MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
            child: MaterialButton(onPressed:   () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Secondpage()));
            }, 
              color: Colors.white,
              shape: CircleBorder(),
              height: 100,
                child: Text("Start", style: TextStyle(fontSize: 20))
              ),
            )
            ),
        ],
      ),
    );
  }
}


class Secondpage extends StatefulWidget {

  @override
  State<Secondpage> createState() => _SecondpageState();
}

class _SecondpageState extends State<Secondpage> {
  double redcard=0;
  double bluecard=0;
  int PlayerA=0;
 int  PlayerB=0;

  bool initialized=false;

  @override
  Widget build(BuildContext context) {
    if(initialized==false){
      redcard=MediaQuery.of(context).size.height/2;
      bluecard=MediaQuery.of(context).size.height/2;
    }
    initialized=true;
  

    return Scaffold(
        body: Column(
          children: [
            MaterialButton(onPressed: (){
              
              setState(() {
                
                bluecard=bluecard+30;
                redcard=redcard-30;
                PlayerA = PlayerA+5;

              });
              double winnerheight = MediaQuery.of(context).size.height - 80;

              if(bluecard >winnerheight){
                Navigator.push(context, MaterialPageRoute(builder: (context) => Thirdpage(PlayerA ,"A")));
              }
              
            },
            padding: EdgeInsets.zero,
            child:  Container(
              color: Colors.blue,
              height: bluecard,
              width: double.infinity, 
              padding: EdgeInsets.all(15), 
              alignment: Alignment.topLeft,
              child: Row(
                children: [
                  Expanded(child: Text(
                    "Player A", style:TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ),
                  Text(
                    PlayerA.toString(), style:TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
                    ),
                ],
              ),
              ),
              ),
            MaterialButton(onPressed: (){
              setState(() {
                bluecard=bluecard-30;
                redcard=redcard+30;
                PlayerB = PlayerB+5;
              });
              double winnerheight = MediaQuery.of(context).size.height - 80;
              if(redcard > winnerheight){
                Navigator.push(context, MaterialPageRoute(builder: (context) => Thirdpage(PlayerB,"B")));
              }
            },
            padding: EdgeInsets.zero,
            child: Container(              
              color: Colors.red,
              height: redcard,
              width: double.infinity,
              padding: EdgeInsets.all(10), 
              alignment: Alignment.bottomLeft,
              child: Row(
                children: [
                  Expanded(child: Text(
                    "Player B", style:TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ),
                  Text(
                    PlayerB.toString(), style:TextStyle(fontSize: 20, fontWeight : FontWeight.bold)
                    ),
                ],
              ),
            )
            ),
          ],
        ),

      
      );
  }
}

class Thirdpage extends StatefulWidget {

  int score=0;
  String player="";

  Thirdpage(this.score,this.player);

  @override
  State<Thirdpage> createState() => _ThirdpageState();
}

class _ThirdpageState extends State<Thirdpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.player =="A" ? Colors.blue : Colors.red,
      body: Center(
        child: Column( 
          mainAxisAlignment:MainAxisAlignment.center,
          children: [
            Text(widget.score.toString(), style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold)),
            Text(widget.player=="A" ? "Player A WON" : "Player B WON", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),  
            MaterialButton(onPressed:   (){
              Navigator.pop(context);
              Navigator.pop(context);         
            },
            color: Colors.white30,
            
              child: Text("Restart the game"),
            )
          ],),
      ),
      );
  }
}



