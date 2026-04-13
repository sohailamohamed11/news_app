import 'package:flutter/material.dart';
import 'package:news_app/model/category_dm.dart';
import 'package:news_app/utils/padding_extension.dart';
import 'package:news_app/utils/text_extension.dart';

import '../../core/app_colors.dart';

class CategoryCard extends StatelessWidget {
  final CategoryDM category;
  final Function(CategoryDM) onPressed;

  CategoryCard({required this.category,required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        onPressed(category);
      },
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.asset(
              context.provider.isDark()
                  ? category.lightImagePath
                  : category.darkImagePath,
            ),
          ),
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment:
                  context.provider.isEn()
                      ? category.isRTL
                          ? CrossAxisAlignment.start
                          : CrossAxisAlignment.end
                      : category.isRTL
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
              children: [
                Row(),
                Text(
                  context.provider.isEn() ? category.nameEN : category.nameAR,
                  style: context.textTheme.headlineLarge!.copyWith(
                    color:
                        context.provider.isDark()
                            ? AppColors.black
                            : AppColors.white,
                  ),
                ).withVerticalPadding(16),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.gray,
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  child: Directionality(
                    textDirection:
                        category.isRTL ? TextDirection.rtl : TextDirection.ltr,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          context.locale.viewAll,
                          style: context.textTheme.titleLarge,
                        ).withHorizontalPadding(16),
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: context.color.surface,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.arrow_forward_ios_outlined),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ).withPaddingAll(16),
          ),
        ],
      ).withHorizontalPadding(16),
    );
  }
}
