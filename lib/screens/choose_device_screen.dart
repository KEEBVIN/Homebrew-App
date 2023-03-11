import 'dart:ui';

import 'package:flutter/material.dart';
import 'cup_screen.dart';
//import 'package:homebrew/utils/coffee_tools.dart';

class ChooseDeviceScreen extends StatefulWidget {
  @override
  _ChooseDeviceScreenState createState() => _ChooseDeviceScreenState();
}

class _ChooseDeviceScreenState extends State<ChooseDeviceScreen> {
  bool fp = false;
  bool dm = false;
  //checks if either are selected
  bool select = false;

  //choice is true for french press and false for drip machine;
  bool choice;

//selection for french press
  void french_select() {
    fp = !fp;
    if (fp) {
      dm = false;
    }

    setState(() {});
  }

//selection for drip machine
  void drip_select() {
    dm = !dm;
    if (dm) {
      fp = false;
    }

    setState(() {});
  }

//checks if any option was selected
  void wasSelected() {
    if (fp) {
      select = true;
      choice = true;
    } else if (dm) {
      select = true;
      choice = false;
    } else {
      select = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFF3F3F3),
        body: Center(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
                child: Text("What Coffee Maker are you using?",
                    style: TextStyle(
                        color: Color(0xFF4C748B),
                        fontFamily: 'Montserrat-Regular',
                        fontSize: 18)),
                padding: EdgeInsets.fromLTRB(0, 0, 0, 15)),
            //must be outside of container so the text can be outside of the box

            //Container to delegate width and height
            Container(
              //card goes within it
              child: Card(
                  //Column is used to be able to create multiple list tiles together
                  child: Column(
                    children: [
                      ListTile(
                        title: Text("French Press",
                            style: TextStyle(
                                color: Color(0xFF4C748B),
                                fontFamily: 'Montserrat-Medium',
                                fontSize: 14),
                            key: Key('french-press-text')),
                        onTap: () {
                          french_select();
                          wasSelected();
                        },
                        trailing: fp
                            ? Icon(
                                Icons.check,
                                color: Color(0xFF4C748B),
                                key: Key('french-press-icon'),
                              )
                            : null,
                        tileColor: Color(0xFFF3F3F3),
                        key: Key('french-press-option'),
                      ),
                      Divider(
                        color: Color(0xFF4C748B),
                        height: 5,
                        thickness: 1,
                      ),
                      ListTile(
                        title: Text("Drip Machine",
                            style: TextStyle(
                                color: Color(0xFF4C748B),
                                fontFamily: 'Montserrat-Medium',
                                fontSize: 14),
                            key: Key('drip-machine-text')),
                        onTap: () {
                          drip_select();
                          wasSelected();
                        },
                        trailing: dm
                            ? Icon(
                                Icons.check,
                                color: Color(0xFF4C748B),
                                key: Key('drip-machine-icon'),
                              )
                            : null,
                        tileColor: Color(0xFFF3F3F3),
                        key: Key('drip-machine-option'),
                      )
                    ],
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: Color(0xFF4C748B), width: 2))),
              width: 400,
            ),
            Padding(

                /* TEMPRORARILY GOING TO REMAIN HERE IN CASE CI IS REGRESSED OR SO
                child: FlatButton(
                
                //temp disabled
                  onPressed: null,
                  child: Text("Continue",
                      style: TextStyle(fontFamily: 'Montserrat', fontSize: 14)),
                  disabledColor: Color(0xFFE2E2E2),
                  disabledTextColor: Color(0xFF757474),
                  color: Color(0xFF4C748B),
                  textColor: Color(0xFFFFFFFF),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  minWidth: 280,
                  height: 46,
                  
                ), */
                child: TextButton(
                  child: Text("Continue",
                      style: TextStyle(
                          fontFamily: 'Montserrat-Regular',
                          fontSize: 14,
                          color:
                              (select ? Color(0xFFFFFFFF) : Color(0xFF757474))),
                      key: Key('continute-button-text')),
                  onPressed: select
                      ? () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      CupScreen(choice: choice)));
                        }
                      : null,
                  style: TextButton.styleFrom(
                      backgroundColor:
                          (select ? Color(0xFF4C748B) : Color(0xFFE2E2E2)),
                      minimumSize: Size(280, 46),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20))),
                  key: Key('continue-button'),
                ),
                padding: EdgeInsets.fromLTRB(0, 20, 0, 0)),
          ],
        )));
  }
}
