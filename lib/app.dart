import 'package:flutter/material.dart';
import 'package:city_turismo_p/features/screens/home_white_city.dart';

import 'l10n/app_localizations.dart';
import 'app/locale_state.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: appLocale,
      builder: (context, locale, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          locale: locale,

          localizationsDelegates:
              AppLocalizations.localizationsDelegates,

          supportedLocales:
              AppLocalizations.supportedLocales,

          home: const HomeWhiteCity(),
        );
      },
    );
  }
}