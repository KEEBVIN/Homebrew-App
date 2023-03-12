class CoffeeTools {

  
  // Input: number of cups (positive integer)
  // Output: number of ounces in a cup
  static double cupsToOunces(double cups) {
    if (cups <= 0) {
      throw ArgumentError();
    }
    return cups * 6;
  }
  //oz from cups to grams of water (int)
  static double ouncesToGrams(double oz){
    if(oz <= 0){
      throw ArgumentError();
    }

    return oz * 28.34;
  }

//returns grams needed of coffee for french press (int)
  static double french(double g){
    if (g <= 0) {
      throw ArgumentError();
    }
    double coffee = (g/14);
    String temp = coffee.toStringAsFixed(2);
    //only keeps numbers to 2 decimal places
    //ease of testing,
    coffee = double.parse(temp);
    return coffee;
  }

//returns grams needed of coffee for drip machine (int)
  static double drip(double g){
    if(g <= 0){
      throw ArgumentError();
    }
    double coffee = (g/17);
    String temp = coffee.toStringAsFixed(2);
    //only keeps numbers to 2 decimal places
    //ease of testing,
    coffee = double.parse(temp);
    return coffee;
  }

  
}
