import 'package:flutter/material.dart';
import 'package:news_app/l10n/generated/app_localizations.dart';
import 'package:news_app/utils/provider.dart';
import 'package:provider/provider.dart';

extension ThemeExtension on BuildContext {
  ColorScheme get color => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

  AppLocalizations get locale => AppLocalizations.of(this)!;

  ThemeData get theme => Theme.of(this);

  double get spacingHeight => MediaQuery.sizeOf(this).height;

  double get spacingWidth => MediaQuery.sizeOf(this).width;

  AppConfigProvider get provider => Provider.of<AppConfigProvider>(this,listen: false);

  EdgeInsets withMargin(double margin) => EdgeInsets.all(margin);

  EdgeInsets withPadding(double padding) => EdgeInsets.all(padding);
}
