import 'package:flutter/material.dart';
import 'package:news_app/utils/provider.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = "/SplashString";

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3)).then((value) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Spacer(),
            Center(
              child: Image.asset(
                "assets/images/${provider.isDark() ? "dark_news_logo.png"
                    : "light_news_logo.png"}",
              ),
            ),
            Spacer(),
            Center(
              child: Image.asset(
                "assets/images/${provider.isDark() ? "dark_news_branding.png"
                    : "light_branding_logo.png"}",

                width: MediaQuery.sizeOf(context).width * 0.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
