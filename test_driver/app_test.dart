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
    test("should give recommendation for French Press", () async {
      // your code here

      //grab the text for french press to identify it on screen
      final frenchpresstextfinder = find.byValueKey('french-press-text');
      //we expect to see the text "french press" on the screen
      expect(await driver.getText(frenchpresstextfinder), "French Press");
    });

    //when i tap french press and tap continue i should see the enter cup screen
    test("Should see the Cup Input Screen after selecting French Press option ",
        () async {
      //grabbing the option button and continue button keys
      final frenchpressbtnfinder = find.byValueKey('french-press-option');
      final continuebtn = find.byValueKey('continue-button');

      await driver.tap(frenchpressbtnfinder);
      await driver.tap(continuebtn);

      //after selecting a choice and tapping continue we should see the newly added screen

      final cuptext = find.byValueKey('cup-screen-text');

      expect(await driver.getText(cuptext), "How many cups would you like?");
    });

    test(
        "Should be on the Recommendation screen after inputting amount of cups desired",
        () async {
      //grab text field, continue button
      final textfieldfinder = find.byValueKey('text-field');
      final continuebtn = find.byValueKey('continue-button-cup');
      //enter 5 in the text field
      await driver.tap(textfieldfinder);
      await driver.enterText('5');
      //tap continue
      await driver.tap(continuebtn);

      final reccomendtextfinder = find.byValueKey('recommended-text');
      final coffeetextfinder = find.byValueKey('coffee-text');
      final watertextfinder = find.byValueKey('water-text');
      //should see recommendation text

      expect(await driver.getText(reccomendtextfinder), 'Recommended');
      expect(
          await driver.getText(coffeetextfinder), '61g - course ground coffee');
      expect(await driver.getText(watertextfinder), '850g - water');

      //needed to proc the drip machine tests
      final donebtnfinder = find.byValueKey('done-button');

      await driver.tap(donebtnfinder);
    });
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

    test("Should see the Cup Input Screen after selecting Drip Machine option ",
        () async {
      //grabbing the option button and continue button keys
      final dripbtnfinder = find.byValueKey('drip-machine-option');
      final continuebtn = find.byValueKey('continue-button');

      await driver.tap(dripbtnfinder);
      await driver.tap(continuebtn);

      //after selecting a choice and tapping continue we should see the newly added screen

      final cuptext = find.byValueKey('cup-screen-text');

      expect(await driver.getText(cuptext), "How many cups would you like?");
    });

    test("Should be on reccomendation screen after inputting 5 cups", () async {
      final textfieldfinder = find.byValueKey('text-field');
      final continuebtn = find.byValueKey('continue-button-cup');
      //enter 5 in the text field
      await driver.tap(textfieldfinder);
      await driver.enterText('5');
      //tap continue
      await driver.tap(continuebtn);

      final reccomendtextfinder = find.byValueKey('recommended-text');
      final coffeetextfinder = find.byValueKey('coffee-text');
      final watertextfinder = find.byValueKey('water-text');
      //should see recommendation text

      expect(await driver.getText(reccomendtextfinder), 'Recommended');
      expect(
          await driver.getText(coffeetextfinder), '50g - course ground coffee');
      expect(await driver.getText(watertextfinder), '850g - water');

      //needed to proc the drip machine tests
      final donebtnfinder = find.byValueKey('done-button');

      await driver.tap(donebtnfinder);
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
      await driver.tap(continuebtnfinder);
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
    test("should not advance from Choose Cups Screen without cups", () async {
      // Given I chose "French Press" on the Coffee Device Selection Screen
      //grabbing the option button and continue button keys
      final frenchpressbtnfinder = find.byValueKey('french-press-option');
      final dripmachinebtnfinder = find.byValueKey('drip-machine-option');
      final continuebtn = find.byValueKey('continue-button');
      final continuecupbtn = find.byValueKey('continue-button-cup');
      //tapping on our selection and continue button
      await driver.tap(frenchpressbtnfinder);
      await driver.tap(continuebtn);

      //we advance to the cup screen and should see the cup text
      final cuptext = find.byValueKey('cup-screen-text');
      //continue button in the cup selection screen
      final continuebtncup = find.byValueKey('continue-button-cup');
      //we tap on the continue button again without inputting anything
      await driver.tap(continuebtncup);

      //expect to stay in the same screen
      expect(await driver.getText(cuptext), "How many cups would you like?");

      //we got back to the selection screen
      final backbtnfinder = find.byValueKey('back-button');
      await driver.tap(backbtnfinder);

      /*
      Given I chose "Drip Machine" on the Coffee Device Selection Screen
      And I advanced to the Choose Cups Screen
      When I press "Continue"
      Then I expect to still be on the Choose Cups Screen
    */
      await driver.tap(dripmachinebtnfinder);
      await driver.tap(continuebtn);

      await driver.tap(continuecupbtn);

      //expect to stay on the same screen
      expect(await driver.getText(cuptext), "How many cups would you like?");

      //setup for next test
      await driver.tap(backbtnfinder);
    });
  });

  group('Back Button', () {
    //make up your own tests to check that the back button works
    //on every page
    test(
        "going to the last page then pressing the back button until the selection screen,",
        () async {
      final frenchpressbtnfinder = find.byValueKey('french-press-option');
      final frenchpresstextfinder = find.byValueKey('french-press-text');
      final continuebtn = find.byValueKey('continue-button');
      final continuecupbtn = find.byValueKey('continue-button-cup');
      final backbtn = find.byValueKey('back-button');

      final cuptext = find.byValueKey('cup-screen-text');
      //selecting device and continuing onto the cup screen
      await driver.tap(frenchpressbtnfinder);
      await driver.tap(continuebtn);

      //in the cup input screen
      final textfieldfinder = find.byValueKey('text-field');
      await driver.tap(textfieldfinder);
      await driver.enterText('20');

      //after inputting 5 we should be at the last screen
      await driver.tap(continuecupbtn);

      //now we hit the back button
      await driver.tap(backbtn);
      expect(await driver.getText(cuptext), "How many cups would you like?");

      await driver.tap(backbtn);
      expect(await driver.getText(frenchpresstextfinder), "French Press");
    });
  });
}
