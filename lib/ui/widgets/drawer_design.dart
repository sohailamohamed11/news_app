import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:news_app/utils/padding_extension.dart';
import 'package:news_app/utils/text_extension.dart';

class DrawerDesign extends StatelessWidget {
  final Function goToHome;
  const DrawerDesign({required this.goToHome,super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DrawerHeader(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(color: context.color.primary),
          child: Text(
            textAlign: TextAlign.center,
            context.locale.newsApp,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: context.color.surface,
            ),
          ),
        ),
        Row(
          spacing: 10,
          children: [
            Icon(
              EvaIcons.home_outline,
              color: context.color.primary,
              size: 30,
            ),
            GestureDetector(
              onTap: (){
                goToHome();
              },
              child: Text(
                context.locale.goToHome,
                style: context.textTheme.titleLarge!.copyWith(
                  color: context.color.primary,
                ),
              ),
            ),
          ],
        ).withSymmetricPadding(16),
        Divider(
          thickness: 3,
          color: context.color.primary,
        ).withHorizontalPadding(16),
        Row(
          spacing: 10,
          children: [
            Icon(
              EvaIcons.color_palette_outline,
              color: context.color.primary,
              size: 30,
            ),
            Text(
              context.locale.theme,
              style: context.textTheme.headlineSmall!.copyWith(
                color: context.color.primary,
              ),
            ),
          ],
        ).withSymmetricPadding(16),
        Container(
          padding: context.withPadding(10),
          margin: context.withMargin(16),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(width: 2,color: context.color.primary),
            borderRadius: BorderRadius.circular(16),

          ),
          child: DropdownButton<ThemeMode>(
            isExpanded: true,
            underline: SizedBox(),

            value: context.provider.appTheme,
            items: [
              DropdownMenuItem(
                value: ThemeMode.dark,
                child: Text(context.locale.darkMode,style: context.textTheme.titleLarge,),
              ),
              DropdownMenuItem(
                value: ThemeMode.light,
                child: Text(context.locale.lightMode,style: context.textTheme.titleLarge),
              ),
            ],
            onChanged:
                (value) =>
                context.provider.changeTheme(value ?? ThemeMode.dark),
          ),
        ),
        Divider(
          thickness: 3,
          color: context.color.primary,
        ).withHorizontalPadding(16),
        Row(
          spacing: 10,
          children: [
            Icon(
              IonIcons.earth,
              color: context.color.primary,
              size: 30,
            ),
            Text(
              context.locale.language,
              style: context.textTheme.headlineSmall!.copyWith(
                color: context.color.primary,
              ),
            ),
          ],
        ).withSymmetricPadding(16),
        Container(
          padding: context.withPadding(10),
          margin: context.withMargin(16),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(width: 2,color: context.color.primary),
            borderRadius: BorderRadius.circular(16),

          ),
          child: DropdownButton<String>(
            isExpanded: true,
            underline: SizedBox(),
            value: context.provider.locale,
            items: [
              DropdownMenuItem(
                value: "en",
                child: Text(context.locale.english,style: context.textTheme.titleLarge,),
              ),
              DropdownMenuItem(
                value: 'ar',
                child: Text(context.locale.arabic,style: context.textTheme.titleLarge),
              ),
            ],
            onChanged:
                (value) =>
                context.provider.changeLocale(value ?? 'en'),
          ),
        ),
      ],
    );
  }
}
