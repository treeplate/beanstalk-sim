import 'all.dart';
class TestBean extends Bean {
  int growBy(BeanStalk stalk) {
    return 2;   
  }
  Bean newBean(BeanStalk stalk) => TestBean();
  String toString() => "TestBean";
}
class OtherTestBean extends Bean {
  int growBy(BeanStalk stalk) {
    return 3;   
  }
  Bean newBean(BeanStalk stalk) => OtherTestBean();
  String toString() => "OtherTestBean";
}
void test() {
  print("Basic tests:");
  BeanStalk tester = BeanStalk(TestBean());
  makesure(tester.toString() == "1 beans", "toString test: Expected \"1 beans\" but got \"$tester\".");
  tester.grow();
  makesure(tester.toString() == "2 beans", "grow test: Expected \"2 beans\" but got \"$tester\".");
  BeanStalk otherTester = BeanStalk(OtherTestBean());
  makesure(otherTester.toString() == "1 beans", "toString test: Expected \"1 beans\" but got \"$otherTester\".");
  otherTester.grow();
  makesure(otherTester.toString() == "3 beans", "grow test: Expected \"3 beans\" but got \"$otherTester\".");
  print("Passed!");
  print("BlackBean tests:");
  BeanStalk blackBeanTester = BeanStalk(BlackBean());
  makesure(blackBeanTester.toString() == "1 beans", "toString test: Expected \"1 beans\" but got \"$blackBeanTester\".");
  blackBeanTester.grow();
  makesure(blackBeanTester.toString() == "20 beans", "grow test: Expected \"20 beans\" but got \"$blackBeanTester\".");
  print("Passed.");
  print("SpecialBean tests:");
  BeanStalk specialBeanTester = BeanStalk(SpecialBean());
  makesure(specialBeanTester.toString() == "1 beans", "toString test: Expected \"1 beans\" but got \"$specialBeanTester\".");
  specialBeanTester.grow();
  specialBeanTester.grow();
  specialBeanTester.grow();
  makesure(specialBeanTester.toString() == "8 beans", "grow test: Expected \"5 beans\" but got \"$specialBeanTester\".");
  print("Passed.");
}

void makesure(bool condition, String message) {
  if(!condition) {
    throw message;
  }
}  