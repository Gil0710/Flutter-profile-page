import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            //profile picture
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.black38,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5)
                  )
                ],
              ),
              child: ClipOval(
                  child: Image.network('data:image/png;base64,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',
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover, )
              ),
            ),
            //NAME
            SizedBox(height: 20),
            Text('Mcdonalds',style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),),

            //About me Section

            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 3)
                    )
                  ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About us:',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey
                    ),
                  ),
                  SizedBox(height: 10),
                  Text('McDonalds is one of the world largest fast-food chains, founded in 1940 by brothers Maurice and Richard McDonald in California. After businessman Ray Kroc bought the company in 1961, he developed it into a global franchise, leading to its widespread recognition today with over 40,000 locations in more than 100 countries. ',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.left,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
