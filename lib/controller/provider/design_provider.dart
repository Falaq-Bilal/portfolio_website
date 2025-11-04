
import 'package:flutter/material.dart';

class DesignProvider extends ChangeNotifier{

  bool showMoreSites = false;
  bool showFeatures = false; 
  bool showIndustry = false; 
  bool showProjects = false; 
  bool showNominees = false;
  bool showAbout = false; 
   String currentSection = "home";

  show(){
    showMoreSites = !showMoreSites;
    notifyListeners(); 
  }

  show1(){
    showFeatures = !showFeatures;
    notifyListeners();
  }

  show2(){
    showIndustry = !showIndustry; 
    notifyListeners(); 

  }

  show3(){
    showProjects = !showProjects;
    notifyListeners(); 
    print("Projects"); 
  }

show4(){
  showNominees = !showNominees;
  print("nominees"); 
  notifyListeners(); 
}

show5(){
  showAbout =!showAbout; 
}

void changeSection(String section) {
    currentSection = section;
    notifyListeners();
  }



}