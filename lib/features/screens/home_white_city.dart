
import 'package:city_turismo_p/features/widgets/button_home.dart';
import 'package:flutter/material.dart';
import 'package:city_turismo_p/app/locale_state.dart';
import '../../l10n/app_localizations.dart';

class HomeWhiteCity extends StatelessWidget {
  const HomeWhiteCity({super.key});

  @override
  Widget build(BuildContext context) {

    //Declaracion de variable para obtener la traduccion del idioma
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      //Barra de idiomas
      appBar: AppBar(
        title: Text(l10n.appName),
        leading: IconButton(onPressed: null, icon: Icon(Icons.home)),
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.home),

            SizedBox(height: 24,),

            Text(l10n.destinations),

            ButtonHome(title: l10n.buttonUnity),
            //CXomentarios

            
          ],
        ) 
      ),
    );
  }
}