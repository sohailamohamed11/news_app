import 'package:flutter/material.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/model/articles_response.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news_app/utils/padding_extension.dart';
import 'package:news_app/utils/text_extension.dart';

class ArticleCard extends StatelessWidget {
  final Articles articles;

  const ArticleCard({required this.articles, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 1, color: context.color.primary),
      ),
      child: Column(
        children: [
          SizedBox(
            height: context.spacingHeight * .25,
            child: CachedNetworkImage(
              imageUrl: articles.urlToImage ?? "",
              placeholder:
                  (context, url) => Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error),
              imageBuilder:
                  (context, imageProvider) => Image(
                    image: imageProvider,
                    height: context.spacingHeight * 0.25,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
            ),
          ),
          SizedBox(height: context.spacingHeight * 0.01),
          Text(articles.title ?? "", style: context.textTheme.titleSmall),
          SizedBox(height: context.spacingHeight * 0.01),
          Row(
            children: [
              Expanded(
                child: Text(
                  articles.author ?? "",
                  style: context.textTheme.bodySmall!.copyWith(
                    color: AppColors.gray,
                  ),
                ),
              ),
              Text(
                articles.publishedAt ?? "",
                style: context.textTheme.bodySmall!.copyWith(
                  color: AppColors.gray,
                ),
              ),
              SizedBox(height: context.spacingHeight * 0.01),
            ],
          ),
        ],
      ).withHorizontalPadding(16),
    );
  }
}
