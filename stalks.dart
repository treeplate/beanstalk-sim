import 'beans.dart';
class BeanStalk {
  BeanStalk(this.rootBean) {
    _beans = [rootBean];
  }
  int get tallness => _height;
  int _height = 0;
  set _tallAmount(int to) {
    //print("to $to from $tallness");
    if(to == tallness) {
      //print("`return` ing ($tallness)");
      return;
    }
    if(to < tallness) {
      throw "Tried to shrink beans: internal/bean error";
    }
    //print("should be true: ${to > tallness}");
    _height++;
    _beans.add(rootBean.newBean(this));
    try {
      _tallAmount = to;
    } on String catch(e) {
      throw "Caught error: $e";
    }
  }
  int get _tallAmount => tallness;
  final Bean rootBean; 
  List<Bean> _beans;
  void grow() {
    _tallAmount += rootBean.growBy(this) - 1;
  }
  String toString() => "${1 + tallness} beans";
}