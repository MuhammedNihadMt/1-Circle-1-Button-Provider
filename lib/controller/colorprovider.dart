import 'package:flutter/material.dart';
import 'package:newproject1/model/colormodel.dart';

class Colorprovider extends ChangeNotifier {

  Colormodel colormodel = Colormodel(
   firstCircleColor : Colors.grey,
  );

  void changeFirstCircleColor (){
    colormodel.firstCircleColor = Colors.blue;
    notifyListeners();
  }
}