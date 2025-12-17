import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyBody()
    );
  }
  
  Widget MyBody(){
    return Column(
      children: [
        block1(),
        block2(),
        block3(),
        block4()
      ],
    );
  }

  Widget block1(){
    var src = 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
    return Image.network(src, height: 300);
  }

  Widget block2(){
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Oeschinen Lake Campground", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              Text("Kandersteg, Switzeriand", style: TextStyle(color: Colors.grey),)
            ],
          ),
          Row(children: [Icon(Icons.star, color: Colors.red), Text("41")])
        ]
      ),
    );
  }

  Widget block3(){
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(children: [Icon(Icons.phone, color: Colors.blue, size: 30), Text("CALL", style: TextStyle(color: Colors.blue))]),
          Column(children: [Icon(Icons.near_me, color: Colors.blue, size: 30), Text("ROUTE", style: TextStyle(color: Colors.blue))]),
          Column(children: [Icon(Icons.share, color: Colors.blue, size: 30), Text("SHARE", style: TextStyle(color: Colors.blue))])
        ],
      ),
    );
  }

  Widget block4(){
    var data = "Lake Oeschinen lies at the foot of the Bluemlisalp in the Bernese Alps. Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. A gondola ride from Kandersteg, followed by a half-hour walk throungh pastures and pine forest, leads you to the lake, which warms to 20 degrees Celsius in the summer. Activities enjoyed here include rowing, and riding the summer toboggan run.";
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(data),
    );
  }
}