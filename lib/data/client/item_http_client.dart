import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:story_stack/data/model/story_dto.dart';

part 'item_http_client.g.dart';

@RestApi(baseUrl: 'https://hacker-news.firebaseio.com/v0')
abstract class ItemHttpClient {
  factory ItemHttpClient(Dio dio, {String? baseUrl}) = _ItemHttpClient;

  @GET('/topstories.json')
  Future<List<int>> getTopStories();

  @GET('/item/{id}.json')
  Future<StoryDto> getStory(@Path('id') int id);
}
