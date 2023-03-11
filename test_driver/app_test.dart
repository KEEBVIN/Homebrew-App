// Imports the Flutter Driver API.

import 'package:flutter_driver/flutter_driver.dart';
import 'package:test/test.dart';

void main() {
  FlutterDriver driver;

  // Connect to the Flutter driver before running any tests.
  setUpAll(() async {
    driver = await FlutterDriver.connect();
  });

  // Close the connection to the driver after the tests have completed.
  tearDownAll(() async {
    if (driver != null) {
      driver.close();
    }
  });
  group('Happy Paths', () {
    /*
      Given I am on the Coffee Device Selection Screen
      When I tap "French Press"
      And I tap "Continue"
      And I enter "5"
      And I tap "Continue"
      Then I should see "63g - course ground coffee"
      And I should see "887g - water"
    */

    //Given i am on the coffee device selection screen
    test("should give recommendation for French Press",  () async{
      // your code here

      //grab the text for french press to identify it on screen
      final frenchpresstextfinder = find.byValueKey('french-press-text');
      //we expect to see the text "french press" on the screen
      expect(await driver.getText(frenchpresstextfinder), "French Press");

    }, skip: true);

  //when i tap french press and tap continue i should see the enter cup screen
    test("Should see the Cup Input Screen after selecting French Press option ", () async{
      //grabbing the option button and continue button keys
      final  frenchpressbtnfinder = find.byValueKey('french-press-option');
      final continuebtn = find.byValueKey('continue-button');

      driver.tap(frenchpressbtnfinder);
      driver.tap(continuebtn);

      //after selecting a choice and tapping continue we should see the newly added screen

      final cuptext = find.byValueKey('cup-screen-text');

      expect(await driver.getText(cuptext), "How many cups would you like?");

    }, skip: true);
    /*
      Given I am on the Coffee Device Selection Screen
      When I tap "Drip Machine"
      And I tap "Continue"
      And I enter "5"
      And I tap "Continue"
      Then I should see "52g - medium ground coffee"
      And I should see "887g - water"
    */
    test("should give recommendation for Drip Machine", () async {
      //your code here
      //grab the text for drip machine
      final dripmachinetextfinder = find.byValueKey('drip-machine-text');
      //expect to see the text 'drip machine' on the screen
      expect(await driver.getText(dripmachinetextfinder), 'Drip Machine');
    });

     test("Should see the Cup Input Screen after selecting Drip Machine option ", () async{
      //grabbing the option button and continue button keys
      final  dripbtnfinder = find.byValueKey('drip-machine-option');
      final continuebtn = find.byValueKey('continue-button');

      driver.tap(dripbtnfinder);
      driver.tap(continuebtn);

      //after selecting a choice and tapping continue we should see the newly added screen

      final cuptext = find.byValueKey('cup-screen-text');

      expect(await driver.getText(cuptext), "How many cups would you like?");

    });
  });

  group('Sad Paths', () {
    /*
      Given I am on the Coffee Device Selection Screen
      When I press "Continue"
      Then I expect to still be on the Coffee Device Selection Screen
    */
    test("should not advance from Choose Device Screen without a selection",
        () async {
          //we get the key for continue button and its text
          final continuebtnfinder = find.byValueKey('continue-button');
          final dripmachinetxtfinder = find.byValueKey('drip-machine-text');
          //it should try and tap the continue button without making a selection
            driver.tap(continuebtnfinder);
          //we should still be on the same screen by checking something that belongs to this particular screen,
          //in this case its one of the selections
          expect(await driver.getText(dripmachinetxtfinder), 'Drip Machine');
          
      //your code here
    });

    /*
      Given I chose "French Press" on the Coffee Device Selection Screen
      And I advanced to the Choose Cups Screen
      When I press "Continue"
      Then I expect to still be on the Choose Cups Screen
    */
    test("should not advance from Choose Cups Screen without cups", () {
      //your code here
    }, skip: true);

    /*
      Given I chose "French Press" on the Coffee Device Selection Screen
      And I advanced to the Choose Cups Screen
      When I enter "-1"
      And I press "Continue"
      Then I expect to still be on the Choose Cups Screen
    */
    test("should not advance from Choose Cups Screen with negative cup amount",
        () {
      //your code here
    }, skip: true);

    /*
      Given I chose "French Press" on the Coffee Device Selection Screen
      And I advanced to the Choose Cups Screen
      When I enter "a"
      And I press "Continue"
      Then I expect to still be on the Choose Cups Screen
    */
    test(
        "should not advance from Choose Cups Screen with letter for cup amount",
        () {
      //your code here
      //if you can restrict the keyboard to numbers only you can delete this test
    }, skip:true);

    /*
      Given I chose "Drip Machine" on the Coffee Device Selection Screen
      And I advanced to the Choose Cups Screen
      When I press "Continue"
      Then I expect to still be on the Choose Cups Screen
    */
    test("should not advance from Choose Cups Screen without cups", () {
      //your code here
    }, skip:true);

    /*
      Given I chose "Drip Machine" on the Coffee Device Selection Screen
      And I advanced to the Choose Cups Screen
      When I enter "-1"
      And I press "Continue"
      Then I expect to still be on the Choose Cups Screen
    */
    test("should not advance from Choose Cups Screen with negative cup amount",
        () {
      //your code here
    }, skip: true);

    /*
      Given I chose "Drip Machine" on the Coffee Device Selection Screen
      And I advanced to the Choose Cups Screen
      When I enter "a"
      And I press "Continue"
      Then I expect to still be on the Choose Cups Screen
    */
    test(
        "should not advance from Choose Cups Screen with letter for cup amount",
        () {
      //your code here
      //if you can restrict the keyboard to numbers only you can delete this test
    });
  }, skip: true);

  group('Back Button', () {
    //make up your own tests to check that the back button works
    //on every page
  });
}
