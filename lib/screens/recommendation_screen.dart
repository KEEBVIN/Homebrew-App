import 'package:flutter/material.dart';
import 'package:homebrew/screens/choose_device_screen.dart';
import 'dart:ui';
import 'cup_screen.dart';

class recommendation extends StatefulWidget {
  const recommendation({Key key, @required this.coffee, this.water})
      : super(key: key);
  final double coffee;
  final double water;
  @override
  State<recommendation> createState() => _recommendationState();
}

class _recommendationState extends State<recommendation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          iconTheme: IconThemeData(color: Color(0xFF4C748B)),
          leading: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(Icons.arrow_back_ios),
            key: Key('back-button'),
          ),
        ),
        backgroundColor: Color(0xFFF3F3F3),
        body: Center(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 7),
            Container(
                child: Card(
                    color: Color(0xFFF3F3F3),
                    child: Column(
                      children: [
                        Padding(
                            padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                            child: Text("Recommended",
                                key: Key('recommended-text'),
                                style: TextStyle(
                                    fontFamily: 'Kollektif',
                                    fontSize: 20,
                                    color: Color(0xFF4C748B),
                                    letterSpacing: 1))),
                        Divider(
                          color: Color(0xFF4C748B),
                          endIndent: 30,
                          indent: 30,
                          thickness: 1,
                        ),
                        Padding(
                            padding: EdgeInsets.fromLTRB(0, 15, 0, 0),
                            child: Text(
                                "${widget.coffee.round()}g - course ground coffee",
                                key: Key('coffee-text'),
                                style: TextStyle(
                                    fontFamily: 'Kollektif',
                                    fontSize: 16,
                                    color: Color(0xFF4C748B),
                                    letterSpacing: 1))),
                        Padding(
                            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                            child: Text("${widget.water.round()}g - water",
                                key: Key('water-text'),
                                style: TextStyle(
                                    fontFamily: 'Kollektif',
                                    fontSize: 16,
                                    color: Color(0xFF4C748B),
                                    letterSpacing: 1))),
                        Padding(
                            padding: EdgeInsets.fromLTRB(0, 45, 0, 0),
                            child: Text("Enjoy your delicious coffee.",
                                style: TextStyle(
                                    fontFamily: 'Montserrat-Regular',
                                    fontStyle: FontStyle.italic,
                                    fontSize: 12,
                                    color: Color(0xFF4C748B),
                                    letterSpacing: 1))),
                      ],
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: Color(0xFF4C748B), width: 2))),
                width: 400,
                height: 200),
            Spacer(flex: 7),
            TextButton(
              child: Text("Done",
                  style: TextStyle(
                      fontFamily: 'Montserrat-Regular',
                      fontSize: 14,
                      color: Color(0xFFFFFFFF)),
                  key: Key('done-button-text')),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ChooseDeviceScreen()));
              },
              style: TextButton.styleFrom(
                  backgroundColor: Color(0xFF4C748B),
                  minimumSize: Size(280, 46),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20))),
              key: Key('done-button'),
            ),
            Spacer(flex: 1),
          ],
        )));
  }
}
