import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homebrew/screens/recommendation_screen.dart';
import 'package:homebrew/utils/coffee_tools.dart';
import 'choose_device_screen.dart';

class CupScreen extends StatefulWidget {
  const CupScreen({Key key, @required this.choice}) : super(key: key);

  final int choice;

  @override
  State<CupScreen> createState() => _CupScreenState();
}

class _CupScreenState extends State<CupScreen> {
  bool fp;
  bool dm;
  bool input = false;
  final textFieldController = TextEditingController();
  double coffee;
  double water;
  double amount;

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
                        fontFamily: 'Montserrat-Regular',
                        fontSize: 14,
                        color: (input ? Color(0xFFFFFFFF) : Color(0xFF757474))),
                    key: Key('continute-button-text')),
                onPressed: input
                    ? () {
                        //amount input by the user
                        amount = double.parse(textFieldController.text);
                        //amount of water that is desired (cups)
                        water = CoffeeTools.cupsToOunces(amount);
                        //amount of water that is desired (grams)
                        water = CoffeeTools.ouncesToGrams(water);

                        if (widget.choice == 1) {
                          coffee = CoffeeTools.french(water);
                        } else if (widget.choice != 1) {
                          coffee = CoffeeTools.drip(water);
                        }

                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => recommendation(
                                    coffee: coffee, water: water)));
                      }
                    : null,
                style: TextButton.styleFrom(
                    backgroundColor:
                        (input ? Color(0xFF4C748B) : Color(0xFFE2E2E2)),
                    minimumSize: Size(280, 46),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20))),
                key: Key('continue-button-cup'),
              ),
              padding: EdgeInsets.fromLTRB(0, 20, 0, 0)),
        ],
      )),
    );
  }
}
