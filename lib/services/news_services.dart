import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';


class NewsServices {
  final Dio dio ;

  NewsServices({required this.dio});
   

Future<List<ArticleModel>> getNews({required String category}) async{
try {
  var response = await dio.get('https://newsapi.org/v2/top-headlines?country=us&apiKey=0b4ccf52d45a4c6c8e605404683f3b1d&category=$category');
     Map<String, dynamic> jsonData= response.data;
     List<dynamic> articles =jsonData['articles'];
     List<ArticleModel> articelList=[];
     for (var article in articles) {
      ArticleModel articleModel=ArticleModel(
        imagePath: article['urlToImage'],
         title:  article['title'],
          descraption: article['description']);
       articelList.add(articleModel);
     }
     return articelList;
} on DioException catch (e) {
  final String errorMessage = e.response?.data['error']['message'] ?? 'oops There was an error';
  throw Exception(errorMessage);
} catch (e){
  throw Exception('oops THere was an error');

}

  
 }  
} 