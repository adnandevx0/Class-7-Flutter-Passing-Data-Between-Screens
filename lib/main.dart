import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

/////////////////////////Home Page/////////////////////////
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Test 5"),
        leading: Icon(Icons.menu),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.one_x_mobiledata_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Text(
            "This is a Home Page",
            style: TextStyle(color: Colors.pink, fontSize: 30),
          ),
          Card(
            shape: Border.all(color: Colors.pink, width: 2),
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 5, vertical: 5),
              child: Container(
                height: 220,
                width: double.infinity,
                color: Colors.black,
                child: Text('dsa', style: TextStyle(color: Colors.cyan)),
              ),
            ),
          ),
          Container(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: () {
                //পুশ ব্যবহার করলে আমরা নির্দিষ্ট একটি পেজ এ যেতে পারি
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return Profile(name: "Adnan", age: 222);
                    },
                  ),
                );
              },
              child: Text(
                "Profile Page",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/////////////////////////Profile Page/////////////////////////
class Profile extends StatelessWidget {
  //perameter a man nilam
  final String name;
  final int age;

  //ar vitor diye grohon korlam
  const Profile({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Test 5"),
        leading: Icon(Icons.menu),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.one_x_mobiledata_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Text(
            "This is a Profile Page",
            style: TextStyle(color: Colors.pink, fontSize: 30),
          ),
          Card(
            shape: Border.all(color: Colors.pink, width: 2),
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 5, vertical: 5),
              child: Container(
                height: 220,
                width: double.infinity,
                color: Colors.black,
                //call parameter
                child: Text(
                  "Name is: ${name} , ${age}",
                  style: TextStyle(fontSize: 30, color: Colors.cyan),
                ),
              ),
            ),
          ),
          Container(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: () {
                // পপ ব্যবহার করলে তার পূর্বের পেইজে ফিরে আসে
                Navigator.pop(context);
              },
              child: Text(
                "Home Page",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
