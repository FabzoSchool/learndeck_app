import 'package:flutter/material.dart';

class PurchaseProvider extends ChangeNotifier {
  String courseName = "KTET 3 PHYSICAL SCIENCE [RECORDED + LIVE]";
  String imageUrl =
      "https://img.freepik.com/free-photo/teacher-explaining-lesson-online-class_23-2149041575.jpg";

  double price = 3200;
  double discount = 0;

  // ✅ Subtotal = price
  double get subtotal => price;

  // ✅ Final total after discount
  double get total => price - discount;

  void applyDiscount(double value) {
    discount = value;
    print("🔹 Discount applied: ₹$discount");
    notifyListeners();
  }

  void resetCart() {
    discount = 0;
    notifyListeners();
  }
}
