import 'package:dio/dio.dart';
import 'package:news_app/model/articles_response.dart';
import 'package:news_app/model/sources_response.dart';
import 'package:url_launcher/url_launcher.dart';

class APIManager {
  String baseURL = "newsapi.org";
  String apiKey = "40190b097fa740719bd28a666fe7da85";

  Future<SourcesResponse> getSources(String categoryId) async {
    var dio = Dio();
    var uri = Uri.https(baseURL, "/v2/top-headlines/sources", {
      "category": categoryId,
    });
    var apiResponse = await dio.getUri(
      uri,
      options: Options(headers: {"x-api-key": apiKey}),
    );

    SourcesResponse response = SourcesResponse.fromJson(apiResponse.data);

    return response;
  }

  Future<ArticlesResponse> getArticles(String sourceID) async {
    var dio = Dio();
    var uri = Uri.https(baseURL, "/v2/everything", {"sources": sourceID});
    var apiResponse = await dio.getUri(
      uri,
      options: Options(headers: {"x-api-key": apiKey}),
    );

    ArticlesResponse response = ArticlesResponse.fromJson(apiResponse.data);

    return response;
  }

  Future<void> launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) throw ('Could not launch $url');
  }

  Future<ArticlesResponse> searchArticles(String query) async {
    var dio = Dio();
    var uri = Uri.https(baseURL, "/v2/everything", {"q": query});
    var apiResponse = await dio.getUri(
      uri,
      options: Options(headers: {"x-api-key": apiKey}),
    );

    return ArticlesResponse.fromJson(apiResponse.data);
  }
}
