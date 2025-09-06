// TODO: GreenBean, PintoBean

import 'stalks.dart';
abstract class Bean {
  int growBy(BeanStalk stalk);
  Bean newBean(BeanStalk stalk);
}

class BlackBean extends Bean {
  int growBy(BeanStalk stalk) {
    //print("BlackBean growBy: ${20 - stalk.tallness}");
    return (20 - (stalk.tallness / 2)).round(); // approaches 40
  }
  Bean newBean(BeanStalk stalk) => BlackBean();
  String toString() => "BlackBean";
}

class SpecialBean extends Bean {
  int growBy(BeanStalk stalk) {
    //print("SpecialBean: ${stalk.tallness}");
    return stalk.tallness + 2;   
  }
  Bean newBean(BeanStalk stalk) => SpecialBean();
  String toString() => "SpecialBean";
}