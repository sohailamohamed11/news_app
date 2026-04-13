import 'package:flutter/material.dart';
import 'package:news_app/model/category_dm.dart';
import 'package:news_app/utils/padding_extension.dart';
import 'package:news_app/utils/text_extension.dart';

import '../widgets/category_card.dart';

class HomeTab extends StatelessWidget {
  final Function(CategoryDM) onCardPressed;
  const HomeTab({required this.onCardPressed,super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text(
          context.locale.goodMorning,
          style: context.textTheme.headlineMedium,
        ).withHorizontalPadding(16),
        SizedBox(height: context.spacingHeight * 0.06),
        for (CategoryDM category in categories)
          Column(
            children: [
              CategoryCard(category: category,onPressed: onCardPressed,),
              SizedBox(height: context.spacingHeight * 0.03),
            ],
          ),
      ],
    );
  }
}
