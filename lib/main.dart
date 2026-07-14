import 'package:app_api_rest_boutique/pages/page_accueil.dart';
import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:app_api_rest_boutique/utils/app_constants.dart';
import 'package:app_api_rest_boutique/utils/routeur.dart';
import 'package:app_api_rest_boutique/utils/theme_perso.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MonAppli());

}
class MonAppli extends StatelessWidget{
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: AppConstants.nomDeApplication,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemePerso.modeclair, // l attribut "theme" pour mode claire
      darkTheme:
       ThemePerso.modeSombre, // l attribut "darkTheme" pour mode sombre
      initialRoute: Routeur.routeInitiale,
      onUnknownRoute: (settings) => 
      MaterialPageRoute(builder: (context)=>PageAccueil()),
      routes: Routeur.routes,

    );
  }
}

