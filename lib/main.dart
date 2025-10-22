import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: NinjaCard(),
));

class NinjaCard extends StatefulWidget {
  const NinjaCard({super.key});

  @override
  State<NinjaCard> createState() => _NinjaCardState();
}

class _NinjaCardState extends State<NinjaCard> {

  int ninjaLevel = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('Ninja Id Card', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
        centerTitle: true,

        backgroundColor: Colors.grey[850],
      ),
      body: Padding(padding: EdgeInsets.fromLTRB(30, 40, 30, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/ninja.jpg'),
              radius: 40.0,
            ),
          ),
          Divider(height: 40.0, color: Colors.grey[800],),
          Text(
            'NAME',
            style: TextStyle(
              color: Colors.grey,
              letterSpacing: 2.0
            ),
          ),
          SizedBox(height: 10.0,),
          Text(
            'Aviwe Baleni',
            style: TextStyle(
                color: Colors.amberAccent[200],
                letterSpacing: 2.0,
                fontSize: 25.0,
                fontWeight: FontWeight.bold
                ),
          ),
          SizedBox(height: 10.0,),
          Text(
            'Current ninja level',
            style: TextStyle(
                color: Colors.grey,
                letterSpacing: 2.0
            ),
          ),
          SizedBox(height: 10.0,),
          Text(
            '$ninjaLevel',
            style: TextStyle(
                color: Colors.amberAccent[200],
                letterSpacing: 2.0,
                fontSize: 25.0,
                fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(height: 30.0,),
          Row(
            children: [
              Icon( Icons.mail,
              color: Colors.grey[400],),
              SizedBox(width: 20,),
              Text('baleniicaviwe@gmail.com',
                style: TextStyle(
                  color: Colors.grey[400],
                  letterSpacing: 2.0
                ),)
            ],
          ),
          SizedBox(height: 30.0,),
          OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.amberAccent),
              onPressed: () {
                setState(() {
                  ninjaLevel = ninjaLevel + 1;
                });
              },
              child: Text('Level-Up', style: TextStyle(color: Colors.grey[900]),)
          )
        ],
      ),
      ),
    );
  }
}


