import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'choose_device_screen.dart';

class CupScreen extends StatefulWidget {
  const CupScreen({Key key, @required this.choice}) : super(key: key);

  final bool choice;

  @override
  State<CupScreen> createState() => _CupScreenState();
}

class _CupScreenState extends State<CupScreen> {
  bool fp;
  bool dm;
  bool input = false;
  final textFieldController = TextEditingController();

//if the key passed is true then the choice was french press
//else if it was false then the choice was drip machine

  void which() {
    if (widget.choice) {
      fp = widget.choice;
    } else {
      dm = widget.choice;
    }
  }

  void checkInput() {
    String inputText = textFieldController.text;

    if (inputText.length < 1) {
      input = false;
    } else {
      input = true;
    }
    setState(() {});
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
              child: Text("How many cups would you like?",
                  style: TextStyle(
                      color: Color(0xFF4C748B),
                      fontFamily: 'Montserrat-Regular',
                      fontSize: 18),
                  key: Key('cup-screen-text')),
              padding: EdgeInsets.fromLTRB(0, 0, 0, 15)),
          Container(
            child: Card(
              child: TextField(
                onChanged: (value) => checkInput(),
                controller: textFieldController,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 2, color: Color(0xFF4C748B)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(width: 2, color: Color(0xFF4C748B)),
                      borderRadius: BorderRadius.circular(10)),
                  fillColor: Color(0xFFF3F3F3),
                  filled: true,
                ),
                style: TextStyle(
                    color: Color(0xFF4C748B),
                    fontFamily: 'Montserrat-Medium',
                    fontSize: 16),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly
                ],
                key: Key('text-field'),
              ),
            ),
            width: 400,
          ),
          Padding(
              child: TextButton(
                child: Text("Continue",
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 14,
                        color: (input ? Color(0xFFFFFFFF) : Color(0xFF757474))),
                    key: Key('continute-button-text')),
                onPressed: input ? () {} : null,
                style: TextButton.styleFrom(
                    backgroundColor:
                        (input ? Color(0xFF4C748B) : Color(0xFFE2E2E2)),
                    minimumSize: Size(280, 46),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20))),
                key: Key('continue-button'),
              ),
              padding: EdgeInsets.fromLTRB(0, 20, 0, 0)),
        ],
      )),
    );
  }
}
