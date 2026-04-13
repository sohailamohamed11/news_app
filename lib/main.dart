import 'package:flutter/material.dart';
import 'package:news_app/core/app_themes.dart';
import 'package:news_app/ui/screens/home_screen.dart';
import 'package:news_app/ui/screens/search_screen.dart';
import 'package:news_app/ui/screens/splash_screen.dart';
import 'package:news_app/utils/provider.dart';
import 'package:provider/provider.dart';

import 'l10n/generated/app_localizations.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppConfigProvider(),
      child: const NewsApp(),
    ),
  );
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: provider.appTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      locale: Locale(provider.locale),
      supportedLocales: AppLocalizations.supportedLocales,
      routes: {
        SplashScreen.routeName: (context) => SplashScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
        SearchScreen.routeName: (context) => SearchScreen(),
      },
      initialRoute: SplashScreen.routeName,
    );
  }
}
