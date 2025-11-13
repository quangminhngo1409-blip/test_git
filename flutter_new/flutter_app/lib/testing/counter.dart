import 'package:flutter/foundation.dart'; // cần để dùng ChangeNotifier

class CounterProvider with ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;           // tăng giá trị
    notifyListeners();  // thông báo cho các widget đang "nghe"
  }
}
