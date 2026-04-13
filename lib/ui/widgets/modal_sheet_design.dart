import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/api/api_calls.dart';
import 'package:news_app/model/articles_response.dart';
import 'package:news_app/utils/padding_extension.dart';
import 'package:news_app/utils/text_extension.dart';

class ModalBottomSheet extends StatefulWidget {
  final Articles article;

  const ModalBottomSheet({required this.article, super.key});

  @override
  State<ModalBottomSheet> createState() => _ModalBottomSheetState();
}

class _ModalBottomSheetState extends State<ModalBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CachedNetworkImage(
          imageUrl: widget.article.urlToImage ?? "",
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
        SizedBox(height: context.spacingHeight * 0.03),
        Text(
          widget.article.description ?? "",
          style: context.textTheme.bodySmall!.copyWith(
            color: context.color.surface,
          ),
        ),
       Spacer(),
        ElevatedButton(
          onPressed: () async{
              Navigator.pop(context);
              await APIManager().launchURL(widget.article.url??"");
          },
          style: ElevatedButton.styleFrom(
            fixedSize: Size(double.infinity, context.spacingHeight * 0.07),
            backgroundColor: context.color.surface,
            foregroundColor: context.color.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(context.locale.viewFullArticle,style: context.textTheme.titleLarge,),
        ).withVerticalPadding(8),
      ],
    ).withSymmetricPadding(16);
  }
}
