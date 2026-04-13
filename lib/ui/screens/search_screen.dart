import 'package:flutter/material.dart';
import 'package:news_app/api/api_calls.dart';
import 'package:news_app/model/articles_response.dart';
import 'package:news_app/utils/padding_extension.dart';
import 'package:news_app/utils/text_extension.dart';

import '../widgets/article_card.dart';
import '../widgets/modal_sheet_design.dart';

class SearchScreen extends StatefulWidget {
  static const String routeName = "/SearchScreen";

  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Future<ArticlesResponse>? _articlesFuture;
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.locale.searchScreen),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            TextFormField(
              onChanged: (String input) {
                setState(() {
                  if (input.isNotEmpty) {
                    _articlesFuture = APIManager().searchArticles(input);
                  } else {
                    _articlesFuture = null;
                  }
                });
              },
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: context.color.primary),
                suffixIcon: GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    setState(() {
                      _articlesFuture = null;
                    });
                  },
                  child: Icon(Icons.close, color: context.color.primary),
                ),
                hintStyle: context.textTheme.titleMedium,
                hintText: context.locale.search,
                filled: true,
                fillColor: Colors.transparent,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    width: 2,
                    color: context.color.primary,
                  ),
                ),
              ),
            ).withPaddingAll(8),
            Expanded(
              child: FutureBuilder<ArticlesResponse>(
                future: _articlesFuture,
                builder: (context, articlesSnapshot) {
                  if (_articlesFuture == null) {
                    return Center(
                      child: Text(context.locale.searchForArticle),
                    );
                  }
                  if (articlesSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (articlesSnapshot.hasError) {
                    return Center(
                      child: Text(articlesSnapshot.error.toString()),
                    );
                  } else if (articlesSnapshot.hasData) {
                    var articles = articlesSnapshot.data?.articles ?? [];
                    if (articles.isEmpty) {
                      return Center(
                        child: Text(context.locale.noArticleFound),
                      );
                    }
                    return ListView.separated(
                      padding: context.withPadding(16),
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            elevation: 0,
                            useSafeArea: true,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                              ),
                            ),
                            context: context,
                            backgroundColor: context.color.primary,
                            builder: (context) {
                              return ModalBottomSheet(
                                article: articles[index],
                              );
                            },
                          );
                        },
                        child: ArticleCard(articles: articles[index]),
                      ),
                      itemCount: articles.length,
                      separatorBuilder: (context, index) => SizedBox(
                        height: context.spacingHeight * 0.02,
                      ),
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
