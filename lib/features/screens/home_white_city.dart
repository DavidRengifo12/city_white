

import 'package:city_turismo_p/features/screens/selection_city_screen.dart';
import 'package:city_turismo_p/features/widgets/button_home.dart';
import 'package:city_turismo_p/features/widgets/loading_views.dart';
import 'package:flutter/material.dart';
import 'package:city_turismo_p/app/locale_state.dart';
import '../../l10n/app_localizations.dart';

class HomeWhiteCity extends StatelessWidget {
  const HomeWhiteCity({super.key});

  void navigateToLoading(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const LoadingScreen(),
    ),
  );
}


  @override
  Widget build(BuildContext context) {

    //Declaracion de variable para obtener la traduccion del idioma
    final l10n = AppLocalizations.of(context)!;

    

    return Scaffold(
      //Barra de idiomas
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          //Menu Para cambiar los idiomas
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (language) {
              appLocale.value = Locale(language);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'es',
                child: Text(l10n.spanish),
              ),
              PopupMenuItem(
                value: 'en',
                child: Text(l10n.english),
              ),
            ],
          ),
        ],
      ),
      //Cuerpo de la aplicacion con traducciones
      body: Padding(
        padding: const EdgeInsetsGeometry.all(24),
        
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [

            //Texto de traducion de los paises
            Text(l10n.countryCity),

            //Espacio entre textos y widgets
            SizedBox(height: 14,),

            //Screen del buscador de lugares
            SelectionCityScreen(
              onSelected: (cityes) {
                debugPrint('Ciudad encontrada: $cityes');
              },
            ),

            SizedBox(height: 16,),

            //Botones horizontales
            Row(
              children: [
                Expanded(
                  child: 
                  ButtonHome(
                    title: l10n.buttonLearn,
                    //Navegacion a la siguiente vista
                    onPressed: () => navigateToLoading(context)
                  )
                ),

                SizedBox(width: 24,),


            ButtonHome(title: l10n.buttonUnity),
            //CXomentarios
                Expanded(
                  child: ButtonHome(title: l10n.buttonUnity)
                ),
              ],
            ),

            
          ],
        ) 
      ),
    );
  }
}