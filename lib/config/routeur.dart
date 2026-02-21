import 'package:flutter/material.dart';
import 'package:flutter_api2/view/accueil.dart';
abstract class Routeur {

  //definir les routes de l' aplication
  static const String routeAccueil='/page-accueil';

   //definir la map des routes
   static final Map<String, WidgetBuilder> toutesLesRoutes ={
     routeAccueil:(context)=>PageAccueil(),
   
   };
   static Route<dynamic> routeParDefaut(RouteSettings){
    return MaterialPageRoute(builder: (context)=>PageAccueil());
   }
}