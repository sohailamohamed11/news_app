import 'package:flutter/material.dart';
import 'package:news_app/model/category_dm.dart';
import 'package:news_app/ui/screens/search_screen.dart';
import 'package:news_app/ui/tabs/home_tab.dart';
import 'package:news_app/ui/tabs/news_tab.dart';
import 'package:news_app/ui/widgets/drawer_design.dart';
import 'package:news_app/utils/padding_extension.dart';
import 'package:news_app/utils/text_extension.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/HomeScreen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryDM? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: DrawerDesign(
          goToHome: () {
            setState(() {
              selectedCategory = null;
            });
            Navigator.pop(context);
          },
        ),
      ),
      appBar: AppBar(
        title: Text(
          selectedCategory == null
              ? context.locale.home
              : context.provider.isEn()
              ? selectedCategory!.nameEN
              : selectedCategory!.nameAR,
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
             Navigator.pushNamed(context, SearchScreen.routeName);
            },
            child: Icon(Icons.search_rounded).withPaddingAll(13),
          ),
        ],
      ),
      body:
          selectedCategory == null
              ? HomeTab(
                onCardPressed: (category) {
                  setState(() {
                    selectedCategory = category;
                  });
                },
              )
              : NewsTab(category: selectedCategory!),
    );
  }
}
