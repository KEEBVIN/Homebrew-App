class CoffeeTools {

  
  // Input: number of cups (positive integer)
  // Output: number of ounces in a cup
  static int cupsToOunces(int cups) {
    if (cups <= 0) {
      throw ArgumentError();
    }
    return cups * 6;
  }
  //oz from cups to grams of water (int)
  static int ouncesToGrams(int oz){
    if(oz <= 0){
      throw ArgumentError();
    }

    return oz * 28;
  }

//returns grams needed of coffee for french press (int)
  static int french(int g){
    if (g <= 0) {
      throw ArgumentError();
    }
    int coffee = (g/14).round();
    return coffee;
  }

//returns grams needed of coffee for drip machine (int)
  static int drip(int g){
    if(g <= 0){
      throw ArgumentError();
    }
    int coffee = (g/17).round();
    return coffee;
  }

  
}
