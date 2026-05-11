import 'package:flutter/material.dart';

void main() => runApp(ProfileApp());

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Profile',
      home: ProfilePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfilePage extends StatelessWidget {
  String name = 'Tom Hardy';
  String bio = 'Actor';
  String age = '46 years old';
  String city = 'London, UK';
  String interests =
    'Cinema, traveling, motorcycles, boxing, photography';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Colors.amberAccent,
        centerTitle: true,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('images/image.png'),
            ),
            SizedBox(height: 16),

            Text(
              name,
              style: TextStyle(
                fontFamily: 'Arimo-Regular.ttf',
                fontSize: 24, 
                fontWeight: FontWeight.bold),
            ),
            Text(
              bio,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Text(
              age,
              style: TextStyle(
              fontSize: 18,
            ),
            ),

            SizedBox(height: 5),

            Text(
              city,
              style: TextStyle(
              fontSize: 18,
            ),
            ),

            SizedBox(height: 15),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Column(
              children: [
            Text(
            'Interests',
              style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            ),

            SizedBox(height: 8),

            Text(
              interests,
              textAlign: TextAlign.center,
              style: TextStyle(
              fontSize: 16,
            ),
            ),
            ],
            ),
            ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.camera_alt),
                  iconSize: 40,
                ),
                SizedBox(width: 10),

                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.email),
                  iconSize: 40,
                ),
              ],
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
              ),
              child: Text('Follow', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
