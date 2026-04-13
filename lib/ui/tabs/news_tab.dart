import 'package:flutter/material.dart';
import 'package:news_app/api/api_calls.dart';
import 'package:news_app/model/articles_response.dart';
import 'package:news_app/model/category_dm.dart';
import 'package:news_app/model/sources_response.dart';
import 'package:news_app/utils/text_extension.dart';

import '../widgets/article_card.dart';
import '../widgets/modal_sheet_design.dart';

class NewsTab extends StatefulWidget {
  final CategoryDM category;

  const NewsTab({required this.category, super.key});

  @override
  State<NewsTab> createState() => _NewsTabState();
}

class _NewsTabState extends State<NewsTab> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse>(
      future: APIManager().getSources(widget.category.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: LinearProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        } else if (snapshot.hasData) {
          if (snapshot.data?.status == "error") {
            return Text(snapshot.data?.message ?? "");
          }
          var sources =
              snapshot.data?.sources?.where((s) => s.id != null).toList() ?? [];
          return DefaultTabController(
            length: sources.length,
            child: Column(
              children: [
                TabBar(
                  dividerHeight: 0,
                  padding: context.withPadding(0),
                  indicatorPadding: context.withPadding(0),
                  tabAlignment: TabAlignment.start,
                  labelPadding: context.withPadding(8),
                  indicatorSize: TabBarIndicatorSize.tab,
                  isScrollable: true,
                  tabs: sources.map((e) => Tab(text: e.name ?? "")).toList(),
                ),
                Expanded(
                  child: TabBarView(
                    children:
                        sources.map((source) {
                          return ArticlesList(sourceId: source.id!);
                        }).toList(),
                  ),
                ),
              ],
            ),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}

class ArticlesList extends StatefulWidget {
  final String sourceId;

  const ArticlesList({super.key, required this.sourceId});

  @override
  State<ArticlesList> createState() => _ArticlesListState();
}

class _ArticlesListState extends State<ArticlesList>
    with AutomaticKeepAliveClientMixin {
  Future<ArticlesResponse>? _articlesFuture;
  bool _isDataLoaded = false;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (!_isDataLoaded) {
      _articlesFuture = APIManager().getArticles(widget.sourceId);
      _isDataLoaded = true;
    }

    return FutureBuilder<ArticlesResponse>(
      future: _articlesFuture,
      builder: (context, articlesSnapshot) {
        if (articlesSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (articlesSnapshot.hasError) {
          return Center(child: Text(articlesSnapshot.error.toString()));
        } else if (articlesSnapshot.hasData) {
          var articles = articlesSnapshot.data?.articles ?? [];
          return ListView.separated(
            padding: context.withPadding(16),
            itemBuilder:
                (context, index) => GestureDetector(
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
                        return ModalBottomSheet(article: articles[index]);
                      },
                    );
                  },
                  child: ArticleCard(articles: articles[index]),
                ),
            itemCount: articles.length,
            separatorBuilder:
                (context, index) =>
                    SizedBox(height: context.spacingHeight * 0.02),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
