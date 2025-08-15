import 'package:shuqi/core/utils/bundle_mock.dart';
import 'package:shuqi/data/model/article.dart';

class ArticleProvider {
  // 获取指定章节内容
  static Future<Article> fetchArticle(int articleId) async {
    var response = await BundleMock.mock(action: 'article_$articleId');
    var article = Article.fromJson(response);

    return article;
  }
}
