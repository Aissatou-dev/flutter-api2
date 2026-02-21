import 'package:flutter/material.dart';
import 'package:flutter_api2/config/routeur.dart';
import 'package:flutter_api2/core/app_constants.dart';
import 'package:flutter_api2/core/localization/app_locale.dart';
import 'package:flutter_api2/core/theme/theme.dart';


void main(){
  runApp(MonApplication());

}
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //definir le titre de l'application
      title: AppConstants.titreApplication,

      //Supprimer le debug banner
      debugShowCheckedModeBanner: false,

      //les routes de l'application
      routes: Routeur.toutesLesRoutes,
      initialRoute: Routeur.routeAccueil,
      //definir la route par defaut
      onUnknownRoute: Routeur.routeParDefaut,

      //le theme de l'application
      theme : ThemePerson.modeClair,
      darkTheme: ThemePerson.modeSombre,
      themeMode: ThemeMode.system,

      //localisatiob de l'application
      locale: AppLocale.localeParDefaut,
      supportedLocales: AppLocale.toutesLesLocales,
      localizationsDelegates: AppLocale.delegates,
      localeResolutionCallback: AppLocale.resolutionLocaleParDefaut,
    );
  }
}