import 'package:homebrew/utils/coffee_tools.dart';
import 'package:test/test.dart';

void main() {
  group("cupsToOunces", () {
    test('calculates ounces on 1 cup', () {
      var ounces = CoffeeTools.cupsToOunces(1);
      expect(ounces, 6);
    });

    test('calculates ounces on positive number of cups', () {
      var ounces = CoffeeTools.cupsToOunces(4);
      expect(ounces, 24);
    });

    test('throws ArgumentError on zero', () {
      expect(() => CoffeeTools.cupsToOunces(0), throwsArgumentError);
    });

    test('throws ArgumentError on negative number', () {
      expect(() => CoffeeTools.cupsToOunces(-1), throwsArgumentError);
    });
  });

  group("Ounces to Grams", () {
    test('calculates grams on 1 cup', () {
      var ounces = CoffeeTools.cupsToOunces(1);
      var grams = CoffeeTools.ouncesToGrams(ounces);
      //6oz * 28 = 168grams
      expect(grams, 170.04);
    });

    test('calculates grams on positive number of cups', () {
      var ounces = CoffeeTools.cupsToOunces(4);
      var grams = CoffeeTools.ouncesToGrams(ounces);
      //4 * 6 * 28 = 672
      expect(grams, 680.16);
    });

    test('throws ArgumentError on zero', () {
      expect(() => CoffeeTools.ouncesToGrams(0), throwsArgumentError);
    });

    test('throws ArgumentError on negative number', () {
      expect(() => CoffeeTools.ouncesToGrams(-1), throwsArgumentError);
    });
  });

group("French press Coffee Tool", () {
    test('calculates coffee grams on 1 cup', () {
      var ounces = CoffeeTools.cupsToOunces(1);
      var grams = CoffeeTools.ouncesToGrams(ounces);
      var amt = CoffeeTools.french(grams);
      //6oz * 28.34 = 170.04 grams
      //170.04/14 = 12.15 grams of coffee
      expect(amt, 12.15);
    });

    test('calculates coffee grams on positive number of cups', () {
      var ounces = CoffeeTools.cupsToOunces(4);
      var grams = CoffeeTools.ouncesToGrams(ounces);
      var amt = CoffeeTools.french(grams);
      //4 * 6 * 28.34 = 680.16
      //680.16/14 = 48.58
      expect(amt, 48.58);
    });

    test('throws ArgumentError on zero', () {
      expect(() => CoffeeTools.french(0), throwsArgumentError);
    });

    test('throws ArgumentError on negative number', () {
      expect(() => CoffeeTools.french(-1), throwsArgumentError);
    });
  });
  
  group("Drip Machine Coffee Tool", () {
    test('calculates coffee grams on 1 cup', () {
      var ounces = CoffeeTools.cupsToOunces(1);
      var grams = CoffeeTools.ouncesToGrams(ounces);
      var amt = CoffeeTools.drip(grams);
      //6oz * 28.34 = 170.04grams
      // 170.04 / 17 = 10 grams
      expect(amt, 10.00);
    });

    test('calculates coffee grams on positive number of cups', () {
      var ounces = CoffeeTools.cupsToOunces(4);
      var grams = CoffeeTools.ouncesToGrams(ounces);
      var amt = CoffeeTools.drip(grams);
      //4 * 6 * 28.34 = 680.16
      //680.16 / 17 = 40.01
      expect(amt, 40.01);
    });

    test('throws ArgumentError on zero', () {
      expect(() => CoffeeTools.drip(0), throwsArgumentError);
    });

    test('throws ArgumentError on negative number', () {
      expect(() => CoffeeTools.drip(-1), throwsArgumentError);
    });
  });
}
